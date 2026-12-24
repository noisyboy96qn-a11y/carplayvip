package com.otonoj1301.ytcar.mod;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.drawable.ColorDrawable;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.support.car.Car;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.webkit.internal.AssetHelper;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.zxing.pdf417.PDF417Common;
import com.otonoj1301.ytcar.MediaButtonSettingsActivity;
import com.otonoj1301.ytcar.media.PlaybackService;
import com.otonoj1301.ytcar.ui.GesturePreferences;
import java.io.ByteArrayInputStream;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import kotlinx.coroutines.DebugKt;
import kotlinx.coroutines.scheduling.WorkQueueKt;

/* JADX INFO: loaded from: classes.dex */
public final class MediaButtonHelper {
    public static final String ACTION_NONE = "none";
    private static final long DOUBLE_PRESS_TIMEOUT_MS = 320;
    private static final long LONG_PRESS_TIMEOUT_MS = 550;
    private static final String PREFS = "media_button_settings";
    public static final String PRESS_DOUBLE = "double";
    public static final String PRESS_LONG = "long";
    public static final String PRESS_SINGLE = "single";
    public static final ActionDef[] ACTIONS = {new ActionDef(GesturePreferences.PLAY_PAUSE, "Phát / Tạm dừng"), new ActionDef("play", "Phát"), new ActionDef("pause", "Tạm dừng"), new ActionDef("stop", "Dừng hẳn"), new ActionDef("next", "Video tiếp theo"), new ActionDef("previous", "Video trước"), new ActionDef("rewind", "Tua lùi 10 giây"), new ActionDef("fast_forward", "Tua tới 10 giây"), new ActionDef(GesturePreferences.VOICE_SEARCH, "Tìm bằng giọng nói"), new ActionDef("none", "Không làm gì")};
    public static final ButtonDef[] BUTTONS = {new ButtonDef("next", "Next (bài tiếp)", "next", "none", "none"), new ButtonDef("previous", "Previous (bài trước)", "previous", "none", GesturePreferences.VOICE_SEARCH), new ButtonDef(GesturePreferences.PLAY_PAUSE, "Play / Pause", GesturePreferences.PLAY_PAUSE, "none", "none"), new ButtonDef("play", "Play", "play", "none", "none"), new ButtonDef("pause", "Pause", "pause", "none", "none"), new ButtonDef("stop", "Stop", "stop", "none", "none"), new ButtonDef("rewind", "Rewind (tua lùi)", "rewind", "none", "none"), new ButtonDef("fast_forward", "Fast forward (tua tới)", "fast_forward", "none", "none"), new ButtonDef("headsethook", "Nút tai nghe", GesturePreferences.PLAY_PAUSE, "none", "none"), new ButtonDef("search", "Phím tìm kiếm", GesturePreferences.VOICE_SEARCH, "none", "none")};
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());
    private static String activeButtonKey = null;
    private static String pendingButtonKey = null;
    private static String pendingSingleAction = null;
    private static int clickCount = 0;
    private static boolean longPressHandled = false;
    private static Runnable singleClickRunnable = null;
    private static Runnable longPressRunnable = null;
    private static final String[] CAR_MIC_KEYS = {DebugKt.DEBUG_PROPERTY_VALUE_AUTO, "car", "phone"};
    private static final String[] CAR_MIC_LABELS = {"Tự động (ưu tiên micro xe)", "Micro xe", "Micro điện thoại / tai nghe"};
    private static boolean carMicScoActive = false;
    private static WeakReference<SyncCallback> carSyncRef = null;
    private static WeakReference<SyncCallback> phoneSyncRef = null;
    private static String lastPhoneVid = "";
    private static String lastCarVid = "";
    private static long phoneRegisterTime = 0;
    private static WeakReference<View> voiceHaloRef = null;
    private static WeakReference<View> voiceActionRef = null;

    public interface SyncCallback {
        void onSyncUrl(String str);
    }

    public static final class ActionDef {
        public final String id;
        public final String label;

        public ActionDef(String str, String str2) {
            this.id = str;
            this.label = str2;
        }
    }

    public static final class ButtonDef {
        public final String defDouble;
        public final String defLong;
        public final String defSingle;
        public final String key;
        public final String title;

        public ButtonDef(String str, String str2, String str3, String str4, String str5) {
            this.key = str;
            this.title = str2;
            this.defSingle = str3;
            this.defDouble = str4;
            this.defLong = str5;
        }

        public String defaultFor(String str) {
            if (MediaButtonHelper.PRESS_DOUBLE.equals(str)) {
                return this.defDouble;
            }
            return MediaButtonHelper.PRESS_LONG.equals(str) ? this.defLong : this.defSingle;
        }
    }

    private MediaButtonHelper() {
    }

    public static void bindSettingsEntry(final Activity activity) {
        int identifier;
        if (activity == null || (identifier = activity.getResources().getIdentifier("media_button_settings_open", "id", activity.getPackageName())) == 0) {
            return;
        }
        View viewFindViewById = activity.findViewById(identifier);
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    activity.startActivity(new Intent(activity, (Class<?>) MediaButtonSettingsActivity.class));
                }
            });
        }
        activity.getResources();
        bindCarMicSetting(activity);
    }

    /* JADX INFO: renamed from: com.otonoj1301.ytcar.mod.MediaButtonHelper$2, reason: invalid class name */
    class AnonymousClass2 implements View.OnClickListener {
        final /* synthetic */ Activity val$activity;

        AnonymousClass2(Activity activity) {
            this.val$activity = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int identifier = this.val$activity.getResources().getIdentifier("author_donate_qr", "drawable", this.val$activity.getPackageName());
            if (identifier == 0) {
                return;
            }
            final Dialog dialog = new Dialog(this.val$activity, R.style.Theme.Black.NoTitleBar.Fullscreen);
            if (dialog.getWindow() != null) {
                dialog.getWindow().setBackgroundDrawable(new ColorDrawable(-587202560));
            }
            ImageView imageView = new ImageView(this.val$activity);
            imageView.setImageResource(identifier);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            int iRound = Math.round(this.val$activity.getResources().getDisplayMetrics().density * 24.0f);
            imageView.setPadding(iRound, iRound, iRound, iRound);
            imageView.setOnClickListener(new View.OnClickListener(this) { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.2.1
                final /* synthetic */ AnonymousClass2 this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    dialog.dismiss();
                }
            });
            dialog.setContentView(imageView);
            dialog.setCancelable(true);
            dialog.show();
        }
    }

    public static String getCarMicMode(Context context) {
        if (context == null) {
            return DebugKt.DEBUG_PROPERTY_VALUE_AUTO;
        }
        String string = context.getSharedPreferences(PREFS, 0).getString("car_mic_mode", DebugKt.DEBUG_PROPERTY_VALUE_AUTO);
        for (String str : CAR_MIC_KEYS) {
            if (str.equals(string)) {
                return string;
            }
        }
        return DebugKt.DEBUG_PROPERTY_VALUE_AUTO;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int carMicIndex(String str) {
        for (int i = 0; i < CAR_MIC_KEYS.length; i++) {
            if (CAR_MIC_KEYS[i].equals(str)) {
                return i;
            }
        }
        return 0;
    }

    private static void bindCarMicSetting(final Activity activity) {
        int identifier = activity.getResources().getIdentifier("car_mic_settings_open", "id", activity.getPackageName());
        int identifier2 = activity.getResources().getIdentifier("car_mic_settings_value", "id", activity.getPackageName());
        if (identifier == 0) {
            return;
        }
        View viewFindViewById = activity.findViewById(identifier);
        final TextView textView = identifier2 != 0 ? (TextView) activity.findViewById(identifier2) : null;
        if (textView != null) {
            textView.setText(CAR_MIC_LABELS[carMicIndex(getCarMicMode(activity))]);
        }
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    AlertDialog.Builder builder;
                    int iCarMicIndex = MediaButtonHelper.carMicIndex(MediaButtonHelper.getCarMicMode(activity));
                    int identifier3 = activity.getResources().getIdentifier("Theme.YTCar.DialogAlert", "style", activity.getPackageName());
                    if (identifier3 != 0) {
                        builder = new AlertDialog.Builder(activity, identifier3);
                    } else {
                        builder = new AlertDialog.Builder(activity, R.style.Theme.DeviceDefault.Dialog.Alert);
                    }
                    builder.setTitle("Micro khi trên xe");
                    String[] strArr = MediaButtonHelper.CAR_MIC_LABELS;
                    final Activity activity2 = activity;
                    final TextView textView2 = textView;
                    builder.setSingleChoiceItems(strArr, iCarMicIndex, new DialogInterface.OnClickListener(this) { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.3.1
                        final /* synthetic */ AnonymousClass3 this$0;

                        {
                            this.this$0 = this;
                        }

                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            if (i >= 0 && i < MediaButtonHelper.CAR_MIC_KEYS.length) {
                                activity2.getSharedPreferences(MediaButtonHelper.PREFS, 0).edit().putString("car_mic_mode", MediaButtonHelper.CAR_MIC_KEYS[i]).apply();
                                if (textView2 != null) {
                                    textView2.setText(MediaButtonHelper.CAR_MIC_LABELS[i]);
                                }
                            }
                            dialogInterface.dismiss();
                        }
                    });
                    builder.setNegativeButton("Huỷ", (DialogInterface.OnClickListener) null);
                    builder.show();
                }
            });
        }
    }

    public static void prepareCarMicForVoice(Context context, boolean z) {
        AudioDeviceInfo next;
        if (context == null || !z) {
            return;
        }
        try {
            AudioManager audioManager = (AudioManager) context.getSystemService(Car.AUDIO_SERVICE);
            if (audioManager == null) {
                return;
            }
            if ("phone".equals(getCarMicMode(context))) {
                releaseCarMicAfterVoice(context);
                return;
            }
            if (Build.VERSION.SDK_INT >= 31) {
                Iterator<AudioDeviceInfo> it = audioManager.getAvailableCommunicationDevices().iterator();
                while (true) {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    int type = next.getType();
                    if (type != 7 && type != 26) {
                    }
                    break;
                }
                if (next != null) {
                    audioManager.setCommunicationDevice(next);
                    carMicScoActive = true;
                }
                return;
            }
            if (audioManager.isBluetoothScoAvailableOffCall()) {
                audioManager.startBluetoothSco();
                audioManager.setBluetoothScoOn(true);
                carMicScoActive = true;
            }
        } catch (Throwable th) {
        }
    }

    public static void releaseCarMicAfterVoice(Context context) {
        if (context == null || !carMicScoActive) {
            return;
        }
        carMicScoActive = false;
        try {
            AudioManager audioManager = (AudioManager) context.getSystemService(Car.AUDIO_SERVICE);
            if (audioManager == null) {
                return;
            }
            if (Build.VERSION.SDK_INT >= 31) {
                audioManager.clearCommunicationDevice();
            } else {
                audioManager.setBluetoothScoOn(false);
                audioManager.stopBluetoothSco();
            }
        } catch (Throwable th) {
        }
    }

    public static String prefKey(String str, String str2) {
        return str + "_" + str2;
    }

    public static String getAction(Context context, ButtonDef buttonDef, String str) {
        String string = context.getSharedPreferences(PREFS, 0).getString(prefKey(buttonDef.key, str), buttonDef.defaultFor(str));
        return actionIndex(string) >= 0 ? string : buttonDef.defaultFor(str);
    }

    public static void setAction(Context context, ButtonDef buttonDef, String str, String str2) {
        if (actionIndex(str2) < 0) {
            str2 = buttonDef.defaultFor(str);
        }
        context.getSharedPreferences(PREFS, 0).edit().putString(prefKey(buttonDef.key, str), str2).apply();
    }

    public static void resetButton(Context context, ButtonDef buttonDef) {
        context.getSharedPreferences(PREFS, 0).edit().remove(prefKey(buttonDef.key, PRESS_SINGLE)).remove(prefKey(buttonDef.key, PRESS_DOUBLE)).remove(prefKey(buttonDef.key, PRESS_LONG)).apply();
    }

    public static int actionIndex(String str) {
        for (int i = 0; i < ACTIONS.length; i++) {
            if (ACTIONS[i].id.equals(str)) {
                return i;
            }
        }
        return -1;
    }

    public static String actionLabel(String str) {
        int iActionIndex = actionIndex(str);
        return iActionIndex >= 0 ? ACTIONS[iActionIndex].label : "Không làm gì";
    }

    private static ButtonDef buttonForKeyCode(int i) {
        switch (i) {
            case 79:
                return BUTTONS[8];
            case 84:
            case 219:
            case 231:
                return BUTTONS[9];
            case 85:
                return BUTTONS[2];
            case 86:
                return BUTTONS[5];
            case 87:
                return BUTTONS[0];
            case 88:
                return BUTTONS[1];
            case 89:
                return BUTTONS[6];
            case PDF417Common.MAX_ROWS_IN_BARCODE /* 90 */:
                return BUTTONS[7];
            case 126:
                return BUTTONS[3];
            case WorkQueueKt.MASK /* 127 */:
                return BUTTONS[4];
            default:
                return null;
        }
    }

    public static boolean handleMediaKey(final PlaybackService playbackService, KeyEvent keyEvent) {
        ButtonDef buttonDefButtonForKeyCode;
        if (playbackService == null || keyEvent == null || (buttonDefButtonForKeyCode = buttonForKeyCode(keyEvent.getKeyCode())) == null) {
            return false;
        }
        if (keyEvent.isCanceled()) {
            cancelAllTimers();
            return true;
        }
        String action = getAction(playbackService, buttonDefButtonForKeyCode, PRESS_SINGLE);
        String action2 = getAction(playbackService, buttonDefButtonForKeyCode, PRESS_DOUBLE);
        final String action3 = getAction(playbackService, buttonDefButtonForKeyCode, PRESS_LONG);
        boolean zEquals = "none".equals(action2);
        boolean zEquals2 = "none".equals(action3);
        int action4 = keyEvent.getAction();
        if (action4 == 0) {
            if (keyEvent.getRepeatCount() == 0) {
                if (pendingButtonKey != null && !pendingButtonKey.equals(buttonDefButtonForKeyCode.key)) {
                    flushPendingSingleClick(playbackService);
                }
                activeButtonKey = buttonDefButtonForKeyCode.key;
                longPressHandled = false;
                cancelLongPress();
                if (!zEquals2) {
                    longPressRunnable = new Runnable() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.4
                        @Override // java.lang.Runnable
                        public void run() {
                            MediaButtonHelper.longPressHandled = true;
                            MediaButtonHelper.clickCount = 0;
                            MediaButtonHelper.pendingButtonKey = null;
                            MediaButtonHelper.pendingSingleAction = null;
                            MediaButtonHelper.cancelSingleClick();
                            playbackService.dispatchCustomMediaAction(action3);
                        }
                    };
                    MAIN_HANDLER.postDelayed(longPressRunnable, LONG_PRESS_TIMEOUT_MS);
                }
            } else if (!zEquals2 && !longPressHandled && (keyEvent.isLongPress() || keyEvent.getRepeatCount() >= 1)) {
                cancelLongPress();
                longPressHandled = true;
                clickCount = 0;
                pendingButtonKey = null;
                pendingSingleAction = null;
                cancelSingleClick();
                playbackService.dispatchCustomMediaAction(action3);
            }
            return true;
        }
        if (action4 != 1) {
            return true;
        }
        cancelLongPress();
        if (longPressHandled && buttonDefButtonForKeyCode.key.equals(activeButtonKey)) {
            longPressHandled = false;
            return true;
        }
        longPressHandled = false;
        if (zEquals) {
            cancelSingleClick();
            clickCount = 0;
            pendingButtonKey = null;
            pendingSingleAction = null;
            playbackService.dispatchCustomMediaAction(action);
            return true;
        }
        if (!buttonDefButtonForKeyCode.key.equals(pendingButtonKey)) {
            flushPendingSingleClick(playbackService);
            pendingButtonKey = buttonDefButtonForKeyCode.key;
            clickCount = 0;
        }
        clickCount++;
        if (clickCount == 1) {
            pendingSingleAction = action;
            cancelSingleClick();
            singleClickRunnable = new Runnable() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.5
                @Override // java.lang.Runnable
                public void run() {
                    String str = MediaButtonHelper.pendingSingleAction;
                    MediaButtonHelper.clickCount = 0;
                    MediaButtonHelper.pendingButtonKey = null;
                    MediaButtonHelper.pendingSingleAction = null;
                    if (str != null) {
                        playbackService.dispatchCustomMediaAction(str);
                    }
                }
            };
            MAIN_HANDLER.postDelayed(singleClickRunnable, DOUBLE_PRESS_TIMEOUT_MS);
        } else {
            cancelSingleClick();
            clickCount = 0;
            pendingButtonKey = null;
            pendingSingleAction = null;
            playbackService.dispatchCustomMediaAction(action2);
        }
        return true;
    }

    private static void flushPendingSingleClick(PlaybackService playbackService) {
        if (singleClickRunnable != null) {
            MAIN_HANDLER.removeCallbacks(singleClickRunnable);
            singleClickRunnable = null;
            String str = pendingSingleAction;
            clickCount = 0;
            pendingButtonKey = null;
            pendingSingleAction = null;
            if (str != null) {
                playbackService.dispatchCustomMediaAction(str);
            }
        }
    }

    private static void cancelAllTimers() {
        cancelLongPress();
        cancelSingleClick();
        clickCount = 0;
        activeButtonKey = null;
        pendingButtonKey = null;
        pendingSingleAction = null;
        longPressHandled = false;
    }

    private static void cancelLongPress() {
        if (longPressRunnable != null) {
            MAIN_HANDLER.removeCallbacks(longPressRunnable);
            longPressRunnable = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void cancelSingleClick() {
        if (singleClickRunnable != null) {
            MAIN_HANDLER.removeCallbacks(singleClickRunnable);
            singleClickRunnable = null;
        }
    }

    public static WebResourceResponse shouldInterceptAd(WebResourceRequest webResourceRequest) {
        if (webResourceRequest == null || webResourceRequest.getUrl() == null) {
            return null;
        }
        String lowerCase = webResourceRequest.getUrl().toString().toLowerCase();
        if (!lowerCase.contains("doubleclick.net") && !lowerCase.contains("googlesyndication.com") && !lowerCase.contains("googleadservices.com") && !lowerCase.contains("adservice.google.")) {
            return null;
        }
        return new WebResourceResponse(AssetHelper.DEFAULT_MIME_TYPE, "utf-8", new ByteArrayInputStream(new byte[0]));
    }

    public static void applyImmersive(Window window, boolean z) {
        WindowInsetsController insetsController;
        if (window == null) {
            return;
        }
        try {
            View decorView = window.getDecorView();
            if (z) {
                window.addFlags(1024);
                decorView.setSystemUiVisibility(5894);
                if (Build.VERSION.SDK_INT >= 30) {
                    WindowInsetsController insetsController2 = window.getInsetsController();
                    if (insetsController2 != null) {
                        insetsController2.hide(WindowInsets.Type.systemBars());
                        insetsController2.setSystemBarsBehavior(2);
                    }
                    return;
                }
                return;
            }
            window.clearFlags(1024);
            decorView.setSystemUiVisibility(0);
            if (Build.VERSION.SDK_INT >= 30 && (insetsController = window.getInsetsController()) != null) {
                insetsController.show(WindowInsets.Type.systemBars());
            }
        } catch (Throwable th) {
        }
    }

    public static void saveSyncUrl(Context context, String str) {
        saveSyncUrl(context, false, str);
    }

    public static void registerSync(boolean z, SyncCallback syncCallback) {
        if (z) {
            carSyncRef = new WeakReference<>(syncCallback);
        } else {
            phoneSyncRef = new WeakReference<>(syncCallback);
            phoneRegisterTime = System.currentTimeMillis();
        }
    }

    public static void saveSyncUrl(Context context, boolean z, final String str) {
        String strExtractVideoId;
        if (context == null || str == null || !str.contains("youtube.com/watch") || (strExtractVideoId = extractVideoId(str)) == null) {
            return;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("ytcar_sync", 0);
        if (z) {
            if (strExtractVideoId.equals(lastCarVid)) {
                return;
            }
            lastCarVid = strExtractVideoId;
            lastPhoneVid = strExtractVideoId;
            sharedPreferences.edit().putString(ImagesContract.URL, str).putString("vid", strExtractVideoId).putBoolean("pending", false).apply();
            if (phoneSyncRef != null) {
                final WeakReference<SyncCallback> weakReference = phoneSyncRef;
                MAIN_HANDLER.post(new Runnable() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.6
                    @Override // java.lang.Runnable
                    public void run() {
                        SyncCallback syncCallback = (SyncCallback) weakReference.get();
                        if (syncCallback != null) {
                            syncCallback.onSyncUrl(str);
                        }
                    }
                });
                return;
            }
            return;
        }
        if (strExtractVideoId.equals(lastPhoneVid)) {
            return;
        }
        lastPhoneVid = strExtractVideoId;
        if (System.currentTimeMillis() - phoneRegisterTime < 4000) {
            return;
        }
        lastCarVid = strExtractVideoId;
        if (!strExtractVideoId.equals(sharedPreferences.getString("vid", ""))) {
            sharedPreferences.edit().putString(ImagesContract.URL, str).putString("vid", strExtractVideoId).putBoolean("pending", true).apply();
            if (carSyncRef != null) {
                final WeakReference<SyncCallback> weakReference2 = carSyncRef;
                MAIN_HANDLER.post(new Runnable() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.7
                    @Override // java.lang.Runnable
                    public void run() {
                        SyncCallback syncCallback = (SyncCallback) weakReference2.get();
                        if (syncCallback != null) {
                            syncCallback.onSyncUrl(str);
                        }
                    }
                });
            }
        }
    }

    public static String checkSyncUrl(Context context, String str) {
        if (context == null) {
            return null;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("ytcar_sync", 0);
        if (!sharedPreferences.getBoolean("pending", false)) {
            return null;
        }
        String string = sharedPreferences.getString(ImagesContract.URL, null);
        String string2 = sharedPreferences.getString("vid", null);
        sharedPreferences.edit().putBoolean("pending", false).apply();
        if (string == null || string2 == null || string2.equals(extractVideoId(str))) {
            return null;
        }
        return string;
    }

    private static String extractVideoId(String str) {
        int iIndexOf;
        if (str == null || (iIndexOf = str.indexOf("v=")) < 0) {
            return null;
        }
        int i = iIndexOf + 2;
        int iIndexOf2 = str.indexOf(38, i);
        if (iIndexOf2 < 0) {
            iIndexOf2 = str.length();
        }
        if (iIndexOf2 > i) {
            return str.substring(i, iIndexOf2);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x002b  */
    public static Bitmap cropSquareArtwork(Bitmap bitmap, int i) {
        int iRound;
        if (bitmap == null) {
            return null;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width <= 0 || height <= 0) {
            return bitmap;
        }
        if (height * 16 > width * 10) {
            iRound = Math.round(height * 0.125f);
            int i2 = height - (iRound * 2);
            if (i2 > 0) {
                height = i2;
            } else {
                iRound = 0;
            }
        } else {
            iRound = 0;
        }
        int iMin = Math.min(width, height);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, Math.max(0, (width - iMin) / 2), Math.max(0, iRound + ((height - iMin) / 2)), iMin, iMin);
        if (i > 0 && iMin != i) {
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapCreateBitmap, i, i, true);
            if (bitmapCreateScaledBitmap != bitmapCreateBitmap) {
                bitmapCreateBitmap.recycle();
            }
            return bitmapCreateScaledBitmap;
        }
        return bitmapCreateBitmap;
    }

    public static void registerVoiceHaloFromRoot(View view) {
        View viewFindViewById;
        View viewFindViewById2;
        if (view == null) {
            return;
        }
        Context context = view.getContext();
        int identifier = context.getResources().getIdentifier("voice_halo", "id", context.getPackageName());
        int identifier2 = context.getResources().getIdentifier("voice_action", "id", context.getPackageName());
        if (identifier != 0 && (viewFindViewById2 = view.findViewById(identifier)) != null) {
            voiceHaloRef = new WeakReference<>(viewFindViewById2);
        }
        if (identifier2 != 0 && (viewFindViewById = view.findViewById(identifier2)) != null) {
            voiceActionRef = new WeakReference<>(viewFindViewById);
        }
    }

    public static void onVoiceRmsChanged(final float f) {
        final View view;
        if (voiceHaloRef == null || (view = voiceHaloRef.get()) == null) {
            return;
        }
        MAIN_HANDLER.post(new Runnable() { // from class: com.otonoj1301.ytcar.mod.MediaButtonHelper.8
            @Override // java.lang.Runnable
            public void run() {
                View view2 = MediaButtonHelper.voiceActionRef != null ? (View) MediaButtonHelper.voiceActionRef.get() : null;
                if (view2 != null && view2.getVisibility() != 0) {
                    view.setVisibility(8);
                    return;
                }
                if (view.getVisibility() != 0) {
                    view.setVisibility(0);
                }
                float fMax = Math.max(0.0f, Math.min(1.0f, (f + 2.0f) / 10.0f));
                float f2 = (0.5f * fMax) + 1.08f;
                view.animate().cancel();
                view.animate().scaleX(f2).scaleY(f2).alpha((fMax * 0.55f) + 0.25f).setDuration(85L).start();
            }
        });
    }
}
