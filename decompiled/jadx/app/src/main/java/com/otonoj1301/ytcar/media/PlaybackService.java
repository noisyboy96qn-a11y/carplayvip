package com.otonoj1301.ytcar.media;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.SystemClock;
import android.support.v4.media.MediaBrowserCompat;
import android.support.v4.media.MediaDescriptionCompat;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import android.view.KeyEvent;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.media.MediaBrowserServiceCompat;
import androidx.media.session.MediaButtonReceiver;
import androidx.media.utils.MediaConstants;
import com.google.zxing.pdf417.PDF417Common;
import com.otonoj1301.ytcar.OpenPlayerActivity;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.core.ArtworkSource;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.VoiceCommand;
import com.otonoj1301.ytcar.core.VoiceCommandParser;
import com.otonoj1301.ytcar.mod.MediaButtonHelper;
import com.otonoj1301.ytcar.ui.GesturePreferences;
import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackService extends MediaBrowserServiceCompat {
    private static final String CHANNEL = "playback";
    public static final String CONNECT = "com.ltdat.ytcar.CONNECT_PLAYER";
    private static final int NOTIFICATION_ID = 10;
    private static final String PROMOTE = "com.ltdat.ytcar.PROMOTE";
    private ArtworkLoader.Image artworkImage;
    private ArtworkLoader artworkLoader;
    private long artworkRetryAfter;
    private String artworkSource;
    private boolean canNext;
    private boolean canPrevious;
    private Endpoint endpoint;
    private boolean explicitlyStopped;
    private boolean foreground;
    private ArtworkLoader.Image metadataArtwork;
    private String metadataTitle;
    private MediaSessionCompat session;
    private final PlayerBinder binder = new PlayerBinder();
    private PlayerSnapshot snapshot = PlayerSnapshot.idle();
    private long metadataDuration = -1;

    public interface Endpoint {
        void command(String str, long j);

        void deactivate();

        void openUrl(String str);
    }

    public void dispatchCustomMediaAction(String str) {
        Endpoint endpoint;
        if (str == null || "none".equals(str)) {
            return;
        }
        if (GesturePreferences.PLAY_PAUSE.equals(str)) {
            if (this.snapshot.playing()) {
                pause();
                return;
            } else {
                play();
                return;
            }
        }
        if ("play".equals(str)) {
            play();
            return;
        }
        if ("pause".equals(str)) {
            pause();
            return;
        }
        if ("stop".equals(str)) {
            stop();
            return;
        }
        if ("next".equals(str)) {
            skip("next");
            return;
        }
        if ("previous".equals(str)) {
            skip("previous");
            return;
        }
        if ("rewind".equals(str)) {
            seekRelative(-10000L);
            return;
        }
        if ("fast_forward".equals(str)) {
            seekRelative(10000L);
        } else {
            if (!GesturePreferences.VOICE_SEARCH.equals(str) || (endpoint = this.endpoint) == null) {
                return;
            }
            endpoint.command(GesturePreferences.VOICE_SEARCH, 0L);
        }
    }

    public final class PlayerBinder extends Binder {
        public PlayerBinder() {
        }

        public PlaybackService service() {
            return PlaybackService.this;
        }
    }

    @Override // androidx.media.MediaBrowserServiceCompat, android.app.Service
    public void onCreate() {
        super.onCreate();
        this.artworkLoader = new ArtworkLoader(this);
        ((NotificationManager) getSystemService(NotificationManager.class)).createNotificationChannel(new NotificationChannel(CHANNEL, getString(R.string.media_channel), 2));
        MediaSessionCompat mediaSessionCompat = new MediaSessionCompat(this, "YTCar");
        this.session = mediaSessionCompat;
        mediaSessionCompat.setFlags(3);
        this.session.setSessionActivity(PendingIntent.getActivity(this, 100, new Intent(this, (Class<?>) OpenPlayerActivity.class), 201326592));
        this.session.setCallback(new MediaSessionCompat.Callback() { // from class: com.otonoj1301.ytcar.media.PlaybackService.1
            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public boolean onMediaButtonEvent(Intent intent) {
                return PlaybackService.this.handleMediaButtonIntent(intent) || super.onMediaButtonEvent(intent);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlay() {
                PlaybackService.this.play();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPause() {
                PlaybackService.this.pause();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onStop() {
                PlaybackService.this.stop();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSeekTo(long j) {
                PlaybackService.this.seek(j);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onFastForward() {
                PlaybackService.this.seekRelative(10000L);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onRewind() {
                PlaybackService.this.seekRelative(-10000L);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSkipToNext() {
                PlaybackService.this.skip("next");
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSkipToPrevious() {
                PlaybackService.this.skip("previous");
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlayFromMediaId(String str, Bundle bundle) {
                if ("youtube".equals(str)) {
                    PlaybackService.this.open(NavigationRules.YOUTUBE);
                }
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlayFromSearch(String str, Bundle bundle) {
                String strYoutubeSearch;
                VoiceCommand voiceCommand = VoiceCommandParser.parse(str);
                PlaybackService playbackService = PlaybackService.this;
                if (voiceCommand.type() == VoiceCommand.Type.OPEN_YOUTUBE) {
                    strYoutubeSearch = NavigationRules.YOUTUBE;
                } else {
                    if (voiceCommand.type() == VoiceCommand.Type.SEARCH_YOUTUBE) {
                        str = voiceCommand.text();
                    }
                    strYoutubeSearch = NavigationRules.youtubeSearch(str);
                }
                playbackService.open(strYoutubeSearch);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlayFromUri(Uri uri, Bundle bundle) {
                if (NavigationRules.isHttps(uri.toString())) {
                    PlaybackService.this.open(uri.toString());
                }
            }
        });
        setSessionToken(this.session.getSessionToken());
        activateSession();
        publishState(null);
    }

    @Override // androidx.media.MediaBrowserServiceCompat, android.app.Service
    public IBinder onBind(Intent intent) {
        return CONNECT.equals(intent.getAction()) ? this.binder : super.onBind(intent);
    }

    public void attach(Endpoint endpoint) {
        Endpoint endpoint2 = this.endpoint;
        if (endpoint2 == endpoint) {
            return;
        }
        this.endpoint = endpoint;
        if (endpoint2 != null) {
            endpoint2.deactivate();
        }
        reset();
        String string = getSharedPreferences("player", 0).getString("pending_url", null);
        if (string != null) {
            getSharedPreferences("player", 0).edit().remove("pending_url").apply();
            if (NavigationRules.isHttps(string)) {
                this.endpoint.openUrl(string);
            }
        }
    }

    public void detach(Endpoint endpoint) {
        if (this.endpoint != endpoint) {
            return;
        }
        this.endpoint = null;
        reset();
    }

    public void resetForNavigation(Endpoint endpoint) {
        if (this.endpoint == endpoint) {
            reset();
        }
    }

    public void refreshSession(Endpoint endpoint, PlayerSnapshot playerSnapshot, boolean z, boolean z2) {
        if (this.endpoint != endpoint) {
            return;
        }
        reportNavigation(endpoint, z, z2);
        report(endpoint, playerSnapshot);
    }

    private void reset() {
        this.artworkLoader.cancel();
        this.artworkSource = null;
        this.artworkImage = null;
        this.artworkRetryAfter = 0L;
        this.snapshot = PlayerSnapshot.idle();
        this.canPrevious = false;
        this.canNext = false;
        this.explicitlyStopped = false;
        leaveForeground();
        ((NotificationManager) getSystemService(NotificationManager.class)).cancel(10);
        publishState(null);
    }

    public void report(Endpoint endpoint, PlayerSnapshot playerSnapshot) {
        if (this.endpoint != endpoint) {
            return;
        }
        PlayerSnapshot playerSnapshot2 = this.snapshot;
        this.snapshot = playerSnapshot;
        if (playerSnapshot.playing()) {
            this.explicitlyStopped = false;
            if (!ensureForeground()) {
                endpoint.command("pause", 0L);
                this.snapshot = new PlayerSnapshot(playerSnapshot.available(), false, false, playerSnapshot.position(), playerSnapshot.duration(), playerSnapshot.speed(), playerSnapshot.title(), playerSnapshot.seekable());
                leaveForeground();
                publishState("Không thể phát âm thanh lúc này. Hãy thử lại.");
                return;
            }
        } else {
            leaveForeground();
            if (playerSnapshot.ended() || !playerSnapshot.available() || this.explicitlyStopped) {
                ((NotificationManager) getSystemService(NotificationManager.class)).cancel(10);
            } else if (playerSnapshot2.playing()) {
                ((NotificationManager) getSystemService(NotificationManager.class)).notify(10, notification());
            }
        }
        publishState(null);
        if (this.foreground) {
            ((NotificationManager) getSystemService(NotificationManager.class)).notify(10, notification());
        }
    }

    public void play() {
        activateSession();
        this.explicitlyStopped = false;
        if (this.endpoint == null) {
            needsUi(NavigationRules.YOUTUBE);
        } else if (this.snapshot.available()) {
            this.endpoint.command("play", 0L);
        } else {
            open(NavigationRules.YOUTUBE);
        }
    }

    public void reportArtwork(final Endpoint endpoint, String str, String str2) {
        if (this.endpoint != endpoint) {
            return;
        }
        final String strResolve = ArtworkSource.resolve(str, str2);
        if (!Objects.equals(strResolve, this.artworkSource) || (strResolve != null && this.artworkImage == null && SystemClock.elapsedRealtime() >= this.artworkRetryAfter)) {
            this.artworkSource = strResolve;
            this.artworkImage = null;
            this.artworkLoader.cancel();
            publishMetadata();
            if (strResolve == null) {
                return;
            }
            this.artworkRetryAfter = Long.MAX_VALUE;
            this.artworkLoader.load(strResolve, new Consumer() { // from class: com.otonoj1301.ytcar.media.PlaybackService$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$reportArtwork$0(endpoint, strResolve, (ArtworkLoader.Image) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$reportArtwork$0(Endpoint endpoint, String str, ArtworkLoader.Image image) {
        if (this.endpoint == endpoint && str.equals(this.artworkSource)) {
            this.artworkImage = image;
            this.artworkRetryAfter = image == null ? SystemClock.elapsedRealtime() + 15000 : Long.MAX_VALUE;
            publishMetadata();
            if (this.foreground) {
                ((NotificationManager) getSystemService(NotificationManager.class)).notify(10, notification());
            }
        }
    }

    public void pause() {
        Endpoint endpoint = this.endpoint;
        if (endpoint != null) {
            endpoint.command("pause", 0L);
        }
    }

    public void stop() {
        Endpoint endpoint = this.endpoint;
        if (endpoint != null) {
            endpoint.command("stop", 0L);
        }
        reset();
        this.explicitlyStopped = true;
        stopSelf();
    }

    public void seek(long j) {
        if (this.endpoint == null || !this.snapshot.seekable()) {
            return;
        }
        this.endpoint.command("seek", Math.max(0L, Math.min(j, this.snapshot.duration())));
    }

    public void seekRelative(long j) {
        seek(this.snapshot.position() + j);
    }

    public void reportNavigation(Endpoint endpoint, boolean z, boolean z2) {
        if (this.endpoint == endpoint) {
            this.canNext = z;
            this.canPrevious = z2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void skip(String str) {
        activateSession();
        if (this.endpoint == null || !this.snapshot.available()) {
            return;
        }
        this.endpoint.command(str, 0L);
    }

    private void activateSession() {
        if (this.session.isActive()) {
            return;
        }
        this.session.setActive(true);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:36:0x0067  */
    /* JADX WARN: Code duplicated, block: B:38:0x006f  */
    /* JADX WARN: Code duplicated, block: B:39:0x0073  */
    public boolean handleMediaKey(KeyEvent keyEvent) {
        if (keyEvent == null || this.endpoint == null) {
            return false;
        }
        if (MediaButtonHelper.handleMediaKey(this, keyEvent)) {
            return true;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode != 79 && keyCode != 126 && keyCode != 127) {
            switch (keyCode) {
                case 85:
                case 86:
                case 87:
                case 88:
                case 89:
                case PDF417Common.MAX_ROWS_IN_BARCODE /* 90 */:
                    break;
                default:
                    return false;
            }
        }
        if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0 && !keyEvent.isCanceled()) {
            if (keyCode == 79) {
                if (!this.snapshot.playing()) {
                    pause();
                } else {
                    play();
                }
            } else if (keyCode == 126) {
                play();
            } else if (keyCode != 127) {
                switch (keyCode) {
                    case 85:
                        if (!this.snapshot.playing()) {
                            play();
                        } else {
                            pause();
                        }
                        break;
                    case 86:
                        stop();
                        break;
                    case 87:
                        skip("next");
                        break;
                    case 88:
                        skip("previous");
                        break;
                    case 89:
                        seekRelative(-10000L);
                        break;
                    case PDF417Common.MAX_ROWS_IN_BARCODE /* 90 */:
                        seekRelative(10000L);
                        break;
                }
            } else {
                pause();
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleMediaButtonIntent(Intent intent) {
        if (intent == null || !"android.intent.action.MEDIA_BUTTON".equals(intent.getAction())) {
            return false;
        }
        return handleMediaKey((KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT"));
    }

    public void open(String str) {
        if (NavigationRules.isHttps(str)) {
            Endpoint endpoint = this.endpoint;
            if (endpoint != null) {
                endpoint.openUrl(str);
            } else {
                needsUi(str);
            }
        }
    }

    private void needsUi(String str) {
        getSharedPreferences("player", 0).edit().putString("pending_url", str).apply();
        publishState(getString(R.string.phone_required));
        ((NotificationManager) getSystemService(NotificationManager.class)).notify(10, new NotificationCompat.Builder(this, CHANNEL).setSmallIcon(R.drawable.ic_play).setContentTitle("YTCar").setContentText(getString(R.string.phone_required)).setContentIntent(openApp()).setAutoCancel(true).build());
    }

    /* JADX WARN: Code duplicated, block: B:33:0x006a  */
    /* JADX WARN: Code duplicated, block: B:34:0x0071  */
    /* JADX WARN: Code duplicated, block: B:37:0x007d  */
    private void publishState(String str) {
        int i;
        int i2;
        float fSpeed;
        PlaybackStateCompat.Builder state;
        long j = this.snapshot.seekable() ? 12111L : 11783L;
        if (this.snapshot.available() && this.canNext) {
            j |= 32;
        }
        if (this.snapshot.available() && this.canPrevious) {
            j |= 16;
        }
        if (str == null) {
            if (!this.snapshot.ended() && !this.explicitlyStopped) {
                if (!this.snapshot.playing()) {
                    if (this.snapshot.available()) {
                        i2 = 2;
                    }
                    PlaybackStateCompat.Builder actions = new PlaybackStateCompat.Builder().setActions(j);
                    long jPosition = this.snapshot.position();
                    if (this.snapshot.playing()) {
                        fSpeed = this.snapshot.speed();
                    } else {
                        fSpeed = 0.0f;
                    }
                    state = actions.setState(i, jPosition, fSpeed, SystemClock.elapsedRealtime());
                    if (str != null) {
                        state.setErrorMessage(str);
                    }
                    this.session.setPlaybackState(state.build());
                    publishMetadata();
                    activateSession();
                }
                i2 = 3;
            }
            i = 1;
            PlaybackStateCompat.Builder actions2 = new PlaybackStateCompat.Builder().setActions(j);
            long jPosition2 = this.snapshot.position();
            if (this.snapshot.playing()) {
                fSpeed = this.snapshot.speed();
            } else {
                fSpeed = 0.0f;
            }
            state = actions2.setState(i, jPosition2, fSpeed, SystemClock.elapsedRealtime());
            if (str != null) {
                state.setErrorMessage(str);
            }
            this.session.setPlaybackState(state.build());
            publishMetadata();
            activateSession();
        }
        i2 = 7;
        i = i2;
        PlaybackStateCompat.Builder actions3 = new PlaybackStateCompat.Builder().setActions(j);
        long jPosition3 = this.snapshot.position();
        if (this.snapshot.playing()) {
            fSpeed = this.snapshot.speed();
        } else {
            fSpeed = 0.0f;
        }
        state = actions3.setState(i, jPosition3, fSpeed, SystemClock.elapsedRealtime());
        if (str != null) {
            state.setErrorMessage(str);
        }
        this.session.setPlaybackState(state.build());
        publishMetadata();
        activateSession();
    }

    private void publishMetadata() {
        if (Objects.equals(this.metadataTitle, this.snapshot.title()) && this.metadataDuration == this.snapshot.duration() && this.metadataArtwork == this.artworkImage) {
            return;
        }
        this.metadataTitle = this.snapshot.title();
        this.metadataDuration = this.snapshot.duration();
        this.metadataArtwork = this.artworkImage;
        MediaMetadataCompat.Builder builderPutLong = new MediaMetadataCompat.Builder().putString(MediaMetadataCompat.METADATA_KEY_MEDIA_ID, "youtube").putString(MediaMetadataCompat.METADATA_KEY_TITLE, this.snapshot.title()).putString(MediaMetadataCompat.METADATA_KEY_ARTIST, "YouTube Car").putLong(MediaMetadataCompat.METADATA_KEY_DURATION, this.snapshot.duration());
        ArtworkLoader.Image image = this.artworkImage;
        if (image != null) {
            String string = image.uri().toString();
            builderPutLong.putString(MediaMetadataCompat.METADATA_KEY_DISPLAY_ICON_URI, string).putString(MediaMetadataCompat.METADATA_KEY_ART_URI, string).putString(MediaMetadataCompat.METADATA_KEY_ALBUM_ART_URI, string).putBitmap(MediaMetadataCompat.METADATA_KEY_ART, this.artworkImage.icon()).putBitmap(MediaMetadataCompat.METADATA_KEY_ALBUM_ART, this.artworkImage.icon());
        }
        this.session.setMetadata(builderPutLong.build());
    }

    private boolean ensureForeground() {
        if (this.foreground) {
            return true;
        }
        try {
            ContextCompat.startForegroundService(this, new Intent(this, (Class<?>) PlaybackService.class).setAction(PROMOTE));
            startForeground(10, notification());
            this.foreground = true;
            return true;
        } catch (RuntimeException unused) {
            return false;
        }
    }

    private void leaveForeground() {
        if (this.foreground) {
            this.foreground = false;
            stopForeground(1);
            stopSelf();
        }
    }

    private PendingIntent openApp() {
        return PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) OpenPlayerActivity.class), 201326592);
    }

    private PendingIntent action(String str, int i) {
        return PendingIntent.getService(this, i, new Intent(this, (Class<?>) PlaybackService.class).setAction(str), 201326592);
    }

    private Notification notification() {
        Bitmap bitmapIcon;
        NotificationCompat.Builder smallIcon = new NotificationCompat.Builder(this, CHANNEL).setSmallIcon(R.drawable.ic_play);
        ArtworkLoader.Image image = this.artworkImage;
        if (image == null) {
            bitmapIcon = null;
        } else {
            bitmapIcon = image.icon();
        }
        return smallIcon.setLargeIcon(bitmapIcon).setContentTitle(this.snapshot.title()).setContentText("YTCar · YouTube / Web").setContentIntent(openApp()).setOnlyAlertOnce(true).setOngoing(this.snapshot.playing()).addAction(R.drawable.ic_rewind, getString(R.string.rewind), action("rewind", 1)).addAction(this.snapshot.playing() ? R.drawable.ic_pause : R.drawable.ic_play, getString(this.snapshot.playing() ? R.string.pause : R.string.play), action(this.snapshot.playing() ? "pause" : "play", 2)).addAction(R.drawable.ic_fast_forward, getString(R.string.fast_forward), action("forward", 3)).setStyle(new androidx.media.app.NotificationCompat.MediaStyle().setMediaSession(this.session.getSessionToken()).setShowActionsInCompactView(0, 1, 2)).build();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent == null) {
            return 2;
        }
        String action = intent.getAction();
        boolean zEquals = "android.intent.action.MEDIA_BUTTON".equals(action);
        if (zEquals && !this.foreground) {
            startForeground(10, notification());
            this.foreground = true;
        }
        if (PROMOTE.equals(action)) {
            startForeground(10, notification());
            this.foreground = true;
            if (!this.snapshot.playing()) {
                leaveForeground();
            }
        } else if ("play".equals(action)) {
            play();
        } else if ("pause".equals(action)) {
            pause();
        } else if ("rewind".equals(action)) {
            seekRelative(-10000L);
        } else if ("forward".equals(action)) {
            seekRelative(10000L);
        } else if (!handleMediaButtonIntent(intent)) {
            MediaButtonReceiver.handleIntent(this.session, intent);
        }
        if (!zEquals || this.snapshot.playing()) {
            return 2;
        }
        leaveForeground();
        return 2;
    }

    @Override // androidx.media.MediaBrowserServiceCompat
    public MediaBrowserServiceCompat.BrowserRoot onGetRoot(String str, int i, Bundle bundle) {
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean(MediaConstants.BROWSER_SERVICE_EXTRAS_KEY_SEARCH_SUPPORTED, true);
        return new MediaBrowserServiceCompat.BrowserRoot("ytcar", bundle2);
    }

    @Override // androidx.media.MediaBrowserServiceCompat
    public void onLoadChildren(String str, MediaBrowserServiceCompat.Result<List<MediaBrowserCompat.MediaItem>> result) {
        if (!"ytcar".equals(str)) {
            result.sendResult(Collections.EMPTY_LIST);
            return;
        }
        result.sendResult(Collections.singletonList(new MediaBrowserCompat.MediaItem(new MediaDescriptionCompat.Builder().setMediaId("youtube").setTitle("YouTube").setSubtitle("Mở YouTube trong YTCar").setIconUri(Uri.parse("android.resource://" + getPackageName() + "/" + R.drawable.youtube_car_logo)).build(), 2)));
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.artworkLoader.close();
        Endpoint endpoint = this.endpoint;
        this.endpoint = null;
        if (endpoint != null) {
            endpoint.deactivate();
        }
        this.session.release();
        super.onDestroy();
    }
}
