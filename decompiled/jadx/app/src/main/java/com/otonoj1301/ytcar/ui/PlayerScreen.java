package com.otonoj1301.ytcar.ui;

import android.app.backup.BackupManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.TextWatcher;
import android.text.format.DateUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.PermissionRequest;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.view.InputDeviceCompat;
import androidx.webkit.JavaScriptReplyProxy;
import androidx.webkit.ProxyConfig;
import androidx.webkit.WebMessageCompat;
import androidx.webkit.WebViewCompat;
import androidx.webkit.WebViewFeature;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.gms.common.internal.ImagesContract;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.PositionRestore;
import com.otonoj1301.ytcar.core.VoiceCommand;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import com.otonoj1301.ytcar.media.PlaybackService;
import com.otonoj1301.ytcar.media.PlayerSnapshot;
import com.otonoj1301.ytcar.mod.MediaButtonHelper;
import com.otonoj1301.ytcar.voice.VoiceController;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class PlayerScreen implements PlaybackService.Endpoint, MediaButtonHelper.SyncCallback {
    private boolean active;
    private final BackupManager backupManager;
    private final BookmarkFaviconLoader bookmarkFavicons;
    private final BookmarkStore bookmarks;
    private boolean bound;
    private final String bridgeScript;
    private boolean changingInput;
    private boolean compact;
    private final ServiceConnection connection;
    private WebChromeClient.CustomViewCallback customCallback;
    private View customView;
    private boolean destroyed;
    private boolean enteringFullView;
    private final TextView error;
    private final String facebookLayoutScript;
    private Toast feedback;
    private final ImageView firstQrImage;
    private final View firstQrImagePanel;
    private boolean firstQrReturnFullView;
    private String firstQrReturnPageToken;
    private BrowserTab firstQrReturnTab;
    private final ImageButton fullViewPlayback;
    private boolean fullViewPlaybackHasState;
    private boolean fullViewPlaybackPlaying;
    private int fullViewRequest;
    private final FrameLayout fullscreen;
    private boolean gestureNavigationFullView;
    private final Runnable hideFullViewPlayback;
    private final Runnable hideStatusMessage;
    private final UiHost host;
    private final ProgressBar loading;
    private int nextWebTabId;
    private String pendingUrl;
    private final SharedPreferences.OnSharedPreferenceChangeListener playbackPreferenceListener;
    private final SharedPreferences playbackPreferences;
    private boolean restoringPlayback;
    private final View root;
    private long scrubDuration;
    private String scrubPageToken;
    private long scrubStart;
    private BrowserTab scrubTab;
    private long scrubTarget;
    private PlaybackService service;
    private final TextView statusMessage;
    private final View statusPanel;
    private boolean switchingTabs;
    private BrowserTab tab;
    private boolean userFullView;
    private final ViewStateStore viewState;
    private boolean visible;
    private final VoiceController voice;
    private final ImageButton voiceAction;
    private final TextView voiceActionHint;
    private final TextView voiceListeningLabel;
    private final View voiceWaveform;
    private PlaybackWebView web;
    private final EditText webInput;
    private final Map<String, BrowserTab> tabs = new LinkedHashMap();
    private final Handler main = new Handler(Looper.getMainLooper());

    @Override // com.otonoj1301.ytcar.mod.MediaButtonHelper.SyncCallback
    public void onSyncUrl(String str) {
        if (this.destroyed || str == null) {
            return;
        }
        if (!this.host.isCar()) {
            openUrl(str);
            return;
        }
        this.active = true;
        this.web.keepPlayback(true);
        BrowserTab browserTab = this.tab;
        resumeWeb(browserTab);
        tabJavascript(browserTab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(false); window.__YTCarResetFs && window.__YTCarResetFs();");
        PlaybackService playbackService = this.service;
        if (playbackService != null) {
            playbackService.attach(this);
        }
        openUrl(str);
        this.userFullView = true;
        BrowserTab browserTab2 = this.tab;
        if (browserTab2 != null) {
            browserTab2.restoreFullView = true;
        }
        compact(true);
    }

    public PlayerScreen(final UiHost uiHost) {
        ServiceConnection serviceConnection = new ServiceConnection() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                if (PlayerScreen.this.destroyed) {
                    return;
                }
                PlayerScreen.this.service = ((PlaybackService.PlayerBinder) iBinder).service();
                PlayerScreen playerScreen = PlayerScreen.this;
                if (playerScreen.host.isCar() && playerScreen.active) {
                    PlayerScreen.this.service.attach(PlayerScreen.this);
                    PlaybackService playbackService = PlayerScreen.this.service;
                    PlayerScreen playerScreen2 = PlayerScreen.this;
                    playbackService.refreshSession(playerScreen2, playerScreen2.tab.snapshot, PlayerScreen.this.tab.canNext, PlayerScreen.this.tab.canPrevious);
                }
                if (PlayerScreen.this.pendingUrl != null) {
                    String str = PlayerScreen.this.pendingUrl;
                    PlayerScreen.this.pendingUrl = null;
                    PlayerScreen.this.openUrl(str);
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                PlayerScreen.this.service = null;
            }
        };
        this.connection = serviceConnection;
        this.host = uiHost;
        SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener = new SharedPreferences.OnSharedPreferenceChangeListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda37
            @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
            public final void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
                this.f$0.lambda$new$0(uiHost, sharedPreferences, str);
            }
        };
        this.playbackPreferenceListener = onSharedPreferenceChangeListener;
        if ((uiHost.context().getApplicationInfo().flags & 2) != 0) {
            WebView.setWebContentsDebuggingEnabled(true);
        }
        ViewStateStore viewStateStore = new ViewStateStore(uiHost.context(), uiHost.isCar());
        this.viewState = viewStateStore;
        this.bookmarks = new BookmarkStore(uiHost.context());
        SharedPreferences sharedPreferencesStore = PlaybackPreferences.store(uiHost.context());
        this.playbackPreferences = sharedPreferencesStore;
        sharedPreferencesStore.registerOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
        this.bookmarkFavicons = new BookmarkFaviconLoader(uiHost.context());
        this.backupManager = new BackupManager(uiHost.context());
        ViewStateStore.Saved saved = viewStateStore.read();
        View viewInflate = LayoutInflater.from(uiHost.context()).inflate(R.layout.player, (ViewGroup) new FrameLayout(uiHost.context()), false);
        this.root = viewInflate;
        ((PlayerLayout) viewInflate).setMediaKeyListener(new Predicate() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda38
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return this.f$0.handleMediaKey((KeyEvent) obj);
            }
        });
        this.error = (TextView) viewInflate.findViewById(R.id.error_message);
        this.statusPanel = viewInflate.findViewById(R.id.status_panel);
        this.statusMessage = (TextView) viewInflate.findViewById(R.id.status_message);
        this.voiceAction = (ImageButton) viewInflate.findViewById(R.id.voice_action);
        this.voiceListeningLabel = (TextView) viewInflate.findViewById(R.id.voice_listening_label);
        this.voiceActionHint = (TextView) viewInflate.findViewById(R.id.voice_action_hint);
        this.voiceWaveform = viewInflate.findViewById(R.id.voice_waveform);
        this.loading = (ProgressBar) viewInflate.findViewById(R.id.loading);
        this.fullscreen = (FrameLayout) viewInflate.findViewById(R.id.fullscreen_container);
        this.firstQrImagePanel = viewInflate.findViewById(R.id.first_qr_image_panel);
        this.firstQrImage = (ImageView) viewInflate.findViewById(R.id.first_qr_image);
        this.fullViewPlayback = (ImageButton) viewInflate.findViewById(R.id.full_view_playback);
        this.hideFullViewPlayback = new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$new$2();
            }
        };
        this.hideStatusMessage = new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$new$3();
            }
        };
        this.webInput = editor(R.id.web_input_container, R.string.input_hint);
        this.bridgeScript = readAsset("player-bridge.js");
        this.facebookLayoutScript = readAsset("facebook-layout.js");
        BrowserTab browserTabTabFor = tabFor(saved.url());
        this.tab = browserTabTabFor;
        browserTabTabFor.currentPageUrl = saved.url();
        this.tab.siteUrl = saved.url();
        PlaybackWebView playbackWebView = this.tab.web;
        this.web = playbackWebView;
        playbackWebView.setVisibility(0);
        this.tab.restore.arm(saved.url(), saved.position());
        this.tab.resumePlaying = Boolean.valueOf(saved.playing());
        this.tab.resumeUrl = saved.url();
        this.voice = new VoiceController(uiHost, new Consumer() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.handleVoice((VoiceCommand) obj);
            }
        }, new Consumer() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda6
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.showStatus((String) obj);
            }
        });
        wireControls();
        updateSnapshot(PlayerSnapshot.idle());
        this.bound = uiHost.context().bindService(new Intent(uiHost.context(), (Class<?>) PlaybackService.class).setAction(PlaybackService.CONNECT), serviceConnection, 1);
        openUrl(saved.url());
        if (saved.fullView()) {
            this.userFullView = true;
            this.tab.restoreFullView = true;
            compact(true);
        }
        MediaButtonHelper.registerSync(this.host.isCar(), this);
        MediaButtonHelper.registerVoiceHaloFromRoot(this.root);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0(final UiHost uiHost, SharedPreferences sharedPreferences, String str) {
        if (PlaybackPreferences.VIDEO_QUALITY.equals(str)) {
            this.main.post(new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.syncVideoQuality();
                }
            });
        } else if (PlaybackPreferences.FIRST_QR_IMAGE.equals(str)) {
            this.main.post(new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$new$1(uiHost);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$1(UiHost uiHost) {
        if (PlaybackPreferences.firstQrImage(uiHost.context()) == null) {
            hideFirstQrImage();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$2() {
        if (this.compact && this.fullViewPlaybackPlaying) {
            this.fullViewPlayback.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$3() {
        this.statusPanel.setVisibility(8);
        this.voiceAction.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class BrowserTab {
        String acceptedUrl;
        boolean advertisement;
        boolean audioMuted;
        boolean canNext;
        boolean canPrevious;
        String currentPageUrl;
        String failure;
        final String key;
        long lastSaved;
        boolean loading;
        String pageToken;
        boolean playOnReturn;
        int progress;
        boolean restoreFullView;
        Boolean resumePlaying;
        String resumeUrl;
        String siteUrl;
        String videoId;
        final PlaybackWebView web;
        boolean webPaused;
        long resumeAttempt = -1;
        long resumeAudibleSince = -1;
        final PositionRestore restore = new PositionRestore();
        PlayerSnapshot snapshot = PlayerSnapshot.idle();

        BrowserTab(String str) {
            this.web = new PlaybackWebView(PlayerScreen.this.host.context());
            this.key = str;
            PlayerScreen.this.configureWeb(this);
        }
    }

    private boolean sameSite(String str, String str2) {
        if (str == null || str2 == null) {
            return false;
        }
        if (NavigationRules.isYoutube(str) && NavigationRules.isYoutube(str2)) {
            return true;
        }
        if (NavigationRules.isVtvgo(str) && NavigationRules.isVtvgo(str2)) {
            return true;
        }
        if (NavigationRules.isTv360(str) && NavigationRules.isTv360(str2)) {
            return true;
        }
        return NavigationRules.sameOrigin(str, str2);
    }

    private boolean sameSite(BrowserTab browserTab, String str) {
        return sameSite(browserTab.siteUrl, str) || sameSite(browserTab.currentPageUrl, str);
    }

    private BrowserTab existingSiteTab(String str) {
        boolean zIsYoutube = NavigationRules.isYoutube(str);
        Map<String, BrowserTab> map = this.tabs;
        if (zIsYoutube) {
            return map.get("youtube");
        }
        for (BrowserTab browserTab : map.values()) {
            if (str.equals(browserTab.siteUrl)) {
                return browserTab;
            }
        }
        return null;
    }

    private BrowserTab existingPageTab(String str) {
        BrowserTab browserTabExistingSiteTab = existingSiteTab(str);
        if (browserTabExistingSiteTab != null) {
            return browserTabExistingSiteTab;
        }
        for (BrowserTab browserTab : this.tabs.values()) {
            if (!"youtube".equals(browserTab.key) && sameSite(browserTab, str)) {
                return browserTab;
            }
        }
        return null;
    }

    private BrowserTab newWebTab() {
        StringBuilder sb = new StringBuilder("web");
        int i = this.nextWebTabId + 1;
        this.nextWebTabId = i;
        sb.append(i);
        String string = sb.toString();
        BrowserTab browserTab = new BrowserTab(string);
        this.tabs.put(string, browserTab);
        return browserTab;
    }

    private BrowserTab tabFor(String str) {
        if (NavigationRules.isYoutube(str)) {
            BrowserTab browserTab = this.tabs.get("youtube");
            if (browserTab != null) {
                return browserTab;
            }
            BrowserTab browserTab2 = new BrowserTab("youtube");
            this.tabs.put("youtube", browserTab2);
            return browserTab2;
        }
        BrowserTab browserTabExistingPageTab = existingPageTab(str);
        return browserTabExistingPageTab != null ? browserTabExistingPageTab : newWebTab();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void configureWeb(final BrowserTab browserTab) {
        final PlaybackWebView playbackWebView = browserTab.web;
        playbackWebView.setVisibility(4);
        playbackWebView.setBackgroundColor(-15724009);
        ((FrameLayout) this.root.findViewById(R.id.browser_container)).addView(playbackWebView, 0, new FrameLayout.LayoutParams(-1, -1));
        playbackWebView.getSettings().setJavaScriptEnabled(true);
        playbackWebView.getSettings().setDomStorageEnabled(true);
        playbackWebView.getSettings().setUseWideViewPort(true);
        playbackWebView.getSettings().setLoadWithOverviewMode(true);
        playbackWebView.getSettings().setTextZoom(100);
        playbackWebView.getSettings().setMediaPlaybackRequiresUserGesture(false);
        playbackWebView.getSettings().setAllowFileAccess(false);
        playbackWebView.getSettings().setAllowContentAccess(false);
        playbackWebView.getSettings().setSupportZoom(true);
        playbackWebView.getSettings().setBuiltInZoomControls(true);
        playbackWebView.getSettings().setDisplayZoomControls(false);
        playbackWebView.getSettings().setMixedContentMode(1);
        CookieManager.getInstance().setAcceptThirdPartyCookies(playbackWebView, true);
        playbackWebView.setWebViewClient(new BrowserClient(browserTab));
        playbackWebView.setWebChromeClient(new ChromeClient(browserTab));
        playbackWebView.setWidthChangedListener(new PlaybackWebView.WidthChangedListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda10
            @Override // com.otonoj1301.ytcar.ui.PlaybackWebView.WidthChangedListener
            public final void onWidthChanged(int i) {
                this.f$0.lambda$configureWeb$0(browserTab, i);
            }
        });
        if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(playbackWebView, this.facebookLayoutScript, VoiceCommand$$ExternalSyntheticRecord0.m131m(new Object[]{"https://facebook.com", "https://*.facebook.com"}));
        }
        if (WebViewFeature.isFeatureSupported("WEB_MESSAGE_LISTENER")) {
            WebViewCompat.addWebMessageListener(playbackWebView, "YTCarBridge", VoiceCommand$$ExternalSyntheticRecord0.m131m(new Object[]{ProxyConfig.MATCH_ALL_SCHEMES}), new WebViewCompat.WebMessageListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda11
                @Override // androidx.webkit.WebViewCompat.WebMessageListener
                public final void onPostMessage(WebView webView, WebMessageCompat webMessageCompat, Uri uri, boolean z, JavaScriptReplyProxy javaScriptReplyProxy) {
                    this.f$0.lambda$configureWeb$1(browserTab, playbackWebView, webView, webMessageCompat, uri, z, javaScriptReplyProxy);
                }
            });
        } else {
            showStatus(this.host.context().getString(R.string.update_webview));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$configureWeb$1(BrowserTab browserTab, PlaybackWebView playbackWebView, WebView webView, WebMessageCompat webMessageCompat, Uri uri, boolean z, JavaScriptReplyProxy javaScriptReplyProxy) {
        if (this.destroyed || !z || browserTab.pageToken == null || browserTab.acceptedUrl == null || !NavigationRules.sameOrigin(uri.toString(), browserTab.acceptedUrl) || !NavigationRules.sameOrigin(browserTab.acceptedUrl, String.valueOf(playbackWebView.getUrl()))) {
            return;
        }
        receive(browserTab, webMessageCompat.getData());
    }

    private void tabJavascript(BrowserTab browserTab, String str) {
        if (this.destroyed || browserTab.pageToken == null) {
            return;
        }
        browserTab.web.evaluateJavascript(str, null);
    }

    static int cssViewportWidth(int i, float f, boolean z) {
        if (!z) {
            i = Math.round(i / Math.max(1.0f, f));
        }
        return Math.max(1, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: syncFacebookViewport, reason: merged with bridge method [inline-methods] */
    public void lambda$configureWeb$0(BrowserTab browserTab, int i) {
        if (this.destroyed || i <= 0 || browserTab.pageToken == null || !NavigationRules.isFacebook(browserTab.currentPageUrl)) {
            return;
        }
        tabJavascript(browserTab, "window.__YTCarViewportWidth=" + cssViewportWidth(i, browserTab.web.getResources().getDisplayMetrics().density, this.host.isCar()) + ";window.__YTCarFacebookFit&&window.__YTCarFacebookFit()");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncVideoQuality() {
        if (this.destroyed) {
            return;
        }
        String str = "window.YTCarPlayer && window.YTCarPlayer.setQuality(" + JSONObject.quote(PlaybackPreferences.videoQuality(this.host.context())) + ")";
        Iterator<BrowserTab> it = this.tabs.values().iterator();
        while (it.hasNext()) {
            tabJavascript(it.next(), str);
        }
    }

    private void pauseWeb(BrowserTab browserTab) {
        if (browserTab.webPaused) {
            return;
        }
        browserTab.web.onPause();
        browserTab.webPaused = true;
    }

    private void resumeWeb(BrowserTab browserTab) {
        if (browserTab.webPaused) {
            browserTab.web.onResume();
            browserTab.webPaused = false;
        }
    }

    private void selectTab(BrowserTab browserTab) {
        String str;
        if (this.tab == browserTab) {
            return;
        }
        saveView();
        this.tab.restoreFullView = this.compact && this.userFullView;
        this.switchingTabs = true;
        suspendFullscreenForTabSwitch();
        this.switchingTabs = false;
        showBookmarks(false);
        closePageInput();
        BrowserTab browserTab2 = this.tab;
        browserTab2.playOnReturn = browserTab2.snapshot.playing();
        tabJavascript(this.tab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)");
        BrowserTab browserTab3 = this.tab;
        browserTab3.snapshot = pausedSnapshot(browserTab3.snapshot);
        this.web.keepPlayback(false);
        pauseWeb(this.tab);
        this.web.setVisibility(4);
        this.tab = browserTab;
        PlaybackWebView playbackWebView = browserTab.web;
        this.web = playbackWebView;
        playbackWebView.keepPlayback(true);
        this.web.setVisibility(0);
        resumeWeb(this.tab);
        boolean z = this.tab.playOnReturn;
        this.tab.playOnReturn = false;
        BrowserTab browserTab4 = this.tab;
        if (z) {
            str = "window.YTCarPlayer && (window.YTCarPlayer.setBackground(false),window.YTCarPlayer.command(\"play\",0))";
        } else {
            str = "window.YTCarPlayer && window.YTCarPlayer.setBackground(false)";
        }
        tabJavascript(browserTab4, str);
        this.loading.setProgress(this.tab.progress);
        this.loading.setVisibility(this.tab.loading ? 0 : 8);
        this.error.setText(this.tab.failure);
        this.error.setVisibility(this.tab.failure == null ? 8 : 0);
        updateTabs();
        updateSnapshot(this.tab.snapshot);
        if (this.tab.restoreFullView && this.tab.pageToken != null) {
            this.userFullView = true;
            compact(true);
        }
        PlaybackService playbackService = this.service;
        if (playbackService != null) {
            playbackService.resetForNavigation(this);
            this.service.reportNavigation(this, this.tab.canNext, this.tab.canPrevious);
            this.service.report(this, this.tab.snapshot);
        }
    }

    private void selectSite(String str) {
        if (this.destroyed) {
            return;
        }
        BrowserTab browserTabExistingSiteTab = existingSiteTab(str);
        if (browserTabExistingSiteTab == null) {
            openUrl(str, newWebTab());
            return;
        }
        if (browserTabExistingSiteTab.currentPageUrl == null) {
            openUrl(str, browserTabExistingSiteTab);
        } else if (browserTabExistingSiteTab == this.tab) {
            openUrl(str);
        } else {
            browserTabExistingSiteTab.siteUrl = str;
            selectTab(browserTabExistingSiteTab);
        }
    }

    public View view() {
        return this.root;
    }

    private int dp(int i) {
        return Math.round(i * this.host.context().getResources().getDisplayMetrics().density);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0043 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private String readAsset(String str) {
        try {
            InputStream inputStreamOpen = this.host.context().getAssets().open(str);
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int i = inputStreamOpen.read(bArr);
                        if (i == -1) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, i);
                        if (inputStreamOpen != null) {
                            try {
                                inputStreamOpen.close();
                            } catch (Throwable th) {
                                th.addSuppressed(th);
                            }
                        }
                        throw th;
                    }
                    String string = byteArrayOutputStream.toString(StandardCharsets.UTF_8.name());
                    byteArrayOutputStream.close();
                    if (inputStreamOpen != null) {
                        inputStreamOpen.close();
                    }
                    return string;
                } catch (Throwable th2) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                throw th4;
            }
        } catch (IOException e) {
            throw new IllegalStateException("Missing asset " + str, e);
        }
    }

    private EditText editor(int i, int i2) {
        final EditText editTextCreateEditor = this.host.createEditor();
        editTextCreateEditor.setSingleLine(true);
        editTextCreateEditor.setHint(i2);
        editTextCreateEditor.setTextSize(14.0f);
        editTextCreateEditor.setTextColor(-657414);
        editTextCreateEditor.setHintTextColor(-5919301);
        editTextCreateEditor.setImeOptions(2);
        ((FrameLayout) this.root.findViewById(i)).addView(editTextCreateEditor, new FrameLayout.LayoutParams(-1, -1));
        editTextCreateEditor.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$editor$0(editTextCreateEditor, view);
            }
        });
        return editTextCreateEditor;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$editor$0(EditText editText, View view) {
        this.host.startInput(editText);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$0(View view) {
        selectSite(NavigationRules.YOUTUBE);
    }

    private void wireControls() {
        this.root.findViewById(R.id.youtube).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$0(view);
            }
        });
        this.root.findViewById(R.id.bookmarks).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$1(view);
            }
        });
        this.root.findViewById(R.id.close_bookmarks).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$2(view);
            }
        });
        this.root.findViewById(R.id.close_first_qr_image).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$3(view);
            }
        });
        View viewFindViewById = this.root.findViewById(R.id.save_bookmark);
        viewFindViewById.setVisibility(this.host.isCar() ? 8 : 0);
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$4(view);
            }
        });
        this.root.findViewById(R.id.microphone).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$5(view);
            }
        });
        configureGestureMappings();
        ((PlayerLayout) this.root).setEmptyVoiceTouchDismiss(new BooleanSupplier() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda29
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                return this.f$0.lambda$wireControls$6();
            }
        }, new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.finishOrCancelVoiceSearch();
            }
        });
        this.voiceAction.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$7(view);
            }
        });
        refreshBookmarks();
        this.root.findViewById(R.id.back).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$8(view);
            }
        });
        this.root.findViewById(R.id.full_view).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$9(view);
            }
        });
        this.root.findViewById(R.id.full_view_touch).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$10(view);
            }
        });
        this.fullViewPlayback.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$11(view);
            }
        });
        this.webInput.addTextChangedListener(new TextWatcher() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen.2
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (PlayerScreen.this.changingInput) {
                    return;
                }
                PlayerScreen.this.setPageInput(editable.toString(), false);
            }
        });
        this.root.findViewById(R.id.submit_input).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$12(view);
            }
        });
        this.root.findViewById(R.id.close_input).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$wireControls$13(view);
            }
        });
        this.webInput.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda22
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return this.f$0.lambda$wireControls$14(textView, i, keyEvent);
            }
        });
        this.webInput.setOnKeyListener(new View.OnKeyListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda23
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return this.f$0.lambda$wireControls$15(view, i, keyEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$1(View view) {
        showBookmarks(this.root.findViewById(R.id.bookmark_panel).getVisibility() != 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$2(View view) {
        showBookmarks(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$3(View view) {
        returnFromFirstQrImage();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$4(View view) {
        boolean zSave = this.bookmarks.save(this.web.getTitle(), this.tab.currentPageUrl);
        UiHost uiHost = this.host;
        if (zSave) {
            showStatus(uiHost.context().getString(R.string.bookmark_saved));
            refreshBookmarks();
            showBookmarks(true);
            return;
        }
        showStatus(uiHost.context().getString(R.string.bookmark_limit));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$5(View view) {
        startVoiceSearch();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$wireControls$6() {
        return this.voice.isListening() && VoiceCommand$$ExternalSyntheticRecord0.m(this.voice.partialText());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$7(View view) {
        finishOrCancelVoiceSearch();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$8(View view) {
        back();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$9(View view) {
        toggleFullView();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$10(View view) {
        toggleFullViewPlayback();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$11(View view) {
        toggleFullViewPlayback();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$12(View view) {
        submitPageInput();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$wireControls$13(View view) {
        closePageInput();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$wireControls$14(TextView textView, int i, KeyEvent keyEvent) {
        submitPageInput();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$wireControls$15(View view, int i, KeyEvent keyEvent) {
        if (i != 66 || keyEvent.getAction() != 1) {
            return false;
        }
        submitPageInput();
        return true;
    }

    private void configureGestureMappings() {
        PlayerLayout playerLayout = (PlayerLayout) this.root;
        playerLayout.clearGestureMappings();
        playerLayout.setScrubListener(new PlayerLayout.ScrubListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen.3
            @Override // com.otonoj1301.ytcar.ui.PlayerLayout.ScrubListener
            public boolean start(int i) {
                if (GesturePreferences.SCRUB.equals(GesturePreferences.action(PlayerScreen.this.host.context(), GesturePreferences.GESTURES[i == 2 ? (char) 4 : (char) 5])) && PlayerScreen.this.compact && PlayerScreen.this.tab.snapshot.seekable() && !PlayerScreen.this.tab.advertisement && PlayerScreen.this.service != null) {
                    PlayerScreen playerScreen = PlayerScreen.this;
                    long jPosition = playerScreen.tab.snapshot.position();
                    playerScreen.scrubTarget = jPosition;
                    playerScreen.scrubStart = jPosition;
                    PlayerScreen playerScreen2 = PlayerScreen.this;
                    playerScreen2.scrubDuration = playerScreen2.tab.snapshot.duration();
                    PlayerScreen playerScreen3 = PlayerScreen.this;
                    playerScreen3.scrubTab = playerScreen3.tab;
                    PlayerScreen playerScreen4 = PlayerScreen.this;
                    playerScreen4.scrubPageToken = playerScreen4.tab.pageToken;
                    if (PlayerScreen.this.scrubDuration > 0) {
                        return true;
                    }
                }
                return false;
            }

            @Override // com.otonoj1301.ytcar.ui.PlayerLayout.ScrubListener
            public void move(float f) {
                PlayerScreen playerScreen = PlayerScreen.this;
                playerScreen.scrubTarget = Math.max(0L, Math.min(playerScreen.scrubDuration, PlayerScreen.this.scrubStart + Math.round(((double) f) * PlayerScreen.this.scrubDuration)));
                TextView textView = (TextView) PlayerScreen.this.root.findViewById(R.id.scrub_preview);
                textView.setText(DateUtils.formatElapsedTime(PlayerScreen.this.scrubTarget / 1000) + " / " + DateUtils.formatElapsedTime(PlayerScreen.this.scrubDuration / 1000));
                textView.setVisibility(0);
                textView.bringToFront();
            }

            @Override // com.otonoj1301.ytcar.ui.PlayerLayout.ScrubListener
            public void finish(boolean z) {
                PlayerScreen.this.root.findViewById(R.id.scrub_preview).setVisibility(8);
                if (!z && PlayerScreen.this.compact && PlayerScreen.this.tab == PlayerScreen.this.scrubTab && PlayerScreen.this.scrubPageToken != null && PlayerScreen.this.scrubPageToken.equals(PlayerScreen.this.tab.pageToken) && !PlayerScreen.this.tab.advertisement && PlayerScreen.this.service != null) {
                    PlayerScreen.this.service.seek(PlayerScreen.this.scrubTarget);
                }
                PlayerScreen.this.scrubTab = null;
            }
        });
        Runnable runnable = null;
        Runnable runnable2 = null;
        for (final GesturePreferences.Gesture gesture : GesturePreferences.GESTURES) {
            Runnable runnable3 = new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$configureGestureMappings$0(gesture);
                }
            };
            if (gesture.fingers() == 0) {
                if ("tap_single".equals(gesture.key())) {
                    runnable = runnable3;
                } else if ("tap_double".equals(gesture.key())) {
                    runnable2 = runnable3;
                }
            } else {
                playerLayout.setSwipeGesture(gesture.fingers(), gesture.direction(), runnable3);
            }
        }
        playerLayout.setTapGestures(runnable, runnable2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: performGesture, reason: merged with bridge method [inline-methods] */
    public void lambda$configureGestureMappings$0(GesturePreferences.Gesture gesture) {
        String strAction = GesturePreferences.action(this.host.context(), gesture);
        if (gesture.fingers() == 2 && ((gesture.direction() == 2 || gesture.direction() == 3) && ((GesturePreferences.BACK.equals(strAction) || GesturePreferences.FORWARD_OR_NEXT.equals(strAction)) && (this.compact || this.enteringFullView || this.customView != null)))) {
            if (GesturePreferences.BACK.equals(strAction) && !this.web.canGoBack()) {
                return;
            }
            this.userFullView = true;
            this.gestureNavigationFullView = true;
            this.tab.restoreFullView = true;
            hideCustomView();
            compact(true);
            if (GesturePreferences.BACK.equals(strAction)) {
                this.web.goBack();
                return;
            }
        }
        performGestureAction(strAction);
    }

    private void performGestureAction(String str) {
        str.hashCode();
        switch (str) {
            case "show_tabs":
                if (this.compact || this.enteringFullView || this.customView != null) {
                    exitFullscreen();
                }
                showBookmarks(true);
                break;
            case "video_next":
                command("next", 0L);
                break;
            case "bookmark_previous":
                openAdjacentBookmark(false);
                break;
            case "full_view_toggle":
                toggleFullView();
                break;
            case "reload":
                reloadPage();
                break;
            case "full_view_enter":
                if (!this.compact && !this.enteringFullView && this.customView == null) {
                    toggleFullView();
                    break;
                }
                break;
            case "forward_or_next":
                if (!this.web.canGoForward()) {
                    command("next", 0L);
                    break;
                } else {
                    this.web.goForward();
                    break;
                }
                break;
            case "back":
                back();
                break;
            case "scroll_top":
                if (this.compact || this.enteringFullView || this.customView != null) {
                    exitFullscreen();
                }
                this.web.scrollTo(0, 0);
                javascript("window.scrollTo(0,0); document.querySelectorAll('*').forEach(function(e){if(e.scrollTop>0)e.scrollTop=0;});");
                break;
            case "voice_search":
                startVoiceSearch();
                break;
            case "bookmark_next":
                openAdjacentBookmark(true);
                break;
            case "video_previous":
                command("previous", 0L);
                break;
            case "full_view_exit":
                if (this.compact || this.enteringFullView || this.customView != null) {
                    exitFullscreen();
                    break;
                }
                break;
            case "play_pause":
                toggleGesturePlayback();
                break;
        }
    }

    private void toggleGesturePlayback() {
        if (!this.tab.snapshot.available() || this.service == null) {
            return;
        }
        boolean zPlaying = this.tab.snapshot.playing();
        boolean z = !zPlaying;
        if (this.compact) {
            showFullViewPlayback(z);
        }
        PlaybackService playbackService = this.service;
        if (zPlaying) {
            playbackService.pause();
        } else {
            playbackService.play();
        }
    }

    @Override // com.otonoj1301.ytcar.media.PlaybackService.Endpoint
    public void openUrl(String str) {
        if (this.destroyed || !NavigationRules.isHttps(str)) {
            return;
        }
        openUrl(str, tabFor(str));
    }

    private void openUrl(String str, BrowserTab browserTab) {
        if (this.destroyed || !NavigationRules.isHttps(str)) {
            return;
        }
        hideFirstQrImage();
        selectTab(browserTab);
        this.tab.currentPageUrl = str;
        if (this.tab.siteUrl == null) {
            this.tab.siteUrl = str;
        }
        if (this.web.getUrl() != null) {
            this.tab.restore.cancel();
            this.tab.resumePlaying = null;
        }
        exitFullscreen();
        showBookmarks(false);
        closePageInput();
        updateTabs();
        this.tab.pageToken = null;
        this.tab.acceptedUrl = null;
        this.tab.failure = null;
        this.tab.loading = true;
        this.tab.snapshot = PlayerSnapshot.idle();
        BrowserTab browserTab2 = this.tab;
        browserTab2.canPrevious = false;
        browserTab2.canNext = false;
        updateSnapshot(this.tab.snapshot);
        PlaybackService playbackService = this.service;
        if (playbackService != null) {
            playbackService.resetForNavigation(this);
        }
        this.error.setVisibility(8);
        this.web.getSettings().setLoadWithOverviewMode(!NavigationRules.isFacebook(str));
        this.web.loadUrl(str);
    }

    public void handleLaunch(Intent intent) {
        String str;
        if (intent == null) {
            return;
        }
        if ("android.media.action.MEDIA_PLAY_FROM_SEARCH".equals(intent.getAction())) {
            String stringExtra = intent.getStringExtra(SearchIntents.EXTRA_QUERY);
            this.pendingUrl = (stringExtra == null || VoiceCommand$$ExternalSyntheticRecord0.m(stringExtra)) ? NavigationRules.YOUTUBE : NavigationRules.youtubeSearch(stringExtra);
        } else if ("android.intent.action.VIEW".equals(intent.getAction()) && intent.getData() != null && "ytcar".equals(intent.getData().getScheme()) && "youtube".equals(intent.getData().getHost())) {
            this.pendingUrl = NavigationRules.youtubeSearch(intent.getData().getQueryParameter("q"));
        }
        if (this.service == null || (str = this.pendingUrl) == null) {
            return;
        }
        this.pendingUrl = null;
        openUrl(str);
    }

    /* JADX INFO: renamed from: com.otonoj1301.ytcar.ui.PlayerScreen$5, reason: invalid class name */
    static /* synthetic */ class AnonymousClass5 {
        static final /* synthetic */ int[] $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type;

        static {
            int[] iArr = new int[VoiceCommand.Type.values().length];
            $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type = iArr;
            try {
                iArr[VoiceCommand.Type.OPEN_YOUTUBE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.SEARCH_YOUTUBE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.OPEN_WEB.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.PLAY.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.PAUSE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.SEEK_RELATIVE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.SEEK_ABSOLUTE.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.BACK.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[VoiceCommand.Type.FULLSCREEN.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    public void handleVoice(VoiceCommand voiceCommand) {
        switch (AnonymousClass5.$SwitchMap$com$otonoj1301$ytcar$core$VoiceCommand$Type[voiceCommand.type().ordinal()]) {
            case 1:
                openUrl(NavigationRules.YOUTUBE);
                break;
            case 2:
                openUrl(NavigationRules.youtubeSearch(voiceCommand.text()).concat("&ytcar_voice=1"));
                break;
            case 3:
                try {
                    openUrl(NavigationRules.address(voiceCommand.text(), false));
                } catch (IllegalArgumentException unused) {
                    return;
                }
                break;
            case 4:
                PlaybackService playbackService = this.service;
                if (playbackService != null) {
                    playbackService.play();
                }
                break;
            case 5:
                PlaybackService playbackService2 = this.service;
                if (playbackService2 != null) {
                    playbackService2.pause();
                }
                break;
            case 6:
                PlaybackService playbackService3 = this.service;
                if (playbackService3 != null) {
                    playbackService3.seekRelative(voiceCommand.milliseconds());
                }
                break;
            case 7:
                PlaybackService playbackService4 = this.service;
                if (playbackService4 != null) {
                    playbackService4.seek(voiceCommand.milliseconds());
                }
                break;
            case 8:
                back();
                break;
            case 9:
                if (!this.compact && !this.enteringFullView) {
                    toggleFullView();
                    break;
                }
                break;
        }
    }

    @Override // com.otonoj1301.ytcar.media.PlaybackService.Endpoint
    public void command(final String str, final long j) {
        if (GesturePreferences.VOICE_SEARCH.equals(str)) {
            startVoiceSearch();
            return;
        }
        if (!this.restoringPlayback) {
            this.tab.resumePlaying = null;
            if ("play".equals(str) || "seek".equals(str) || "stop".equals(str)) {
                this.tab.restore.cancel();
            }
        }
        this.web.keepPlayback(true);
        if (this.tab.webPaused) {
            resumeWeb(this.tab);
        }
        if (this.compact && "youtube".equals(this.tab.key) && (("next".equals(str) || "previous".equals(str)) && this.tab.pageToken != null)) {
            final BrowserTab browserTab = this.tab;
            final String str2 = browserTab.pageToken;
            browserTab.web.evaluateJavascript("window.YTCarPlayer && window.YTCarPlayer.prepareShortcut(" + JSONObject.quote(str) + ")", new ValueCallback() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda14
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    this.f$0.lambda$command$0(browserTab, str2, str, j, (String) obj);
                }
            });
            return;
        }
        sendCommand(str, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$command$0(BrowserTab browserTab, String str, String str2, long j, String str3) {
        if (!this.destroyed && this.tab == browserTab && str.equals(browserTab.pageToken)) {
            if ("true".equals(str3)) {
                dispatchYoutubeShortcut(browserTab.web, str2);
            } else {
                sendCommand(str2, j);
            }
        }
    }

    private void dispatchYoutubeShortcut(WebView webView, String str) {
        int i = "next".equals(str) ? 42 : 44;
        long jUptimeMillis = SystemClock.uptimeMillis();
        webView.requestFocus();
        webView.dispatchKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, 59, 0, 1, -1, 0, 0, InputDeviceCompat.SOURCE_KEYBOARD));
        webView.dispatchKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 0, i, 0, 1, -1, 0, 0, InputDeviceCompat.SOURCE_KEYBOARD));
        webView.dispatchKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, i, 0, 1, -1, 0, 0, InputDeviceCompat.SOURCE_KEYBOARD));
        webView.dispatchKeyEvent(new KeyEvent(jUptimeMillis, jUptimeMillis, 1, 59, 0, 0, -1, 0, 0, InputDeviceCompat.SOURCE_KEYBOARD));
    }

    private void sendCommand(String str, long j) {
        javascript("window.YTCarPlayer && window.YTCarPlayer.command(" + JSONObject.quote(str) + "," + j + ")");
    }

    private void javascript(String str) {
        if (this.destroyed || this.tab.pageToken == null) {
            return;
        }
        this.web.evaluateJavascript(str, null);
    }

    private void receive(String str) {
        receive(this.tab, str);
    }

    private void receive(BrowserTab browserTab, String str) {
        if (this.destroyed || str == null || str.length() > 16384) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (browserTab.pageToken != null && browserTab.pageToken.equals(jSONObject.optString("pageId"))) {
                String strOptString = jSONObject.optString("kind");
                int iHashCode = strOptString.hashCode();
                if (iHashCode == 100358090) {
                    if (strOptString.equals("input") && browserTab == this.tab && this.active && this.host.isCar() && this.visible && this.root.findViewById(R.id.bookmark_panel).getVisibility() != 0) {
                        this.changingInput = true;
                        this.webInput.setText(jSONObject.optString("text"));
                        EditText editText = this.webInput;
                        editText.setSelection(editText.length());
                        this.changingInput = false;
                        this.root.findViewById(R.id.web_input_row).setVisibility(0);
                        this.host.startInput(this.webInput);
                        return;
                    }
                    return;
                }
                if (iHashCode == 109757585) {
                    if (strOptString.equals("state")) {
                        PlayerSnapshot playerSnapshotFromJson = PlayerSnapshot.fromJson(jSONObject);
                        boolean z = browserTab.snapshot.playing() != playerSnapshotFromJson.playing();
                        browserTab.audioMuted = jSONObject.optBoolean("muted");
                        browserTab.snapshot = playerSnapshotFromJson;
                        browserTab.canNext = jSONObject.optBoolean("canNext");
                        browserTab.canPrevious = jSONObject.optBoolean("canPrevious");
                        String strOptString2 = jSONObject.optString(ImagesContract.URL, browserTab.acceptedUrl);
                        if (NavigationRules.sameOrigin(strOptString2, browserTab.acceptedUrl)) {
                            browserTab.currentPageUrl = strOptString2;
                            Context context = this.host.context();
                            boolean zIsCar = this.host.isCar();
                            MediaButtonHelper.saveSyncUrl(context, zIsCar, strOptString2);
                            if (!zIsCar) {
                                tabJavascript(browserTab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)");
                            }
                        }
                        if (browserTab == this.tab && this.active) {
                            String strOptString3 = jSONObject.optString("videoId");
                            if (!strOptString3.isEmpty() && !strOptString3.equals(browserTab.videoId)) {
                                if (browserTab.videoId != null && this.customView != null) {
                                    hideCustomView();
                                    compact(true);
                                }
                                browserTab.videoId = strOptString3;
                            }
                            browserTab.advertisement = jSONObject.optBoolean("advertisement");
                            long next = browserTab.restore.next(browserTab.currentPageUrl, playerSnapshotFromJson.position(), playerSnapshotFromJson.duration(), playerSnapshotFromJson.seekable(), browserTab.advertisement, SystemClock.elapsedRealtime());
                            if (next >= 0) {
                                sendCommand("seek", next);
                                if (!Boolean.TRUE.equals(browserTab.resumePlaying)) {
                                    sendCommand("pause", 0L);
                                }
                            }
                            updateSnapshot(playerSnapshotFromJson);
                            if (!this.visible) {
                                this.web.keepPlayback(playerSnapshotFromJson.playing());
                                if (!playerSnapshotFromJson.playing()) {
                                    pauseWeb(browserTab);
                                }
                            }
                            PlaybackService playbackService = this.service;
                            if (playbackService != null) {
                                playbackService.reportNavigation(this, jSONObject.optBoolean("canNext"), jSONObject.optBoolean("canPrevious"));
                                this.service.report(this, playerSnapshotFromJson);
                                if (playerSnapshotFromJson.available() && !browserTab.advertisement) {
                                    this.service.reportArtwork(this, browserTab.currentPageUrl, jSONObject.optString("artwork"));
                                }
                            }
                            restorePlayback();
                            if (z || SystemClock.elapsedRealtime() - browserTab.lastSaved >= 5000) {
                                saveView();
                                return;
                            }
                            return;
                        }
                        if (playerSnapshotFromJson.playing()) {
                            tabJavascript(browserTab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)");
                        }
                        browserTab.snapshot = pausedSnapshot(playerSnapshotFromJson);
                        return;
                    }
                    return;
                }
                if (iHashCode == 954925063 && strOptString.equals("message") && browserTab == this.tab && this.active) {
                    showStatus(jSONObject.optString("text"));
                }
            }
        } catch (IllegalArgumentException | JSONException e) {
            Log.w("YTCar", "Invalid player message", e);
        }
    }

    private void startVoiceSearch() {
        if (this.destroyed || !this.visible) {
            return;
        }
        if (this.service != null && this.tab.snapshot.playing()) {
            this.service.pause();
        }
        this.voice.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishOrCancelVoiceSearch() {
        if (this.voice.submitPartialOrCancel()) {
            return;
        }
        this.main.removeCallbacks(this.hideStatusMessage);
        this.statusPanel.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateSnapshot(PlayerSnapshot playerSnapshot) {
        this.tab.snapshot = playerSnapshot;
        syncFullViewPlayback(playerSnapshot, false);
        if (playerSnapshot.playing()) {
            boolean z = this.visible;
            UiHost uiHost = this.host;
            if (z) {
                uiHost.window().addFlags(128);
                return;
            } else {
                uiHost.window().clearFlags(128);
                return;
            }
        }
        this.host.window().clearFlags(128);
    }

    private void toggleFullViewPlayback() {
        if (this.compact && this.tab.snapshot.available() && this.service != null) {
            boolean zPlaying = this.tab.snapshot.playing();
            showFullViewPlayback(!zPlaying);
            PlaybackService playbackService = this.service;
            if (zPlaying) {
                playbackService.pause();
            } else {
                playbackService.play();
            }
        }
    }

    private void syncFullViewPlayback(PlayerSnapshot playerSnapshot, boolean z) {
        if (!this.compact || !playerSnapshot.available()) {
            this.main.removeCallbacks(this.hideFullViewPlayback);
            this.fullViewPlayback.setVisibility(8);
            this.fullViewPlaybackHasState = false;
            return;
        }
        if (z || !playerSnapshot.playing() || !this.fullViewPlaybackHasState || !this.fullViewPlaybackPlaying) {
            showFullViewPlayback(playerSnapshot.playing());
        }
        this.fullViewPlaybackHasState = true;
        this.fullViewPlaybackPlaying = playerSnapshot.playing();
    }

    private void showFullViewPlayback(boolean z) {
        this.main.removeCallbacks(this.hideFullViewPlayback);
        this.fullViewPlaybackHasState = true;
        this.fullViewPlaybackPlaying = z;
        this.fullViewPlayback.setImageResource(z ? R.drawable.ic_pause : R.drawable.ic_play);
        this.fullViewPlayback.setContentDescription(this.host.context().getString(z ? R.string.pause : R.string.play));
        this.fullViewPlayback.setVisibility(0);
        this.fullViewPlayback.bringToFront();
        if (z) {
            this.main.postDelayed(this.hideFullViewPlayback, 2000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPageInput(String str, boolean z) {
        javascript("window.YTCarPlayer && window.YTCarPlayer.setInput(" + JSONObject.quote(str) + "," + z + ")");
    }

    private void submitPageInput() {
        setPageInput(this.webInput.getText().toString(), true);
        closePageInput();
    }

    private void closePageInput() {
        this.root.findViewById(R.id.web_input_row).setVisibility(8);
        this.host.stopInput();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showStatus(String str) {
        if (this.destroyed || !this.visible || str == null || VoiceCommand$$ExternalSyntheticRecord0.m(str)) {
            return;
        }
        this.main.removeCallbacks(this.hideStatusMessage);
        this.statusMessage.setText(str);
        VoiceController voiceController = this.voice;
        boolean z = voiceController != null && voiceController.isListening();
        String strPartialText = z ? this.voice.partialText() : "";
        this.voiceListeningLabel.setVisibility(z ? 0 : 8);
        this.voiceWaveform.setVisibility(z ? 0 : 8);
        this.voiceAction.setVisibility(z ? 0 : 8);
        this.voiceActionHint.setVisibility(z ? 0 : 8);
        if (z) {
            boolean zM = VoiceCommand$$ExternalSyntheticRecord0.m(strPartialText);
            TextView textView = this.statusMessage;
            if (zM) {
                strPartialText = this.host.context().getString(R.string.voice_prompt_title);
            }
            textView.setText(strPartialText);
            this.voiceActionHint.setText(!zM ? R.string.voice_tap_search : R.string.voice_tap_stop);
            this.voiceAction.setContentDescription(this.host.context().getString(!zM ? R.string.voice_tap_search : R.string.voice_tap_stop));
        }
        this.statusPanel.setVisibility(0);
        this.statusPanel.bringToFront();
        if (!z) {
            this.main.postDelayed(this.hideStatusMessage, 3500L);
        }
        Toast toast = this.feedback;
        if (toast != null) {
            toast.cancel();
        }
        if (z) {
            return;
        }
        Toast toastMakeText = Toast.makeText(this.host.context(), str, 0);
        this.feedback = toastMakeText;
        toastMakeText.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void compact(boolean z) {
        if (this.host.isCar()) {
            MediaButtonHelper.applyImmersive(this.host.window(), z);
        }
        this.enteringFullView = false;
        if (!z) {
            this.fullViewRequest++;
        }
        this.compact = z;
        this.host.onFullViewChanged(z);
        this.root.findViewById(R.id.header).setVisibility(z ? 8 : 0);
        View viewFindViewById = this.root.findViewById(R.id.full_view_touch);
        viewFindViewById.setVisibility(z ? 0 : 8);
        if (z) {
            viewFindViewById.bringToFront();
        }
        ((PlayerLayout) this.root).setFullscreenGesture(z, new Runnable() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.exitFullscreen();
            }
        });
        if (z) {
            closePageInput();
            showBookmarks(false);
            this.loading.setVisibility(8);
        }
        ImageButton imageButton = (ImageButton) this.root.findViewById(R.id.full_view);
        imageButton.setImageResource(z ? R.drawable.ic_fullscreen_exit : R.drawable.ic_fullscreen);
        imageButton.setContentDescription(this.host.context().getString(z ? R.string.exit_fullscreen : R.string.full_view));
        imageButton.setSelected(z);
        syncFullViewPlayback(this.tab.snapshot, z);
        if (this.fullViewPlayback.getVisibility() == 0) {
            this.fullViewPlayback.bringToFront();
        }
        javascript("window.YTCarPlayer && window.YTCarPlayer.setFullView(" + z + ")");
        if (!this.host.isCar()) {
            this.host.window().getDecorView().setSystemUiVisibility(z ? 4102 : 0);
        }
        saveView();
    }

    private void reloadPage() {
        saveView();
        if (this.tab.snapshot.available() && !this.tab.advertisement) {
            this.tab.restore.arm(this.tab.currentPageUrl, this.tab.snapshot.position());
            BrowserTab browserTab = this.tab;
            browserTab.resumePlaying = Boolean.valueOf(browserTab.snapshot.playing());
            BrowserTab browserTab2 = this.tab;
            browserTab2.resumeUrl = browserTab2.currentPageUrl;
            this.tab.resumeAttempt = -1L;
            this.tab.resumeAudibleSince = -1L;
        }
        this.web.reload();
    }

    private void restorePlayback() {
        if (this.tab.resumePlaying == null || this.service == null || !this.tab.snapshot.available() || this.tab.advertisement) {
            return;
        }
        boolean zEquals = this.tab.currentPageUrl.equals(this.tab.resumeUrl);
        BrowserTab browserTab = this.tab;
        if (!zEquals) {
            browserTab.resumePlaying = null;
            return;
        }
        boolean zBooleanValue = browserTab.resumePlaying.booleanValue();
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        boolean z = this.tab.snapshot.playing() == zBooleanValue && !(zBooleanValue && this.tab.audioMuted);
        if (this.tab.resumeAttempt >= 0 && z) {
            if (this.tab.resumeAudibleSince < 0) {
                this.tab.resumeAudibleSince = jElapsedRealtime;
            }
            if (this.tab.restore.pending()) {
                return;
            }
            if (!zBooleanValue || jElapsedRealtime - this.tab.resumeAudibleSince >= 2000) {
                this.tab.resumePlaying = null;
                return;
            }
            return;
        }
        this.tab.resumeAudibleSince = -1L;
        if (this.tab.resumeAttempt < 0 || jElapsedRealtime - this.tab.resumeAttempt >= 1500) {
            this.tab.resumeAttempt = jElapsedRealtime;
            this.restoringPlayback = true;
            PlaybackService playbackService = this.service;
            try {
                if (zBooleanValue) {
                    playbackService.play();
                } else {
                    playbackService.pause();
                }
                this.restoringPlayback = false;
            } catch (Throwable th) {
                this.restoringPlayback = false;
                throw th;
            }
        }
    }

    private void toggleFullView() {
        if (this.compact || this.enteringFullView || this.customView != null) {
            exitFullscreen();
            return;
        }
        showBookmarks(false);
        if (this.destroyed || this.tab.pageToken == null) {
            return;
        }
        this.userFullView = true;
        this.tab.restoreFullView = true;
        final BrowserTab browserTab = this.tab;
        final String str = browserTab.pageToken;
        final int i = this.fullViewRequest + 1;
        this.fullViewRequest = i;
        this.enteringFullView = true;
        this.web.evaluateJavascript("window.YTCarPlayer && window.YTCarPlayer.setFullView(true)", new ValueCallback() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda33
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                this.f$0.lambda$toggleFullView$0(i, browserTab, str, (String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$toggleFullView$0(int i, BrowserTab browserTab, String str, String str2) {
        if (!this.destroyed && this.enteringFullView && i == this.fullViewRequest && this.tab == browserTab && str.equals(browserTab.pageToken)) {
            compact(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTabs() {
        this.root.findViewById(R.id.youtube).setSelected("youtube".equals(this.tab.key));
        String strValueOf = this.tab.currentPageUrl == null ? String.valueOf(this.web.getUrl()) : this.tab.currentPageUrl;
        selectQuickLink(R.id.vtvgo, strValueOf);
        selectQuickLink(R.id.tv360, strValueOf);
    }

    private void selectQuickLink(int i, String str) {
        View viewFindViewById = this.root.findViewById(i);
        Object tag = viewFindViewById.getTag();
        viewFindViewById.setSelected((tag instanceof String) && NavigationRules.sameOrigin((String) tag, str));
    }

    public void refreshBookmarks() {
        if (this.destroyed) {
            return;
        }
        List<BookmarkStore.Bookmark> list = this.bookmarks.read();
        bindQuickLink(R.id.vtvgo, list.size() > 0 ? list.get(0) : null);
        bindQuickLink(R.id.tv360, list.size() > 1 ? list.get(1) : null);
        this.root.findViewById(R.id.bookmarks).setVisibility(0);
        if (this.root.findViewById(R.id.bookmark_panel).getVisibility() == 0) {
            showBookmarks(true);
        }
        updateTabs();
    }

    private void bindQuickLink(int i, final BookmarkStore.Bookmark bookmark) {
        ImageButton imageButton = (ImageButton) this.root.findViewById(i);
        if (bookmark == null) {
            imageButton.setVisibility(8);
            imageButton.setTag(null);
            imageButton.setOnClickListener(null);
            imageButton.setSelected(false);
            return;
        }
        imageButton.setVisibility(0);
        imageButton.setImageResource(R.drawable.ic_bookmark_site);
        imageButton.setContentDescription(bookmark.title());
        imageButton.setTag(bookmark.url());
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$bindQuickLink$0(bookmark, view);
            }
        });
        this.bookmarkFavicons.load(bookmark.url(), imageButton);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$bindQuickLink$0(BookmarkStore.Bookmark bookmark, View view) {
        selectSite(bookmark.url());
    }

    private void showBookmarks(boolean z) {
        if (z) {
            hideFirstQrImage();
        }
        View viewFindViewById = this.root.findViewById(R.id.bookmark_panel);
        viewFindViewById.setVisibility(z ? 0 : 8);
        this.root.findViewById(R.id.bookmarks).setSelected(z);
        ImageView imageView = (ImageView) this.root.findViewById(R.id.bookmark_qr_image);
        imageView.setImageDrawable(null);
        if (z) {
            String strFirstQrImage = PlaybackPreferences.firstQrImage(this.host.context());
            if (strFirstQrImage != null) {
                try {
                    imageView.setImageURI(Uri.parse(strFirstQrImage));
                } catch (RuntimeException unused) {
                    imageView.setImageDrawable(null);
                }
            }
            this.root.findViewById(R.id.bookmark_qr_empty).setVisibility(imageView.getDrawable() != null ? 8 : 0);
            closePageInput();
            viewFindViewById.bringToFront();
            GridView gridView = (GridView) this.root.findViewById(R.id.bookmark_list);
            final List<BookmarkStore.Bookmark> listBookmarkEntries = bookmarkEntries();
            gridView.setAdapter((ListAdapter) new BaseAdapter(this) { // from class: com.otonoj1301.ytcar.ui.PlayerScreen.4
                final /* synthetic */ PlayerScreen this$0;

                @Override // android.widget.Adapter
                public long getItemId(int i) {
                    return i;
                }

                {
                    this.this$0 = this;
                }

                @Override // android.widget.Adapter
                public int getCount() {
                    return listBookmarkEntries.size();
                }

                @Override // android.widget.Adapter
                public BookmarkStore.Bookmark getItem(int i) {
                    return (BookmarkStore.Bookmark) listBookmarkEntries.get(i);
                }

                @Override // android.widget.Adapter
                public View getView(int i, View view, ViewGroup viewGroup) {
                    if (view == null) {
                        view = LayoutInflater.from(this.this$0.host.context()).inflate(R.layout.site_launcher_item, viewGroup, false);
                    }
                    BookmarkStore.Bookmark item = getItem(i);
                    ImageView imageView2 = (ImageView) view.findViewById(R.id.site_icon);
                    boolean zEquals = NavigationRules.YOUTUBE.equals(item.url());
                    imageView2.setTag(null);
                    imageView2.setImageResource(zEquals ? R.drawable.ic_youtube : R.drawable.ic_bookmark_site);
                    if (!zEquals) {
                        this.this$0.bookmarkFavicons.load(item.url(), imageView2);
                    }
                    ((TextView) view.findViewById(R.id.site_title)).setText(item.title());
                    view.setContentDescription(item.title());
                    return view;
                }
            });
            gridView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.otonoj1301.ytcar.ui.PlayerScreen$$ExternalSyntheticLambda34
                @Override // android.widget.AdapterView.OnItemClickListener
                public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                    this.f$0.lambda$showBookmarks$0(listBookmarkEntries, adapterView, view, i, j);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showBookmarks$0(List list, AdapterView adapterView, View view, int i, long j) {
        BookmarkStore.Bookmark bookmark = (BookmarkStore.Bookmark) list.get(i);
        showBookmarks(false);
        selectSite(bookmark.url());
    }

    private List<BookmarkStore.Bookmark> bookmarkEntries() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new BookmarkStore.Bookmark(this.host.context().getString(R.string.youtube), NavigationRules.YOUTUBE));
        for (BookmarkStore.Bookmark bookmark : this.bookmarks.read()) {
            if (!NavigationRules.YOUTUBE.equals(bookmark.url())) {
                arrayList.add(bookmark);
            }
        }
        return arrayList;
    }

    void openAdjacentBookmark(boolean z) {
        int i;
        List<BookmarkStore.Bookmark> listBookmarkEntries = bookmarkEntries();
        if (listBookmarkEntries.isEmpty()) {
            return;
        }
        if (this.firstQrImagePanel.getVisibility() == 0) {
            if (z) {
                returnFromFirstQrImage();
                return;
            }
            return;
        }
        String url = this.tab.currentPageUrl == null ? this.web.getUrl() : this.tab.currentPageUrl;
        if (this.tab.siteUrl == null) {
            i = -1;
            break;
        }
        i = 0;
        while (true) {
            if (i >= listBookmarkEntries.size()) {
                i = -1;
                break;
            } else if (listBookmarkEntries.get(i).url().equals(this.tab.siteUrl)) {
                break;
            } else {
                i++;
            }
        }
        if (i < 0 && url != null) {
            for (int i2 = 0; i2 < listBookmarkEntries.size(); i2++) {
                if (listBookmarkEntries.get(i2).url().equals(url)) {
                    i = i2;
                    break;
                }
            }
        }
        if (i < 0 && url != null) {
            for (int i3 = 0; i3 < listBookmarkEntries.size(); i3++) {
                if (sameSite(listBookmarkEntries.get(i3).url(), url)) {
                    i = i3;
                    break;
                }
            }
        }
        if (i < 0) {
            return;
        }
        int i4 = i + (z ? 1 : -1);
        if (i4 < 0) {
            if (z) {
                return;
            }
            showFirstQrImage();
        } else {
            if (i4 >= listBookmarkEntries.size()) {
                return;
            }
            selectSite(listBookmarkEntries.get(i4).url());
        }
    }

    private boolean showFirstQrImage() {
        String strFirstQrImage = PlaybackPreferences.firstQrImage(this.host.context());
        if (strFirstQrImage == null) {
            return false;
        }
        try {
            this.firstQrImage.setImageURI(Uri.parse(strFirstQrImage));
            if (this.firstQrImage.getDrawable() == null) {
                return false;
            }
            BrowserTab browserTab = this.tab;
            this.firstQrReturnTab = browserTab;
            this.firstQrReturnPageToken = browserTab.pageToken;
            boolean z = this.compact;
            this.firstQrReturnFullView = z;
            if (z || this.enteringFullView || this.customView != null) {
                exitFullscreen();
            }
            showBookmarks(false);
            closePageInput();
            this.firstQrImagePanel.setVisibility(0);
            this.firstQrImagePanel.bringToFront();
            return true;
        } catch (RuntimeException unused) {
            return false;
        }
    }

    private void hideFirstQrImage() {
        this.firstQrImagePanel.setVisibility(8);
        this.firstQrImage.setImageDrawable(null);
        this.firstQrReturnTab = null;
        this.firstQrReturnPageToken = null;
        this.firstQrReturnFullView = false;
    }

    private void returnFromFirstQrImage() {
        BrowserTab browserTab = this.firstQrReturnTab;
        String str = this.firstQrReturnPageToken;
        boolean z = this.firstQrReturnFullView;
        hideFirstQrImage();
        if (z && !this.destroyed && this.tab == browserTab && str != null && str.equals(browserTab.pageToken) && this.customView == null) {
            this.userFullView = true;
            this.tab.restoreFullView = true;
            compact(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideCustomView() {
        View view = this.customView;
        if (view != null) {
            this.fullscreen.removeView(view);
            this.customView = null;
            this.fullscreen.setVisibility(8);
            this.web.setVisibility(0);
            WebChromeClient.CustomViewCallback customViewCallback = this.customCallback;
            this.customCallback = null;
            if (customViewCallback != null) {
                customViewCallback.onCustomViewHidden();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void exitFullscreen() {
        this.gestureNavigationFullView = false;
        this.userFullView = false;
        this.tab.restoreFullView = false;
        hideCustomView();
        compact(false);
    }

    private void suspendFullscreenForTabSwitch() {
        this.gestureNavigationFullView = false;
        this.userFullView = false;
        hideCustomView();
        compact(false);
    }

    public void leaveFullView() {
        if (this.compact || this.enteringFullView || this.customView != null) {
            exitFullscreen();
        }
    }

    public boolean isFullView() {
        return this.compact;
    }

    public boolean handleMediaKey(KeyEvent keyEvent) {
        if (this.destroyed || !this.active || this.service == null || keyEvent == null) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 20 || keyCode == 19 || keyCode == 62) {
            if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0 || keyEvent.isCanceled()) {
                return true;
            }
            if (keyCode == 20) {
                command("next", 0L);
                return true;
            }
            if (keyCode == 19) {
                command("previous", 0L);
                return true;
            }
            boolean zPlaying = this.tab.snapshot.playing();
            PlaybackService playbackService = this.service;
            if (zPlaying) {
                playbackService.pause();
                return true;
            }
            playbackService.play();
            return true;
        }
        return this.service.handleMediaKey(keyEvent);
    }

    public boolean back() {
        if (this.firstQrImagePanel.getVisibility() == 0) {
            returnFromFirstQrImage();
            return true;
        }
        if (this.root.findViewById(R.id.bookmark_panel).getVisibility() == 0) {
            showBookmarks(false);
            return true;
        }
        if (this.compact || this.enteringFullView || this.customView != null) {
            exitFullscreen();
            return true;
        }
        if (this.root.findViewById(R.id.web_input_row).getVisibility() == 0) {
            closePageInput();
            return true;
        }
        if (!this.web.canGoBack()) {
            return false;
        }
        this.web.goBack();
        return true;
    }

    public void resume() {
        PlaybackService playbackService;
        if (this.destroyed) {
            return;
        }
        refreshBookmarks();
        String strCheckSyncUrl = MediaButtonHelper.checkSyncUrl(this.host.context(), this.tab.currentPageUrl);
        if (strCheckSyncUrl != null) {
            openUrl(strCheckSyncUrl);
        }
        this.visible = true;
        this.active = true;
        this.web.keepPlayback(true);
        resumeWeb(this.tab);
        PlaybackWebView playbackWebView = this.web;
        playbackWebView.requestLayout();
        playbackWebView.invalidate();
        playbackWebView.postInvalidateOnAnimation();
        tabJavascript(this.tab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(false)");
        tabJavascript(this.tab, "window.YTCarPlayer && window.YTCarPlayer.setHostVisible(true)");
        if (this.host.isCar() && (playbackService = this.service) != null) {
            playbackService.attach(this);
        }
        updateSnapshot(this.tab.snapshot);
        PlaybackService playbackService2 = this.service;
        if (playbackService2 != null) {
            playbackService2.refreshSession(this, this.tab.snapshot, this.tab.canNext, this.tab.canPrevious);
        }
    }

    public void pause() {
        this.voice.cancel();
        this.main.removeCallbacks(this.hideStatusMessage);
        this.statusPanel.setVisibility(8);
        this.voiceAction.setVisibility(8);
        Toast toast = this.feedback;
        if (toast != null) {
            toast.cancel();
        }
        saveView();
        this.visible = false;
        if (this.customView != null) {
            hideCustomView();
        }
        tabJavascript(this.tab, "window.YTCarPlayer && window.YTCarPlayer.setHostVisible(false)");
        if (!this.tab.snapshot.available()) {
            this.web.keepPlayback(false);
            pauseWeb(this.tab);
        }
        this.host.window().clearFlags(128);
    }

    @Override // com.otonoj1301.ytcar.media.PlaybackService.Endpoint
    public void deactivate() {
        tabJavascript(this.tab, "window.YTCarPlayer && window.YTCarPlayer.setBackground(true)");
        this.web.keepPlayback(false);
        this.active = false;
        updateSnapshot(pausedSnapshot(this.tab.snapshot));
    }

    private static PlayerSnapshot pausedSnapshot(PlayerSnapshot playerSnapshot) {
        return new PlayerSnapshot(playerSnapshot.available(), false, playerSnapshot.ended(), playerSnapshot.position(), playerSnapshot.duration(), playerSnapshot.speed(), playerSnapshot.title(), playerSnapshot.seekable());
    }

    public void destroy() {
        if (this.destroyed) {
            return;
        }
        pause();
        sendCommand("pause", 0L);
        this.active = false;
        PlaybackService playbackService = this.service;
        if (playbackService != null) {
            playbackService.detach(this);
        }
        exitFullscreen();
        this.voice.destroy();
        this.playbackPreferences.unregisterOnSharedPreferenceChangeListener(this.playbackPreferenceListener);
        this.destroyed = true;
        if (this.bound) {
            this.host.context().unbindService(this.connection);
            this.bound = false;
        }
        for (BrowserTab browserTab : this.tabs.values()) {
            browserTab.web.evaluateJavascript("window.YTCarPlayer && window.YTCarPlayer.setBackground(true)", null);
            browserTab.web.releasePlayback();
            pauseWeb(browserTab);
            browserTab.web.stopLoading();
            browserTab.web.setWebChromeClient(null);
            browserTab.web.setWebViewClient(new WebViewClient());
            ((ViewGroup) browserTab.web.getParent()).removeView(browserTab.web);
            browserTab.web.destroy();
        }
        this.tabs.clear();
    }

    private void saveView() {
        if (this.switchingTabs || !this.active || this.tab.currentPageUrl == null || this.tab.restore.pending() || this.tab.advertisement || !this.tab.snapshot.available() || this.tab.resumePlaying != null) {
            return;
        }
        this.viewState.write(this.tab.currentPageUrl, this.tab.snapshot.position(), this.compact || this.enteringFullView, this.tab.snapshot.playing());
        this.tab.lastSaved = SystemClock.elapsedRealtime();
    }

    private final class BrowserClient extends WebViewClient {
        private final BrowserTab tab;

        @Override // android.webkit.WebViewClient
        public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
            WebResourceResponse webResourceResponseShouldInterceptAd = MediaButtonHelper.shouldInterceptAd(webResourceRequest);
            return webResourceResponseShouldInterceptAd != null ? webResourceResponseShouldInterceptAd : super.shouldInterceptRequest(webView, webResourceRequest);
        }

        BrowserClient(BrowserTab browserTab) {
            this.tab = browserTab;
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
            return !NavigationRules.isHttps(webResourceRequest.getUrl().toString());
        }

        @Override // android.webkit.WebViewClient
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            if (PlayerScreen.this.destroyed) {
                return;
            }
            webView.getSettings().setLoadWithOverviewMode(!NavigationRules.isFacebook(str));
            this.tab.pageToken = null;
            this.tab.acceptedUrl = null;
            this.tab.videoId = null;
            this.tab.currentPageUrl = str;
            this.tab.snapshot = PlayerSnapshot.idle();
            BrowserTab browserTab = this.tab;
            browserTab.canPrevious = false;
            browserTab.canNext = false;
            this.tab.loading = true;
            this.tab.failure = null;
            if (this.tab != PlayerScreen.this.tab) {
                return;
            }
            PlayerScreen.this.enteringFullView = false;
            PlayerScreen.this.fullViewRequest++;
            PlayerScreen.this.updateTabs();
            PlayerScreen.this.updateSnapshot(this.tab.snapshot);
            if (PlayerScreen.this.service != null) {
                PlayerScreen.this.service.resetForNavigation(PlayerScreen.this);
            }
            PlayerScreen.this.loading.setVisibility(PlayerScreen.this.compact ? 8 : 0);
            PlayerScreen.this.error.setVisibility(8);
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            if (!PlayerScreen.this.destroyed && NavigationRules.isHttps(str) && str.equals(webView.getUrl())) {
                this.tab.acceptedUrl = str;
                this.tab.pageToken = UUID.randomUUID().toString();
                this.tab.currentPageUrl = str;
                boolean z = this.tab == PlayerScreen.this.tab && PlayerScreen.this.active;
                int iCssViewportWidth = webView.getWidth() > 0 ? PlayerScreen.cssViewportWidth(webView.getWidth(), webView.getResources().getDisplayMetrics().density, PlayerScreen.this.host.isCar()) : 0;
                StringBuilder sb = new StringBuilder("window.__YTCarViewportWidth=");
                sb.append(iCssViewportWidth);
                sb.append(";\n");
                sb.append(PlayerScreen.this.facebookLayoutScript);
                sb.append("\nwindow.__YTCarQuality = ");
                sb.append(JSONObject.quote(PlaybackPreferences.videoQuality(PlayerScreen.this.host.context())));
                sb.append(";\nwindow.__YTCarPageId = ");
                sb.append(JSONObject.quote(this.tab.pageToken));
                sb.append(";\nwindow.__YTCarBackground = ");
                sb.append(!z);
                sb.append(";\n");
                sb.append(PlayerScreen.this.bridgeScript);
                sb.append("\nwindow.YTCarPlayer && window.YTCarPlayer.setBackground(");
                sb.append(!z);
                sb.append(");\nwindow.YTCarPlayer && window.YTCarPlayer.setHostVisible(");
                sb.append(z && PlayerScreen.this.visible);
                sb.append(");\nwindow.YTCarPlayer && window.YTCarPlayer.setFullView(");
                sb.append(z && PlayerScreen.this.compact);
                sb.append(");");
                webView.evaluateJavascript(sb.toString(), null);
                CookieManager.getInstance().flush();
                PlayerScreen.this.backupManager.dataChanged();
                this.tab.loading = false;
                if (this.tab == PlayerScreen.this.tab) {
                    PlayerScreen.this.updateTabs();
                    PlayerScreen.this.loading.setVisibility(8);
                }
            }
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
            if (PlayerScreen.this.destroyed || !webResourceRequest.isForMainFrame()) {
                return;
            }
            this.tab.pageToken = null;
            this.tab.acceptedUrl = null;
            this.tab.loading = false;
            this.tab.snapshot = PlayerSnapshot.idle();
            this.tab.failure = "Không tải được trang. Kiểm tra kết nối và chạm tải lại.\n\n" + ((Object) webResourceError.getDescription());
            if (this.tab != PlayerScreen.this.tab) {
                return;
            }
            PlayerScreen.this.loading.setVisibility(8);
            PlayerScreen.this.error.setText(this.tab.failure);
            PlayerScreen.this.error.setVisibility(0);
            PlayerScreen.this.updateSnapshot(this.tab.snapshot);
            if (PlayerScreen.this.service != null) {
                PlayerScreen.this.service.resetForNavigation(PlayerScreen.this);
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean onRenderProcessGone(WebView webView, RenderProcessGoneDetail renderProcessGoneDetail) {
            PlayerScreen.this.showStatus("WebView đã dừng. Mở lại YTCar để tiếp tục.");
            if (PlayerScreen.this.service == null) {
                return false;
            }
            PlayerScreen.this.service.detach(PlayerScreen.this);
            return false;
        }
    }

    private final class ChromeClient extends WebChromeClient {
        private final BrowserTab tab;

        ChromeClient(BrowserTab browserTab) {
            this.tab = browserTab;
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i) {
            if (PlayerScreen.this.destroyed) {
                return;
            }
            this.tab.progress = i;
            if (this.tab == PlayerScreen.this.tab) {
                PlayerScreen.this.loading.setProgress(i);
            }
        }

        @Override // android.webkit.WebChromeClient
        public void onShowCustomView(View view, WebChromeClient.CustomViewCallback customViewCallback) {
            if (this.tab != PlayerScreen.this.tab || !PlayerScreen.this.active || PlayerScreen.this.customView != null) {
                customViewCallback.onCustomViewHidden();
                return;
            }
            PlayerScreen.this.customView = view;
            PlayerScreen.this.customCallback = customViewCallback;
            PlayerScreen.this.fullscreen.addView(view, new FrameLayout.LayoutParams(-1, -1));
            PlayerScreen.this.fullscreen.setVisibility(0);
            PlayerScreen.this.fullscreen.bringToFront();
            PlayerScreen.this.web.setVisibility(8);
            PlayerScreen.this.compact(true);
        }

        @Override // android.webkit.WebChromeClient
        public void onHideCustomView() {
            if (this.tab != PlayerScreen.this.tab) {
                return;
            }
            boolean z = PlayerScreen.this.userFullView && (PlayerScreen.this.gestureNavigationFullView || NavigationRules.isYoutube(this.tab.currentPageUrl) || NavigationRules.isFacebookReel(this.tab.currentPageUrl));
            if (!z) {
                PlayerScreen.this.userFullView = false;
                this.tab.restoreFullView = false;
            }
            PlayerScreen.this.hideCustomView();
            PlayerScreen.this.compact(z);
        }

        @Override // android.webkit.WebChromeClient
        public void onPermissionRequest(PermissionRequest permissionRequest) {
            if (permissionRequest.getResources().length == 1 && "android.webkit.resource.PROTECTED_MEDIA_ID".equals(permissionRequest.getResources()[0]) && this.tab == PlayerScreen.this.tab && this.tab.acceptedUrl != null && NavigationRules.sameOrigin(permissionRequest.getOrigin().toString(), this.tab.acceptedUrl)) {
                permissionRequest.grant(new String[]{"android.webkit.resource.PROTECTED_MEDIA_ID"});
            } else {
                permissionRequest.deny();
            }
        }
    }
}
