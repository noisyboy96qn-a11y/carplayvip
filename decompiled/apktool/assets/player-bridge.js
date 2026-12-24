(function () {
  'use strict';
  if (window.YTCarPlayer) return;
  var attached = new WeakSet();
  var lastTitle = '';
  var fullView = false;
  var fullVideo = null;
  var fullParents = [];
  var activeVideo = null;
  var preferredVideo = null;
  var selectedVideo = null;
  var viewAnchor = null;
  var starts = new WeakMap();
  var ids = new WeakMap();
  var sequence = 0;
  var nextId = 0;
  var cleaningPlayers = false;
  var navigationPending = null;
  var shortcutTimer = null;
  var navigationDirty = true;
  var navigationCache = {next: false, previous: false};
  var navigationVideo = null;
  var navigationUrl = '';
  var navigationCheckedAt = 0;
  var lastRememberedUrl = '';
  var scanTimer = null;
  var pollTimer = null;
  var qualityMedia = '';
  var qualityAttempts = 0;
  var lastQualityAttempt = 0;
  var supportedQualities = ['auto', 'medium', 'large', 'hd720', 'hd1080', 'hd1440', 'hd2160'];
  var preferredQuality = supportedQualities.indexOf(window.__YTCarQuality) >= 0
    ? window.__YTCarQuality : 'hd1080';
  var previousAudio = loadPreviousAudio();
  // Keep steering-wheel navigation responsive while still giving SPA players a brief
  // chance to replace their reused video element before full-view is re-applied.
  var navigationTimeoutMs = 500;
  var shortcutFallbackMs = 100;
  var mediaHistory = loadHistory();
  var background = !!window.__YTCarBackground;
  var hostVisible = window.__YTCarVisible !== false;
  function loadPreviousAudio() {
    try {
      var saved = JSON.parse(window.sessionStorage.getItem('ytcar-previous-audio') || 'null');
      if (saved && Number(saved.expires) > Date.now()) return saved;
    } catch (ignored) {}
    return null;
  }
  function savePreviousAudio(value) {
    previousAudio = value;
    try {
      if (value) window.sessionStorage.setItem('ytcar-previous-audio', JSON.stringify(value));
      else window.sessionStorage.removeItem('ytcar-previous-audio');
    } catch (ignored) {}
  }
  function loadHistory() {
    try {
      var saved = JSON.parse(window.sessionStorage.getItem('ytcar-media-history') || '{}');
      if (Array.isArray(saved.entries) && Number.isInteger(saved.index)) return saved;
    } catch (ignored) {}
    return {entries: [], index: -1, targetIndex: -1};
  }
  function saveHistory() {
    try { window.sessionStorage.setItem('ytcar-media-history', JSON.stringify(mediaHistory)); }
    catch (ignored) {}
  }
  function absoluteUrl(value) {
    try { return new URL(value, location.href).href; } catch (ignored) { return ''; }
  }
  function mediaKey(value) {
    try {
      var url = new URL(value, location.href);
      var host = url.hostname.toLowerCase();
      if (host === 'youtu.be') return 'youtube:' + url.pathname.replace(/^\//, '');
      if (host === 'youtube.com' || host.endsWith('.youtube.com')) {
        if (url.pathname === '/watch' && url.searchParams.get('v')) return 'youtube:' + url.searchParams.get('v');
        var shorts = url.pathname.match(/^\/shorts\/([^/?#]+)/);
        if (shorts) return 'youtube:' + shorts[1];
      }
      if (host === 'instagram.com' || host.endsWith('.instagram.com')) {
        var reel = url.pathname.match(/^\/reels?\/([^/?#]+)/);
        if (reel) return 'instagram:' + reel[1];
      }
      if (host === 'vtvgo.vn' || host.endsWith('.vtvgo.vn')) {
        var vtvgoChannel = url.pathname.match(/^\/channel\/([^/?#]+)/);
        if (vtvgoChannel) return 'vtvgo:' + vtvgoChannel[1];
      }
      if (host === 'tv360.vn' || host.endsWith('.tv360.vn')) {
        var tv360Channel = url.pathname.match(/^\/tv\/([^/?#]+)/);
        if (tv360Channel) return 'tv360:' + tv360Channel[1] + ':' + (url.searchParams.get('ch') || '');
      }
    } catch (ignored) {}
    return '';
  }
  function sameMedia(first, second) {
    var a = mediaKey(first), b = mediaKey(second);
    return !!a && a === b;
  }
  function rememberLocation() {
    var current = absoluteUrl(location.href);
    if (!mediaKey(current)) return;
    if (current === lastRememberedUrl) return;
    lastRememberedUrl = current;
    navigationDirty = true;
    var entries = mediaHistory.entries;
    var target = mediaHistory.targetIndex;
    if (target >= 0 && target < entries.length && sameMedia(entries[target], current)) {
      mediaHistory.index = target;
      mediaHistory.targetIndex = -1;
      entries[target] = current;
      saveHistory();
      return;
    }
    if (mediaHistory.index >= 0 && sameMedia(entries[mediaHistory.index], current)) {
      entries[mediaHistory.index] = current;
      saveHistory();
      return;
    }
    entries.splice(mediaHistory.index + 1);
    entries.push(current);
    if (entries.length > 50) entries.shift();
    mediaHistory.index = entries.length - 1;
    mediaHistory.targetIndex = -1;
    saveHistory();
  }
  function historyTarget(offset) {
    rememberLocation();
    var index = mediaHistory.index + offset;
    return index >= 0 && index < mediaHistory.entries.length ?
      {url: mediaHistory.entries[index], historyIndex: index} : null;
  }
  function planNavigation(url, historyIndex) {
    rememberLocation();
    if (Number.isInteger(historyIndex)) mediaHistory.targetIndex = historyIndex;
    else {
      mediaHistory.entries.splice(mediaHistory.index + 1);
      mediaHistory.entries.push(url);
      if (mediaHistory.entries.length > 50) mediaHistory.entries.shift();
      mediaHistory.targetIndex = mediaHistory.entries.length - 1;
    }
    navigationDirty = true;
    saveHistory();
  }
  function setBackground(enabled) {
    background = !!enabled;
    window.__YTCarBackground = background;
    if (background) {
      setFullView(false);
      document.querySelectorAll('video,audio').forEach(function (media) { if (!media.paused) media.pause(); });
    }
    report();
    schedulePoll();
  }
  function setHostVisible(enabled) {
    hostVisible = !!enabled;
    window.__YTCarVisible = hostVisible;
    if (hostVisible) {
      document.querySelectorAll('video').forEach(function (v) {
        try {
          v.style.transform = 'translateZ(0)';
          window.requestAnimationFrame(function () { v.style.transform = ''; });
        } catch (e) {}
      });
      if (window.__YTCarReenterFs) {
        window.__YTCarReenterFs = false;
        if (window.__YTCarResetFs) window.__YTCarResetFs();
      }
    } else {
      var v = video();
      var wasPlaying = !!(v && !v.paused);
      var fsEl = document.fullscreenElement || document.webkitFullscreenElement;
      if (fsEl) {
        window.__YTCarReenterFs = true;
        var exitFs = document.exitFullscreen || document.webkitExitFullscreen;
        if (exitFs) {
          try { exitFs.call(document); } catch (e) {}
        }
      }
      if (wasPlaying) {
        [120, 350].forEach(function (ms) {
          setTimeout(function () {
            var vv = video();
            if (vv && vv.paused && !background) {
              try { vv.play(); } catch (e) {}
            }
          }, ms);
        });
      }
    }
    schedulePoll();
  }
  function pauseOtherVideos(selected, previous) {
    if (cleaningPlayers) return;
    cleaningPlayers = true;
    try {
      var all = Array.from(document.querySelectorAll('video'));
      if (previous && all.indexOf(previous) < 0) all.push(previous);
      all.forEach(function (v) { if (v !== selected && !v.paused) v.pause(); });
    } finally { cleaningPlayers = false; }
  }
  function naturalLayout(callback) {
    // Full-view CSS makes the old player visible and all other players hidden.
    // Measure the site's original layout, so that styling cannot choose the player.
    var styledVideo = fullVideo, styledParents = fullParents.slice();
    if (fullView) {
      document.documentElement.classList.remove('ytcar-full-view');
      if (styledVideo) styledVideo.classList.remove('ytcar-full-video');
      styledParents.forEach(function (e) { e.classList.remove('ytcar-video-parent'); });
    }
    try { return callback(); }
    finally {
      if (fullView && styledVideo && (!navigationPending || navigationPending.keepFullView)) {
        if (styledVideo === fullVideo && styledVideo) styledVideo.classList.add('ytcar-full-video');
        styledParents.forEach(function (e) { if (fullParents.indexOf(e) >= 0) e.classList.add('ytcar-video-parent'); });
        document.documentElement.classList.add('ytcar-full-view');
      }
    }
  }
  function area(v) {
    if (!v.getBoundingClientRect) return 1;
    var style = window.getComputedStyle(v);
    if (style.display === 'none' || style.visibility === 'hidden' || style.opacity === '0') return 0;
    var r = v.getBoundingClientRect();
    var left = Math.max(r.left, 0), right = Math.min(r.right, window.innerWidth);
    var top = Math.max(r.top, 0), bottom = Math.min(r.bottom, window.innerHeight);
    for (var parent = v.parentElement; parent && parent !== document.documentElement; parent = parent.parentElement) {
      if (!parent.getBoundingClientRect) continue;
      var css = window.getComputedStyle(parent), bounds = parent.getBoundingClientRect();
      if (css.display === 'none' || css.visibility === 'hidden' || css.opacity === '0') return 0;
      if (/auto|scroll|hidden|clip/.test(css.overflowX || '')) {
        left = Math.max(left, bounds.left); right = Math.min(right, bounds.right);
      }
      if (/auto|scroll|hidden|clip/.test(css.overflowY || '')) {
        top = Math.max(top, bounds.top); bottom = Math.min(bottom, bounds.bottom);
      }
    }
    return Math.max(0, right - left) * Math.max(0, bottom - top);
  }
  function clearFullVideo() {
    if (fullVideo) fullVideo.classList.remove('ytcar-full-video');
    fullParents.forEach(function (e) {
      e.classList.remove('ytcar-video-parent');
      e.classList.remove('ytcar-video-scroller');
    });
    fullVideo = null;
    fullParents = [];
  }
  function applyFullVideo() {
    if (navigationPending) return;
    var v = video();
    if (v === fullVideo) {
      if (fullView && v) pauseOtherVideos(v);
      document.documentElement.classList.toggle('ytcar-full-view', fullView && !!v);
      return;
    }
    var previous = fullVideo;
    clearFullVideo();
    if (!v || !fullView) {
      document.documentElement.classList.remove('ytcar-full-view');
      return;
    }
    fullVideo = v;
    v.classList.add('ytcar-full-video');
    for (var e = v.parentElement; e; e = e.parentElement) {
      if (facebookReels() && e.scrollHeight > e.clientHeight + 8 &&
          /auto|scroll/.test(window.getComputedStyle(e).overflowY || ''))
        e.classList.add('ytcar-video-scroller');
      e.classList.add('ytcar-video-parent');
      fullParents.push(e);
    }
    document.documentElement.classList.add('ytcar-full-view');
    pauseOtherVideos(v, previous);
  }
  function setFullView(enabled) {
    // Capture the player before either the web CSS or native taskbar changes the viewport.
    var changing = fullView !== !!enabled;
    if (changing && facebookReels()) {
      var current = fullVideo || video();
      viewAnchor = current ? {video: current, until: Date.now() + 1500} : null;
      preferredVideo = activeVideo = selectedVideo = current;
    } else if (enabled && !fullView) preferredVideo = activeVideo = selectedVideo = video();
    fullView = !!enabled;
    if (!fullView && shortcutTimer !== null) {
      window.clearTimeout(shortcutTimer);
      shortcutTimer = null;
    }
    var style = document.getElementById('ytcar-full-view-style');
    if (fullView && !style) {
      style = document.createElement('style');
      style.id = 'ytcar-full-view-style';
      style.textContent = 'html.ytcar-full-view,html.ytcar-full-view body{overflow:hidden!important;background:#000!important;}' +
        'html.ytcar-full-view body *{visibility:hidden!important;}' +
        'html.ytcar-full-view .ytcar-video-parent{visibility:visible!important;overflow:visible!important;transform:none!important;will-change:auto!important;filter:none!important;perspective:none!important;contain:none!important;clip:auto!important;clip-path:none!important;mask:none!important;opacity:1!important;}' +
        'html.ytcar-full-view .ytcar-video-parent.ytcar-video-scroller{overflow-x:hidden!important;overflow-y:auto!important;}' +
        'html.ytcar-full-view video.ytcar-full-video{visibility:visible!important;position:fixed!important;inset:0!important;margin:0!important;width:100vw!important;height:100vh!important;max-width:none!important;max-height:none!important;object-fit:contain!important;z-index:2147483647!important;background:#000!important;}';
      (document.head || document.documentElement).appendChild(style);
    }
    if (fullView) applyFullVideo();
    else {
      clearFullVideo();
      document.documentElement.classList.remove('ytcar-full-view');
      if (changing && facebookReels()) restoreReelAnchor();
    }
  }
  function restoreReelAnchor() {
    if (!viewAnchor || fullView || navigationPending || Date.now() > viewAnchor.until) return;
    var v = viewAnchor.video;
    if (Array.from(document.querySelectorAll('video')).indexOf(v) < 0) return;
    if (v.scrollIntoView) v.scrollIntoView({block: 'center', inline: 'center', behavior: 'instant'});
    pauseOtherVideos(v);
  }
  function emit(data) {
    data.pageId = window.__YTCarPageId;
    if (window.YTCarBridge) window.YTCarBridge.postMessage(JSON.stringify(data));
  }
  function video() {
    var players = Array.from(document.querySelectorAll('video'));
    // Preloaded videos must not steal full view when they start playing or become visible on resize.
    if (fullView && !navigationPending && fullVideo && players.indexOf(fullVideo) >= 0)
      return activeVideo = fullVideo;
    if (facebookReels() && !navigationPending && viewAnchor && Date.now() < viewAnchor.until &&
        players.indexOf(viewAnchor.video) >= 0) return activeVideo = viewAnchor.video;
    return naturalLayout(function () {
      var all = players;
      if (facebookReels()) {
        var scroller = facebookReelScroller(all);
        if (scroller) all = all.filter(function (v) { return reelScrollerAncestor(v) === scroller; });
      }
      var visible = all.filter(function (v) { return area(v) > 0; });
      if (facebookReels() && visible.length) {
        visible.sort(function (a, b) { return area(b) - area(a); });
        if (selectedVideo && visible.indexOf(selectedVideo) >= 0 && area(selectedVideo) >= area(visible[0]) * 0.8)
          return activeVideo = selectedVideo;
        return activeVideo = visible[0];
      }
      if (facebookReels()) return activeVideo = null;
      // Reels preload several players. The reel occupying the viewport wins over
      // a previously playing element left behind by the site's virtualized feed.
      if (instagramReels() && visible.length) {
        visible.sort(function (a, b) { return area(b) - area(a); });
        return activeVideo = visible[0];
      }
      var pool = visible.length ? visible : all;
      var playing = pool.filter(function (v) { return !v.paused && !v.ended; });
      playing.sort(function (a, b) { return (starts.get(b) || 0) - (starts.get(a) || 0) || area(b) - area(a); });
      if (selectedVideo && pool.indexOf(selectedVideo) >= 0 && area(selectedVideo) > 0)
        activeVideo = selectedVideo;
      else if (preferredVideo && all.indexOf(preferredVideo) >= 0 &&
          area(preferredVideo) > 0 &&
          (!playing.length || (starts.get(preferredVideo) || 0) >= (starts.get(playing[0]) || 0)))
        activeVideo = preferredVideo;
      else activeVideo = playing[0] || (pool.indexOf(activeVideo) >= 0 ? activeVideo : null) ||
        pool.find(function (v) { return v.readyState > 0; }) || pool[0] || null;
      return activeVideo;
    });
  }
  function vtvgo() { return /(^|\.)vtvgo\.vn$/i.test(location.hostname || ''); }
  function tv360() { return /(^|\.)tv360\.vn$/i.test(location.hostname || ''); }
  function youtube() { return /(^|\.)youtube\.com$/i.test(location.hostname || '') ||
    /(^|\.)youtu\.be$/i.test(location.hostname || ''); }
  function youtubeShorts() { return youtube() && /^\/shorts\//.test(location.pathname || ''); }
  function instagramReels() { return /(^|\.)instagram\.com$/i.test(location.hostname || '') &&
    /^\/reels?(\/|$)/.test(location.pathname || ''); }
  function facebookReels() { return /(^|\.)facebook\.com$/i.test(location.hostname || '') &&
    /^\/reels?(\/|$)/i.test(location.pathname || ''); }
  function reelScrollerAncestor(v) {
    for (var e = v && v.parentElement; e; e = e.parentElement) {
      if (e.scrollHeight > e.clientHeight + 8 &&
          /auto|scroll/.test(window.getComputedStyle(e).overflowY || '')) return e;
    }
    return null;
  }
  function facebookReelScroller(players) {
    var counts = new Map();
    players.forEach(function (v) {
      var scroller = reelScrollerAncestor(v);
      if (scroller) counts.set(scroller, (counts.get(scroller) || 0) + 1);
    });
    return Array.from(counts.keys()).filter(function (e) { return area(e) > 0; }).sort(function (a, b) {
      return counts.get(b) - counts.get(a) || area(b) - area(a);
    })[0] || null;
  }
  function requestYoutubeQuality(v) {
    if (!youtube() || !v) return;
    var source = v.currentSrc || v.src || '';
    var identity = preferredQuality + '|' + mediaKey(location.href) + '|' + source;
    if (identity !== qualityMedia) {
      qualityMedia = identity;
      qualityAttempts = 0;
      lastQualityAttempt = 0;
    }
    var now = Date.now();
    if (qualityAttempts >= 3 || now - lastQualityAttempt < 1000) return;
    var player = document.getElementById('movie_player');
    if ((!player || typeof player.setPlaybackQuality !== 'function' &&
        typeof player.setPlaybackQualityRange !== 'function') && v.closest)
      player = v.closest('.html5-video-player');
    if (!player) return;
    var requested = false;
    try {
      if (typeof player.setPlaybackQualityRange === 'function') {
        player.setPlaybackQualityRange(preferredQuality, preferredQuality);
        requested = true;
      }
      if (typeof player.setPlaybackQuality === 'function') {
        player.setPlaybackQuality(preferredQuality);
        requested = true;
      }
    } catch (ignored) {}
    if (requested) {
      qualityAttempts++;
      lastQualityAttempt = now;
    }
  }
  function preparePreviousAudio(v) {
    if (!youtube() || !v) return;
    savePreviousAudio({key: mediaKey(location.href), url: absoluteUrl(location.href),
      source: v.currentSrc || v.src || '', volume: v.volume > 0 ? v.volume : 1,
      expires: Date.now() + 15000});
  }
  function restorePreviousAudio(v) {
    if (!previousAudio) return;
    if (Number(previousAudio.expires) <= Date.now()) {
      savePreviousAudio(null);
      return;
    }
    if (!youtube() || !v) return;
    var changed = mediaKey(location.href) !== previousAudio.key ||
      absoluteUrl(location.href) !== previousAudio.url ||
      (v.currentSrc || v.src || '') !== previousAudio.source;
    if (!changed) return;
    unmute(v, Number(previousAudio.volume) || 1);
    var promise = v.play();
    savePreviousAudio(null);
    if (promise && promise.catch) promise.catch(function () {
      emit({kind: 'message', text: 'Tap the video to allow audio playback.'});
    });
  }
  function unmute(v, volume) {
    v.muted = false;
    v.defaultMuted = false;
    if (!Number.isFinite(v.volume) || v.volume <= 0)
      v.volume = Math.min(1, Math.max(0.01, volume || 1));
    if (!youtube()) return;
    var player = document.getElementById('movie_player');
    if ((!player || typeof player.unMute !== 'function') && v.closest)
      player = v.closest('.html5-video-player');
    try {
      if (player && typeof player.unMute === 'function') player.unMute();
      if (player && typeof player.setVolume === 'function' &&
          typeof player.getVolume === 'function' && player.getVolume() <= 0)
        player.setVolume(Math.round(v.volume * 100));
      if (player && typeof player.playVideo === 'function') player.playVideo();
    } catch (ignored) {}
  }
  function control(direction) {
    return naturalLayout(function () {
      if (facebookReels()) {
        // Match transport labels exactly; a caption mentioning "next" is not a control.
        var label = direction === 'next' ? /^(scroll to next video|next (video|reel)|cuộn sang video tiếp theo|video tiếp theo)$/i :
          /^(scroll to previous video|previous (video|reel)|cuộn về video trước đó|video trước đó|video trước)$/i;
        return Array.from(document.querySelectorAll('[aria-label]')).find(function (e) {
          return label.test(e.getAttribute('aria-label') || '') && !e.disabled &&
            e.getAttribute('aria-disabled') !== 'true' && area(e) > 0;
        }) || null;
      }
      var selector = direction === 'next' ? '.ytp-next-button' : '.ytp-prev-button';
      var youtubeButton = document.querySelector(selector);
      // YouTube keeps canonical transport buttons in the DOM while its overlay is hidden.
      // A programmatic click still reaches the player, so visibility must not gate these buttons.
      if (youtubeButton && !youtubeButton.disabled && youtubeButton.getAttribute('aria-disabled') !== 'true')
        return youtubeButton;
      var labels = direction === 'next' ?
        /(^|\b)(next( video| short| card| post| reel)?|(video|thước phim|thẻ|bài viết) tiếp theo|tiếp theo|tiếp)(\b|$)/i :
        /(^|\b)(previous( video| short| card| post| reel)?|(video|thước phim|thẻ|bài viết) trước( đó)?|trước đó|trước)(\b|$)/i;
      function matchesLabel(label) {
        return labels.test(label) || instagramReels() && (direction === 'next' ?
          /^(?:(?:scroll|arrow) )?down$|^cuộn xuống$/i : /^(?:(?:scroll|arrow) )?up$|^cuộn lên$/i).test(label);
      }
      if (instagramReels()) {
        // Instagram also puts accessible names on the icon inside a button.
        var icons = Array.from(document.querySelectorAll('svg[aria-label]'));
        var reelButton = icons.find(function (icon) {
          var button = icon.closest && icon.closest('button,[role="button"]');
          return button && !button.disabled && button.getAttribute('aria-disabled') !== 'true' &&
            area(button) > 0 && matchesLabel(icon.getAttribute('aria-label') || '');
        });
        if (reelButton) return reelButton.closest('button,[role="button"]');
      }
      var candidates = Array.from(document.querySelectorAll('button[aria-label],[role="button"][aria-label],[role="button"][title],button[title],[role="button"][data-testid],button[data-testid]')).filter(function (e) {
        var label = [e.getAttribute('aria-label'), e.getAttribute('title'), e.getAttribute('data-testid')]
          .filter(Boolean).join(' ').trim();
        return !e.disabled && e.getAttribute('aria-disabled') !== 'true' && matchesLabel(label) &&
          (!instagramReels() || area(e) > 0);
      });
      return candidates[0] || null;
    });
  }
  function youtubeLinks() {
    if (!youtube()) return [];
    var seen = new Set(), result = [];
    Array.from(document.querySelectorAll('a[href]')).forEach(function (link) {
      var url = absoluteUrl(link.getAttribute('href') || link.href || '');
      var key = mediaKey(url);
      if (!key || seen.has(key)) return;
      seen.add(key);
      result.push({link: link, url: url, key: key});
    });
    return result;
  }
  function channelTarget(direction) {
    if (!vtvgo() && !tv360()) return null;
    var prefix = vtvgo() ? 'vtvgo:' : 'tv360:';
    var seen = new Set(), links = [];
    Array.from(document.querySelectorAll('a[href]')).forEach(function (link) {
      var url = absoluteUrl(link.getAttribute('href') || link.href || '');
      var key = mediaKey(url);
      if (!key || key.indexOf(prefix) !== 0 || seen.has(key)) return;
      seen.add(key);
      links.push({link: link, url: url, key: key});
    });
    if (!links.length) return null;
    var currentKey = mediaKey(location.href);
    var current = links.findIndex(function (entry) { return entry.key === currentKey; });
    if (current >= 0) return links[current + (direction === 'next' ? 1 : -1)] || null;
    var alternatives = links.filter(function (entry) { return entry.key !== currentKey; });
    return direction === 'next' ? alternatives[0] || null : alternatives[alternatives.length - 1] || null;
  }
  function youtubeTarget(direction) {
    var links = youtubeLinks();
    if (!links.length) return null;
    var currentKey = mediaKey(location.href);
    // Playlist panels may omit an anchor for the current row. The index parameter still gives
    // an exact adjacent item without depending on YouTube's changing custom-element names.
    var page;
    try { page = new URL(location.href); } catch (ignored) { page = null; }
    var list = page && page.searchParams.get('list');
    if (list) {
      var playlistLinks = links.filter(function (entry) {
        try {
          var url = new URL(entry.url);
          return url.searchParams.get('list') === list;
        } catch (ignored) { return false; }
      });
      if (page.searchParams.has('index')) {
        var index = Number(page.searchParams.get('index'));
        var wanted = index + (direction === 'next' ? 1 : -1);
        var playlist = playlistLinks.find(function (entry) {
          try { return Number(new URL(entry.url).searchParams.get('index')) === wanted; }
          catch (ignored) { return false; }
        });
        if (playlist) return playlist;
      }
      var playlistCurrent = playlistLinks.findIndex(function (entry) { return entry.key === currentKey; });
      if (playlistCurrent >= 0) {
        var playlistAdjacent = playlistLinks[playlistCurrent + (direction === 'next' ? 1 : -1)];
        if (playlistAdjacent) return playlistAdjacent;
      }
    }
    var current = links.findIndex(function (entry) { return entry.key === currentKey; });
    if (current >= 0) {
      var adjacent = links[current + (direction === 'next' ? 1 : -1)];
      if (adjacent) return adjacent;
    }
    if (direction === 'next') return links.find(function (entry) { return entry.key !== currentKey; }) || null;
    return null;
  }
  function beginNavigation(current) {
    // YouTube can swap its source while the full-view styles remain applied.
    var keepFullView = fullView && youtube();
    navigationPending = {video: current, source: current && (current.currentSrc || current.src || ''),
      url: location.href, until: Date.now() + (instagramReels() || facebookReels() ? 2500 : navigationTimeoutMs), keepFullView: keepFullView};
    viewAnchor = null;
    preferredVideo = null;
    selectedVideo = null;
    activeVideo = null;
    navigationDirty = true;
    if (!keepFullView) {
      clearFullVideo();
      if (fullView) document.documentElement.classList.remove('ytcar-full-view');
    }
  }
  function finishNavigation(v) {
    if (!navigationPending) return;
    var source = v && (v.currentSrc || v.src || '');
    // Do not pin an off-screen reused player on its early source-change event.
    if (facebookReels() && v && naturalLayout(function () { return area(v) <= 0; }) &&
        Date.now() < navigationPending.until) return;
    // SPA URLs often change before the reused player's source changes.
    if ((!v || v === navigationPending.video && source === navigationPending.source) &&
        Date.now() < navigationPending.until) return;
    var heldFullView = navigationPending.keepFullView;
    navigationPending = null;
    if (shortcutTimer !== null) {
      window.clearTimeout(shortcutTimer);
      shortcutTimer = null;
    }
    navigationDirty = true;
    navigationCheckedAt = 0;
    if ((instagramReels() || facebookReels()) && v && !background) {
      pauseOtherVideos(v);
      var promise = v.play();
      if (promise && promise.catch) promise.catch(function () {
        emit({kind: 'message', text: 'Chạm vào video để cho phép phát.'});
      });
    }
    if (fullView) {
      if (heldFullView) {
        preferredVideo = activeVideo = selectedVideo = v;
        clearFullVideo();
      }
      applyFullVideo();
    }
  }
  function prepareShortcut(direction) {
    if (!fullView || !youtube() || youtubeShorts() || !/^\/watch\/?$/.test(location.pathname || '') ||
        navigationPending || (direction !== 'next' && direction !== 'previous')) return false;
    // YouTube documents Shift+P only for playlists. The bridge history handles other cases.
    if (direction === 'previous') {
      try { if (!new URL(location.href).searchParams.has('list')) return false; }
      catch (ignored) { return false; }
    }
    var current = video();
    if (!current) return false;
    if (direction === 'previous') preparePreviousAudio(current);
    else savePreviousAudio(null);
    var focus = document.activeElement;
    if (focus && (focus.isContentEditable || /^(INPUT|TEXTAREA)$/.test(focus.tagName || '')) && focus.blur)
      focus.blur();
    beginNavigation(current);
    shortcutTimer = window.setTimeout(function () {
      shortcutTimer = null;
      if (!navigationPending || location.href !== navigationPending.url ||
          (current.currentSrc || current.src || '') !== navigationPending.source) return;
      // Some mobile YouTube pages do not consume desktop shortcuts. Use their own control/link.
      navigationPending = null;
      changeVideo(direction);
    }, shortcutFallbackMs);
    return true;
  }
  function navigate(target, current) {
    if (!target) return false;
    planNavigation(target.url, target.historyIndex);
    beginNavigation(current);
    naturalLayout(function () {
      if (target.link && target.link.click) target.link.click();
      else location.href = target.url;
    });
    report();
    return true;
  }
  function navigation(v) {
    var now = Date.now(), currentUrl = location.href;
    if (v === navigationVideo && currentUrl === navigationUrl &&
        (!navigationDirty || now - navigationCheckedAt < 1500)) return navigationCache;
    var all = Array.from(document.querySelectorAll('video'));
    var index = all.indexOf(v);
    var nextHistory = historyTarget(1), previousHistory = historyTarget(-1);
    var nextTarget = youtubeTarget('next') || channelTarget('next');
    var previousTarget = youtubeTarget('previous') || channelTarget('previous');
    navigationCache = {next: !!v && (!!control('next') || !!nextHistory || !!nextTarget ||
        index >= 0 && index < all.length - 1 || youtubeShorts() || instagramReels() || facebookReels()),
      previous: !!v && (!!previousHistory || !!control('previous') || !!previousTarget ||
        index > 0 || youtubeShorts() || instagramReels() || facebookReels())};
    navigationVideo = v;
    navigationUrl = currentUrl;
    navigationCheckedAt = now;
    navigationDirty = false;
    return navigationCache;
  }
  function changeVideo(direction) {
    if ((youtube() || instagramReels() || facebookReels()) && navigationPending) return;
    var current = video();
    if (facebookReels()) {
      // Scroll the owning snap feed, never a detached playback clone or the next
      // arbitrary <video>. Keep the real layout until the destination is visible.
      var scroller = naturalLayout(function () { return reelScrollerAncestor(current); });
      if (scroller && scroller.clientHeight > 8) {
        beginNavigation(current);
        scroller.scrollBy({top: (direction === 'next' ? 1 : -1) * scroller.clientHeight, behavior: 'instant'});
        report();
        return;
      }
    }
    if (direction === 'previous') preparePreviousAudio(current);
    else savePreviousAudio(null);
    if (vtvgo() || tv360()) {
      if (navigate(channelTarget(direction), current)) return;
    }
    if (youtube() && direction === 'previous') {
      var previous = historyTarget(-1);
      if (navigate(previous, current)) return;
    }
    var button = control(direction);
    if (button) {
      beginNavigation(current);
      naturalLayout(function () { button.click(); });
      report();
      return;
    }
    if (youtube()) {
      var target = direction === 'next' ? (historyTarget(1) || youtubeTarget(direction)) : youtubeTarget(direction);
      if (navigate(target, current)) return;
    }
    if (facebookReels() && current) {
      beginNavigation(current);
      window.scrollBy({top: (direction === 'next' ? 1 : -1) * window.innerHeight, behavior: 'instant'});
      report();
      return;
    }
    var all = Array.from(document.querySelectorAll('video'));
    var index = all.indexOf(current);
    var next = index >= 0 ? all[index + (direction === 'next' ? 1 : -1)] : null;
    if (next) {
      beginNavigation(current);
      preferredVideo = next;
      selectedVideo = next;
      starts.set(next, ++sequence);
      naturalLayout(function () { if (next.scrollIntoView) next.scrollIntoView({block: 'center', inline: 'nearest'}); });
      if (current && !current.paused) current.pause();
      var promise = next.play();
      if (promise && promise.catch) promise.catch(function () { emit({kind: 'message', text: 'Chạm vào video để cho phép phát.'}); });
      navigationPending = null;
      if (fullView) {
        clearFullVideo();
        applyFullVideo();
      }
      report();
    } else if (current && (youtubeShorts() || instagramReels() || facebookReels())) {
      beginNavigation(current);
      naturalLayout(function () {
        var scroller = current.parentElement;
        while (scroller && !(scroller.scrollHeight > scroller.clientHeight + 8 &&
          /auto|scroll/.test(window.getComputedStyle(scroller).overflowY))) scroller = scroller.parentElement;
        var offset = (direction === 'next' ? 1 : -1) * (scroller ? scroller.clientHeight : window.innerHeight);
        if (scroller) scroller.scrollBy({top: offset, behavior: 'auto'});
        else window.scrollBy({top: offset, behavior: 'auto'});
      });
      report();
    } else {
      if (direction === 'previous') savePreviousAudio(null);
      emit({kind: 'message', text: 'Trang này chưa có video ' +
        (direction === 'next' ? 'tiếp theo.' : 'trước đó.')});
    }
  }
  function report() {
    if (background) document.querySelectorAll('video,audio').forEach(function (media) { if (!media.paused) media.pause(); });
    var v = video();
    restorePreviousAudio(v);
    finishNavigation(v);
    requestYoutubeQuality(v);
    if (fullView) applyFullVideo();
    rememberLocation();
    if (v && !ids.has(v)) ids.set(v, ++nextId);
    var links = navigation(v);
    var poster = v && v.poster;
    if (!poster) {
      var meta = document.querySelector('meta[property="og:image"]');
      poster = meta && meta.content;
    }
    var duration = v && Number.isFinite(v.duration) ? v.duration : 0;
    emit({kind: 'state', available: !!v, playing: !!v && !v.paused && !v.ended,
      muted: !!v && (v.muted || v.volume === 0),
      ended: !!v && v.ended, position: v ? v.currentTime : 0, duration: duration,
      speed: v ? v.playbackRate : 1, title: document.title || lastTitle || 'YouTube', url: location.href,
      advertisement: !!document.querySelector('.ad-showing'),
      artwork: poster || '',
      videoId: v ? ids.get(v) + ':' + (v.currentSrc || v.src || '') : '',
      canNext: links.next, canPrevious: links.previous,
      seekable: !!v && duration > 0 && v.seekable.length > 0});
  }
  function scan() {
    var found = false;
    document.querySelectorAll('video').forEach(function (v) {
      if (attached.has(v)) return;
      attached.add(v);
      found = true;
      ['play', 'playing'].forEach(function (event) { v.addEventListener(event, function () {
        if (background) { if (!v.paused) v.pause(); return; }
        if (fullView && fullVideo && v !== fullVideo && !navigationPending) {
          if (!v.paused) v.pause();
          return;
        }
        if (facebookReels() && !navigationPending && viewAnchor && Date.now() < viewAnchor.until &&
            v !== viewAnchor.video) { if (!v.paused) v.pause(); return; }
        if (v === activeVideo || v === preferredVideo || naturalLayout(function () { return area(v) > 0; })) {
          preferredVideo = v;
          starts.set(v, ++sequence);
        }
        report();
      }); });
      ['pause', 'ended', 'durationchange', 'loadedmetadata', 'seeked', 'ratechange', 'emptied']
        .forEach(function (event) { v.addEventListener(event, report); });
    });
    if (found) navigationDirty = true;
    lastTitle = document.title || lastTitle;
    if (fullView) applyFullVideo();
  }
  function scheduleScan() {
    navigationDirty = true;
    if (scanTimer !== null) return;
    scanTimer = window.setTimeout(function () {
      scanTimer = null;
      scan();
    }, 250);
  }
  function schedulePoll() {
    if (pollTimer !== null) window.clearTimeout(pollTimer);
    pollTimer = window.setTimeout(function () {
      pollTimer = null;
      scan();
      report();
      schedulePoll();
    }, background || !hostVisible ? 5000 : 1000);
  }
  function act(name, milliseconds) {
    if (background && name !== 'pause' && name !== 'stop') return;
    if (name === 'next' || name === 'previous') { changeVideo(name); return; }
    var v = video();
    if (!v) { emit({kind: 'message', text: 'Chọn một video để bắt đầu.'}); return; }
    if (name === 'play') {
      unmute(v, 1);
      var promise = v.play();
      if (promise && promise.catch) promise.catch(function () {
        emit({kind: 'message', text: 'Chạm vào video để cho phép phát.'});
      });
    } else if (name === 'pause') v.pause();
    else if (name === 'stop') {
      v.pause();
      if (v.seekable.length > 0) v.currentTime = 0;
    }
    else if (name === 'seek' && Number.isFinite(v.duration) && v.seekable.length > 0) {
      v.currentTime = Math.min(v.duration, Math.max(0, Number(milliseconds) / 1000));
    }
    report();
  }
  window.YTCarPlayer = {
    setBackground: setBackground,
    setHostVisible: setHostVisible,
    setQuality: function (quality) {
      preferredQuality = supportedQualities.indexOf(quality) >= 0 ? quality : 'hd1080';
      qualityMedia = '';
      qualityAttempts = 0;
      lastQualityAttempt = 0;
      requestYoutubeQuality(video());
    },
    command: act,
    prepareShortcut: prepareShortcut,
    setFullView: setFullView,
    fullscreen: function () {
      var v = video();
      if (!v) return false;
      var request = v.requestFullscreen || v.webkitRequestFullscreen;
      if (!request) return false;
      try {
        var promise = request.call(v);
        if (promise && promise.catch) promise.catch(function () {
          emit({kind: 'message', text: 'Chạm nút toàn màn hình trong video.'});
        });
        return true;
      } catch (error) { return false; }
    },
    setInput: function (text, submit) {
      var e = document.activeElement;
      if (!e || e.type === 'password') return;
      if (e.isContentEditable) e.textContent = text;
      else if (e.tagName === 'INPUT' || e.tagName === 'TEXTAREA') {
        var prototype = e.tagName === 'INPUT' ? HTMLInputElement.prototype : HTMLTextAreaElement.prototype;
        var setter = Object.getOwnPropertyDescriptor(prototype, 'value').set;
        setter.call(e, text);
      } else return;
      e.dispatchEvent(new Event('input', {bubbles: true}));
      e.dispatchEvent(new Event('change', {bubbles: true}));
      if (submit) {
        e.dispatchEvent(new KeyboardEvent('keydown', {key: 'Enter', code: 'Enter', keyCode: 13, bubbles: true}));
        e.dispatchEvent(new KeyboardEvent('keyup', {key: 'Enter', code: 'Enter', keyCode: 13, bubbles: true}));
        if (e.form && e.form.requestSubmit) e.form.requestSubmit();
      }
    }
  };
  document.addEventListener('pointerdown', function (event) {
    viewAnchor = null;
    // Prefer the player the user selected, including a paused player in the feed.
    for (var e = event.target, depth = 0; e && depth < 5; e = e.parentElement, depth++) {
      var candidates = e.tagName === 'VIDEO' ? [e] : e.querySelectorAll ? Array.from(e.querySelectorAll('video')) : [];
      if (candidates.length === 1) {
        selectedVideo = preferredVideo = candidates[0];
        starts.set(preferredVideo, ++sequence);
        return;
      }
      if (candidates.length > 1) return;
    }
  }, true);
  document.addEventListener('scroll', function () {
    if (fullView || navigationPending) return;
    if (viewAnchor && Date.now() < viewAnchor.until) return;
    viewAnchor = null;
    // A tap belongs to its feed position; after scrolling, choose the video now in view.
    selectedVideo = null;
    preferredVideo = null;
    navigationDirty = true;
  }, true);
  window.addEventListener('resize', function () {
    if (facebookReels() && viewAnchor) window.requestAnimationFrame(restoreReelAnchor);
  });
  ['wheel', 'touchmove'].forEach(function (name) {
    document.addEventListener(name, function () { if (!fullView) viewAnchor = null; }, {passive: true});
  });
  document.addEventListener('focusin', function (event) {
    var e = event.target;
    if (e.type === 'password') return;
    if (e.tagName === 'INPUT' || e.tagName === 'TEXTAREA' || e.isContentEditable) {
      if (e.tagName === 'INPUT' && !['text', 'search', 'email', 'url', 'tel', 'number'].includes(e.type)) return;
      emit({kind: 'input', text: e.isContentEditable ? e.textContent : e.value});
    }
  });
  new MutationObserver(scheduleScan).observe(document.documentElement, {childList: true, subtree: true});
  scan();
  document.addEventListener('play', function (event) {
    if (background && /^(VIDEO|AUDIO)$/.test(event.target.tagName)) event.target.pause();
  }, true);

  // --- YTCar Mod: YouTube AdBlock, Hide "Mở ứng dụng", Auto-Fullscreen, Voice Auto-Play ---
  (function initYTCarModEnhancements() {
    var host = (location.hostname || '').toLowerCase();
    if (host.indexOf('youtube.com') < 0) return;

    var styleId = 'ytcar-mod-style';
    if (!document.getElementById(styleId)) {
      var st = document.createElement('style');
      st.id = styleId;
      st.textContent = [
        'ytm-app-banner, .open-app-button, a[href*="applink"], a[href*="play.google.com/store/apps/details?id=com.google.android.youtube"] { display: none !important; }',
        'ytm-promoted-sparkles-web-renderer, ytm-ad-slot-renderer, ytd-ad-slot-renderer, ytm-banner-promo-renderer, .ytp-ad-overlay-container, .ytp-ad-message-container { display: none !important; }',
        'ytm-comments-entry-point-header-renderer, ytm-comments-entry-point-teaser-renderer, ytm-comment-teaser-renderer, ytm-comment-section-renderer, ytm-item-section-renderer[section-identifier="comment-item-section"], ytm-engagement-panel[data-target-id="engagement-panel-comments-section"], .comments-entry-point-teaser, .comment-teaser, [class*="comment-teaser"], [class*="comments-entry-point"], #comments, ytd-comments { display: none !important; height: 0 !important; min-height: 0 !important; margin: 0 !important; padding: 0 !important; }',
        '.ytp-caption-window-container, .caption-window, .ytp-caption-segment { display: none !important; }',
        'ytm-slim-owner-renderer, ytm-slim-video-action-bar-renderer, .slim-video-action-bar-actions, .slim-video-metadata-actions, .slim-owner-bylines-and-subscribe, ytm-subscribe-button-renderer { display: none !important; height: 0 !important; margin: 0 !important; padding: 0 !important; }',
        'ytm-slim-video-information-renderer, .slim-video-information-content { padding-top: 14px !important; padding-bottom: 14px !important; }',
        'ytm-single-column-watch-next-results-renderer, .watch-below-the-player { padding-bottom: 0 !important; min-height: 0 !important; }'
      ].join('\n');
      (document.head || document.documentElement).appendChild(st);
    }

    var lastSearchUrl = '';
    var lastWatchFsUrl = '';
    var wasAdMuted = false;
    window.__YTCarResetFs = function () { lastWatchFsUrl = ''; };

    function hideOpenAppButtons() {
      var nodes = document.querySelectorAll('button, a');
      for (var i = 0; i < nodes.length; i++) {
        var el = nodes[i];
        var txt = (el.textContent || '').trim();
        if (txt === 'Mở ứng dụng' || txt === 'Open app' || txt === 'Open App') {
          el.style.setProperty('display', 'none', 'important');
        }
      }
      if (location.pathname === '/watch') {
        var btns = document.querySelectorAll('button');
        for (var b = 0; b < btns.length; b++) {
          var bt = (btns[b].textContent || '').trim();
          if (bt === 'Đăng ký' || bt === 'Đã đăng ký' || bt === 'Subscribe' || bt === 'Subscribed') {
            var row = btns[b].parentElement;
            for (var up = 0; up < 6 && row && row.parentElement; up++) {
              if (row.querySelector('video, h1, h2')) break;
              var h = row.offsetHeight || 0;
              var w = row.offsetWidth || 0;
              if (h >= 30 && h <= 96 && w >= 240) {
                var nextUp = row.parentElement;
                if (nextUp && !nextUp.querySelector('video, h1, h2') && (nextUp.offsetHeight || 0) <= 96) {
                  row = nextUp;
                  continue;
                }
                row.style.setProperty('display', 'none', 'important');
                row.style.setProperty('height', '0', 'important');
                row.style.setProperty('margin', '0', 'important');
                row.style.setProperty('padding', '0', 'important');
                var prev = row.previousElementSibling;
                if (prev && !prev.dataset.ytcarPadded) {
                  prev.dataset.ytcarPadded = '1';
                  prev.style.setProperty('padding-top', '12px', 'important');
                  prev.style.setProperty('padding-bottom', '12px', 'important');
                }
                break;
              }
              row = row.parentElement;
            }
          }
        }
        var commentNodes = document.querySelectorAll('ytm-comments-entry-point-header-renderer, ytm-comments-entry-point-teaser-renderer, ytm-comment-teaser-renderer, .comments-entry-point-teaser, .comment-teaser, [class*="comment-teaser"], [class*="comments-entry-point"]');
        for (var c = 0; c < commentNodes.length; c++) {
          var sec = commentNodes[c].closest('ytm-item-section-renderer');
          if (sec) sec.remove();
          else commentNodes[c].remove();
        }
        var sections = document.querySelectorAll('ytm-item-section-renderer');
        for (var s = 0; s < sections.length; s++) {
          var sEl = sections[s];
          if (sEl.querySelector('ytm-video-with-context-renderer, ytm-compact-video-renderer, ytm-compact-playlist-renderer, ytm-compact-radio-renderer')) continue;
          var sTxt = (sEl.textContent || '').trim();
          if (sTxt === '' || sTxt.indexOf('Bình luận') === 0 || sTxt.indexOf('Comments') === 0) {
            sEl.remove();
          }
        }
      }
    }

    function handleYoutubeAds() {
      var player = document.getElementById('movie_player') || document.querySelector('.html5-video-player');
      var isAd = !!(player && (player.classList.contains('ad-showing') || player.classList.contains('ad-interrupting')));
      var v = document.querySelector('video');
      if (isAd) {
        var skipBtns = document.querySelectorAll('.ytp-ad-skip-button, .ytp-ad-skip-button-modern, .ytp-skip-ad-button, button[class*="skip"]');
        for (var i = 0; i < skipBtns.length; i++) {
          try { skipBtns[i].click(); } catch (e) {}
        }
        if (v) {
          if (!v.muted) {
            v.muted = true;
            wasAdMuted = true;
          }
          if (Number.isFinite(v.duration) && v.duration > 0.5 && v.readyState >= 2 && v.currentTime < v.duration - 0.2) {
            try { v.currentTime = v.duration - 0.1; } catch (e) {}
          }
        }
      } else if (wasAdMuted && v) {
        v.muted = false;
        wasAdMuted = false;
        if (v.paused && !background) {
          try { v.play(); } catch (e) {}
        }
      }
    }

    function handleVoiceSearchAutoPlay() {
      if (location.pathname !== '/results' || location.search.indexOf('ytcar_voice=1') < 0) return;
      if (lastSearchUrl === location.href) return;
      var first = document.querySelector('ytm-video-with-context-renderer a[href*="/watch?v="], ytd-video-renderer a#video-title[href*="/watch?v="], a[href*="/watch?v="]');
      if (first) {
        lastSearchUrl = location.href;
        try { first.click(); } catch (e) {}
      }
    }

    function handleAutoFullscreen() {
      if (location.pathname !== '/watch') return;
      var vid = '';
      try { vid = new URLSearchParams(location.search).get('v') || ''; } catch (e) {}
      var key = vid || location.href;
      if (lastWatchFsUrl === key) return;
      if ((document.activeElement && document.activeElement.tagName === 'INPUT') || document.querySelector('ytm-searchbox[has-focus]')) return;
      if (fullView || document.fullscreenElement || document.webkitFullscreenElement) {
        lastWatchFsUrl = key;
        return;
      }
      var v = document.querySelector('video');
      if (!v || v.paused || v.readyState < 2) return;
      var fsBtn = document.querySelector('.fullscreen-icon, button[aria-label*="Toàn màn hình"], button[aria-label*="Fullscreen"], .ytp-fullscreen-button');
      if (fsBtn) {
        lastWatchFsUrl = key;
        try { fsBtn.click(); return; } catch (e) {}
      }
      if (window.YTCarPlayer && window.YTCarPlayer.fullscreen) {
        lastWatchFsUrl = key;
        window.YTCarPlayer.fullscreen();
      }
    }

    function handleAutoUnmute() {
      if (location.pathname !== '/watch' && location.pathname.indexOf('/shorts/') !== 0) return;
      var unmuteBtns = document.querySelectorAll('button.ytp-unmute, .ytm-unmute-button, button[aria-label*="bật tiếng"], button[aria-label*="unmute"]');
      for (var i = 0; i < unmuteBtns.length; i++) {
        try { unmuteBtns[i].click(); } catch (e) {}
        unmuteBtns[i].style.setProperty('display', 'none', 'important');
      }
      var allBtns = document.querySelectorAll('button');
      for (var j = 0; j < allBtns.length; j++) {
        var txt = (allBtns[j].textContent || '').toUpperCase();
        if (txt.indexOf('BẬT TIẾNG') >= 0 || txt.indexOf('UNMUTE') >= 0) {
          try { allBtns[j].click(); } catch (e) {}
          allBtns[j].style.setProperty('display', 'none', 'important');
        }
      }
      if (!wasAdMuted) {
        var v = document.querySelector('video');
        if (v && v.muted) {
          try { v.muted = false; } catch (e) {}
        }
      }
    }

    function handleDisableCaptions() {
      var v = document.querySelector('video');
      if (v && v.textTracks) {
        for (var i = 0; i < v.textTracks.length; i++) {
          if (v.textTracks[i].mode !== 'disabled') {
            try { v.textTracks[i].mode = 'disabled'; } catch (e) {}
          }
        }
      }
      var player = document.getElementById('movie_player') || document.querySelector('.html5-video-player');
      if (player) {
        try {
          if (typeof player.unloadModule === 'function') player.unloadModule('captions');
        } catch (e) {}
      }
      var ccBtns = document.querySelectorAll('button.ytp-subtitles-button[aria-pressed="true"], button.ytm-closed-captioning-button[aria-pressed="true"], button[aria-label*="Phụ đề"][aria-pressed="true"], button[aria-label*="Captions"][aria-pressed="true"], button[aria-label*="Subtitles"][aria-pressed="true"]');
      for (var j = 0; j < ccBtns.length; j++) {
        try { ccBtns[j].click(); } catch (e) {}
      }
    }

    setInterval(function () {
      hideOpenAppButtons();
      handleYoutubeAds();
      handleAutoUnmute();
      handleDisableCaptions();
      handleVoiceSearchAutoPlay();
      handleAutoFullscreen();
    }, 250);
  })();

  report();
  schedulePoll();
})();
