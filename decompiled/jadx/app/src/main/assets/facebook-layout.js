(function () {
  'use strict';
  if (!/(^|\.)facebook\.com$/i.test(location.hostname || '')) return;
  if (window.__YTCarFacebookFit) { window.__YTCarFacebookFit(); return; }
  var queued = false;
  function fit() {
    if (!document.head) return;
    var supplied = Number(window.__YTCarViewportWidth);
    var content = (supplied > 0 ? 'width=' + Math.round(supplied) : 'width=device-width') + ', initial-scale=1.0';
    var viewport = document.querySelector('meta[name="viewport"]');
    if (!viewport) {
      viewport = document.createElement('meta');
      viewport.name = 'viewport';
      document.head.appendChild(viewport);
    }
    document.querySelectorAll('meta[name="viewport"]').forEach(function (meta) {
      if (meta.content !== content) meta.content = content;
    });
    if (!document.getElementById('ytcar-facebook-layout')) {
      var style = document.createElement('style');
      style.id = 'ytcar-facebook-layout';
      style.textContent = 'html,body,#viewport,#root,#m_basic,[id^="mount_0_"]{width:100%!important;min-width:0!important;max-width:100%!important;box-sizing:border-box!important;margin-left:0!important;margin-right:0!important;}' +
        '.ytcar-facebook-shell{width:100%!important;min-width:0!important;max-width:100%!important;box-sizing:border-box!important;margin-left:auto!important;margin-right:auto!important;}' +
        'html.ytcar-facebook-reels:not(.ytcar-full-view) video{max-width:100%!important;object-fit:contain!important;object-position:center!important;}';
      document.head.appendChild(style);
    }
    var reels = /^\/reels?(\/|$)/i.test(location.pathname || '');
    document.documentElement.classList.toggle('ytcar-facebook-reels', reels);
    if (!reels || document.documentElement.classList.contains('ytcar-full-view')) return;
    // Constrain overflowing page wrappers, preserving the feed's own heights and
    // snap positions. Changing every video's height makes a mode switch advance a reel.
    var width = supplied > 0 ? supplied : window.innerWidth;
    document.querySelectorAll('video').forEach(function (v) {
      for (var e = v.parentElement; e && e !== document.body; e = e.parentElement) {
        if (!e.getBoundingClientRect) continue;
        var r = e.getBoundingClientRect(), css = window.getComputedStyle(e);
        if (r.width > width + 1 && r.height >= window.innerHeight * 0.5 &&
            /^(block|flex|grid)$/.test(css.display) && !e.classList.contains('ytcar-facebook-shell'))
          e.classList.add('ytcar-facebook-shell');
      }
    });
  }
  function schedule() {
    if (queued) return;
    queued = true;
    window.requestAnimationFrame(function () { queued = false; fit(); });
  }
  window.__YTCarFacebookFit = fit;
  new MutationObserver(schedule).observe(document.documentElement || document,
    {childList: true, subtree: true, attributes: true, attributeFilter: ['content', 'style']});
  window.addEventListener('resize', schedule);
  window.addEventListener('popstate', schedule);
  document.addEventListener('DOMContentLoaded', fit);
  fit();
})();
