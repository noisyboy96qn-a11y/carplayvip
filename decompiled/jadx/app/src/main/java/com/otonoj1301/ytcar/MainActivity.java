package com.otonoj1301.ytcar;

import android.animation.ValueAnimator;
import android.app.backup.BackupManager;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.support.car.Car;
import android.text.Editable;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ImageSpan;
import android.util.DisplayMetrics;
import android.view.ContextThemeWrapper;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.IntentSenderRequest;
import androidx.activity.result.PickVisualMediaRequest;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.android.play.core.appupdate.AppUpdateInfo;
import com.google.android.play.core.appupdate.AppUpdateManager;
import com.google.android.play.core.appupdate.AppUpdateManagerFactory;
import com.google.android.play.core.appupdate.AppUpdateOptions;
import com.google.android.play.core.install.InstallState;
import com.google.android.play.core.install.InstallStateUpdatedListener;
import com.google.zxing.WriterException;
import com.otonoj1301.ytcar.account.AccountStore;
import com.otonoj1301.ytcar.account.ActivationClient;
import com.otonoj1301.ytcar.account.DeviceIdentity;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.TermsAcceptance;
import com.otonoj1301.ytcar.mod.MediaButtonHelper;
import com.otonoj1301.ytcar.ui.BookmarkFaviconLoader;
import com.otonoj1301.ytcar.ui.BookmarkStore;
import com.otonoj1301.ytcar.ui.DonationImageStore;
import com.otonoj1301.ytcar.ui.DonationQr;
import com.otonoj1301.ytcar.ui.PhoneGreeting;
import com.otonoj1301.ytcar.ui.PlaybackPreferences;
import com.otonoj1301.ytcar.ui.PlayerScreen;
import com.otonoj1301.ytcar.ui.UiHost;
import java.io.IOException;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class MainActivity extends AppCompatActivity implements UiHost {
    public static final String ACTION_VOICE_PERMISSION_GRANTED = "com.ltdat.ytcar.VOICE_PERMISSION_GRANTED";
    public static final String EXTRA_REQUEST_VOICE_PERMISSION = "com.ltdat.ytcar.REQUEST_VOICE_PERMISSION";
    public static final String EXTRA_SHOW_PLAYER = "com.ltdat.ytcar.SHOW_PLAYER";
    private static final String MESSENGER_SUPPORT = "https://m.me/1299837359887475";
    private static final int PAGE_HOME = 0;
    private static final int PAGE_SCREEN = 1;
    private static final int PAGE_SETTINGS = 2;
    private static final String TIKTOK_CHANNEL = "https://www.tiktok.com/@ytcar888";
    private static final int VOICE_PERMISSION_REQUEST = 21;
    private boolean activationCheckInProgress;
    private ActivationClient activationClient;
    private AppUpdateManager appUpdateManager;
    private boolean automaticUpdateChecked;
    private boolean bookmarkKeyboardVisible;
    private int bookmarkScrollBeforeKeyboard;
    private boolean bookmarkScrollCaptured;
    private BookmarkStore bookmarks;
    private Runnable donationSaveAfterPermission;
    private boolean donationSaveInProgress;
    private BookmarkFaviconLoader faviconLoader;
    private Bitmap pendingDonationImage;
    private Runnable permissionGranted;
    private boolean resumed;
    private PlayerScreen screen;
    private boolean tabIndicatorReady;
    private boolean updateFlowStarted;
    private boolean updateReadyDialogShown;
    private int currentPage = 0;
    private final ActivityResultLauncher<String> donationStoragePermission = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda68
        @Override // androidx.activity.result.ActivityResultCallback
        public final void onActivityResult(Object obj) {
            this.f$0.lambda$new$2((Boolean) obj);
        }
    });
    private final ActivityResultLauncher<PickVisualMediaRequest> firstQrImagePicker = registerForActivityResult(new ActivityResultContracts.PickVisualMedia(), new ActivityResultCallback() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda69
        @Override // androidx.activity.result.ActivityResultCallback
        public final void onActivityResult(Object obj) {
            this.f$0.lambda$new$3((Uri) obj);
        }
    });
    private final BroadcastReceiver clockReceiver = new BroadcastReceiver() { // from class: com.otonoj1301.ytcar.MainActivity.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            MainActivity.this.updateGreeting();
        }
    };
    private final ActivityResultLauncher<IntentSenderRequest> updateLauncher = registerForActivityResult(new ActivityResultContracts.StartIntentSenderForResult(), new ActivityResultCallback() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda1
        @Override // androidx.activity.result.ActivityResultCallback
        public final void onActivityResult(Object obj) {
            this.f$0.lambda$new$4((ActivityResult) obj);
        }
    });
    private final InstallStateUpdatedListener updateStateListener = new InstallStateUpdatedListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda2
        @Override // com.google.android.play.core.listener.StateUpdatedListener
        public final void onStateUpdate(InstallState installState) {
            this.f$0.lambda$new$5(installState);
        }
    };

    private boolean redirectForAccessIfNeeded() {
        return false;
    }

    private void requestInitialPermissions() {
        SharedPreferences sharedPreferences = getSharedPreferences("ytcar_mod_init", 0);
        if (sharedPreferences.getBoolean("perms_prompted", false)) {
            return;
        }
        sharedPreferences.edit().putBoolean("perms_prompted", true).apply();
        ArrayList arrayList = new ArrayList();
        if (checkSelfPermission("android.permission.RECORD_AUDIO") != 0) {
            arrayList.add("android.permission.RECORD_AUDIO");
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            arrayList.add("android.permission.POST_NOTIFICATIONS");
        }
        if (arrayList.isEmpty()) {
            return;
        }
        requestPermissions((String[]) arrayList.toArray(new String[0]), 901);
    }

    private void verifyCurrentActivation() {
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public Context context() {
        return this;
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public boolean isCar() {
        return false;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.activity.ComponentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        updateTabIndicator();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$2(Boolean bool) {
        Runnable runnable = this.donationSaveAfterPermission;
        this.donationSaveAfterPermission = null;
        if (bool.booleanValue() && runnable != null) {
            runnable.run();
        } else {
            if (bool.booleanValue()) {
                return;
            }
            Toast.makeText(this, "Cần quyền lưu trữ để lưu ảnh vào thư viện trên Android 9.", 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$3(Uri uri) {
        if (uri == null) {
            return;
        }
        try {
            getContentResolver().takePersistableUriPermission(uri, 1);
        } catch (SecurityException unused) {
        }
        PlaybackPreferences.setFirstQrImage(this, uri.toString());
        new BackupManager(this).dataChanged();
        updateFirstQrImageSetting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$4(ActivityResult activityResult) {
        this.updateFlowStarted = false;
        if (activityResult.getResultCode() != -1) {
            Toast.makeText(this, R.string.update_canceled, 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$5(InstallState installState) {
        if (installState.installStatus() == 11) {
            showUpdateReady();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (redirectForAccessIfNeeded()) {
            return;
        }
        setContentView(R.layout.phone_home);
        this.bookmarks = new BookmarkStore(this);
        this.faviconLoader = new BookmarkFaviconLoader(this);
        AppUpdateManager appUpdateManagerCreate = AppUpdateManagerFactory.create(this);
        this.appUpdateManager = appUpdateManagerCreate;
        appUpdateManagerCreate.registerListener(this.updateStateListener);
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.phone_root), new OnApplyWindowInsetsListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda8
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return this.f$0.lambda$onCreate$0(view, windowInsetsCompat);
            }
        });
        findViewById(R.id.phone_home_tab).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$1(view);
            }
        });
        findViewById(R.id.phone_screen_tab).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$2(view);
            }
        });
        findViewById(R.id.phone_settings_tab).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$3(view);
            }
        });
        findViewById(R.id.phone_tab_items).addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda27
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                this.f$0.lambda$onCreate$4(view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        findViewById(R.id.phone_bookmark_add).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$5(view);
            }
        });
        findViewById(R.id.phone_app_settings).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$6(view);
            }
        });
        findViewById(R.id.phone_check_update).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$7(view);
            }
        });
        findViewById(R.id.phone_logout).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$8(view);
            }
        });
        setUpdateButtonLabel();
        findViewById(R.id.phone_tiktok_channel).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$9(view);
            }
        });
        findViewById(R.id.phone_messenger_support).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$10(view);
            }
        });
        findViewById(R.id.phone_donate_coffee).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$11(view);
            }
        });
        findViewById(R.id.phone_open_screen).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$12(view);
            }
        });
        findViewById(R.id.phone_notifications_shortcut).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$13(view);
            }
        });
        findViewById(R.id.phone_launch_player).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$14(view);
            }
        });
        findViewById(R.id.first_qr_image_choose).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$15(view);
            }
        });
        findViewById(R.id.first_qr_image_remove).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$16(view);
            }
        });
        Spinner spinner = (Spinner) findViewById(R.id.video_quality);
        spinner.setSelection(PlaybackPreferences.videoQualityIndex(this), false);
        spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.otonoj1301.ytcar.MainActivity.2
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                String strVideoQualityAt = PlaybackPreferences.videoQualityAt(i);
                if (strVideoQualityAt.equals(PlaybackPreferences.videoQuality(MainActivity.this))) {
                    return;
                }
                PlaybackPreferences.setVideoQuality(MainActivity.this, strVideoQualityAt);
                new BackupManager(MainActivity.this).dataChanged();
            }
        });
        findViewById(R.id.gesture_settings_open).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$17(view);
            }
        });
        MediaButtonHelper.bindSettingsEntry(this);
        findViewById(R.id.phone_service_youtube).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$18(view);
            }
        });
        findViewById(R.id.phone_bookmark_restore).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$19(view);
            }
        });
        updateFirstQrImageSetting();
        View.OnFocusChangeListener onFocusChangeListener = new View.OnFocusChangeListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda24
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                this.f$0.lambda$onCreate$22(view, z);
            }
        };
        findViewById(R.id.phone_bookmark_title).setOnFocusChangeListener(onFocusChangeListener);
        findViewById(R.id.phone_bookmark_address).setOnFocusChangeListener(onFocusChangeListener);
        if (getPreferences(0).getBoolean("resume_live_player", false)) {
            openLiveScreen();
        } else {
            showScreen();
        }
        updateGreeting();
        setVersionInfo();
        handlePhoneLaunch(getIntent());
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) { // from class: com.otonoj1301.ytcar.MainActivity.4
            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                if (MainActivity.this.currentPage == 1 && MainActivity.this.findViewById(R.id.phone_player_container).getVisibility() == 0) {
                    if (MainActivity.this.screen == null || !MainActivity.this.screen.back()) {
                        MainActivity.this.showScreenPreview();
                        return;
                    }
                    return;
                }
                int i = MainActivity.this.currentPage;
                MainActivity mainActivity = MainActivity.this;
                if (i != 1) {
                    mainActivity.showScreen();
                } else {
                    mainActivity.finish();
                }
            }
        });
        showTermsIfNeeded();
        requestInitialPermissions();
        openService(NavigationRules.YOUTUBE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WindowInsetsCompat lambda$onCreate$0(View view, WindowInsetsCompat windowInsetsCompat) {
        int iMax;
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
        boolean zIsVisible = windowInsetsCompat.isVisible(WindowInsetsCompat.Type.ime());
        if (zIsVisible) {
            iMax = Math.max(insets.bottom, windowInsetsCompat.getInsets(WindowInsetsCompat.Type.ime()).bottom);
        } else {
            iMax = insets.bottom;
        }
        view.setPadding(insets.left, insets.top, insets.right, iMax);
        if (zIsVisible && !this.bookmarkKeyboardVisible) {
            captureBookmarkScroll();
            keepBookmarkInputVisible();
        } else if (!zIsVisible && this.bookmarkKeyboardVisible) {
            restoreBookmarkScroll();
        }
        this.bookmarkKeyboardVisible = zIsVisible;
        return windowInsetsCompat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(View view) {
        showHome();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$2(View view) {
        showScreen();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$3(View view) {
        showSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$4(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i == i7 - i5 && i4 - i2 == i8 - i6) {
            return;
        }
        this.tabIndicatorReady = false;
        updateTabIndicator();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$5(View view) {
        addBookmark();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$6(View view) {
        openPermissionSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$7(View view) {
        checkForUpdate(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$8(View view) {
        confirmLogout();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$9(View view) {
        openExternal(TIKTOK_CHANNEL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$10(View view) {
        openExternal(MESSENGER_SUPPORT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$11(View view) {
        showDonateQr();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$12(View view) {
        showScreen();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$13(View view) {
        showSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$14(View view) {
        openLiveScreen();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$15(View view) {
        this.firstQrImagePicker.launch(new PickVisualMediaRequest.Builder().setMediaType(ActivityResultContracts.PickVisualMedia.ImageOnly.INSTANCE).build());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$16(View view) {
        removeFirstQrImage();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$17(View view) {
        startActivity(new Intent(this, (Class<?>) GestureSettingsActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$18(View view) {
        openService(NavigationRules.YOUTUBE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$19(View view) {
        restoreDefaultBookmarks();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$22(View view, boolean z) {
        if (z) {
            captureBookmarkScroll();
            keepBookmarkInputVisible();
        }
    }

    private void showTermsIfNeeded() {
        if (TermsAcceptance.accepted(this) || isFinishing()) {
            return;
        }
        View viewInflate = getLayoutInflater().inflate(R.layout.dialog_terms, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(viewInflate).create();
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda62
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.lambda$showTermsIfNeeded$0(alertDialogCreate, dialogInterface);
            }
        });
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.terms_agreement);
        final Button button = (Button) viewInflate.findViewById(R.id.terms_accept);
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda63
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                button.setEnabled(z);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showTermsIfNeeded$2(alertDialogCreate, view);
            }
        });
        viewInflate.findViewById(R.id.terms_decline).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda65
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showTermsIfNeeded$3(view);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTermsIfNeeded$0(AlertDialog alertDialog, DialogInterface dialogInterface) {
        if (alertDialog.getWindow() == null) {
            return;
        }
        alertDialog.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        alertDialog.getWindow().setLayout(Math.round(displayMetrics.widthPixels * 0.92f), Math.round(displayMetrics.heightPixels * 0.84f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTermsIfNeeded$2(AlertDialog alertDialog, View view) {
        TermsAcceptance.accept(this);
        alertDialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTermsIfNeeded$3(View view) {
        finishAndRemoveTask();
    }

    private void setUpdateButtonLabel() {
        Button button = (Button) findViewById(R.id.phone_check_update);
        Drawable drawable = ContextCompat.getDrawable(this, R.drawable.phone_ic_refresh);
        if (drawable == null) {
            return;
        }
        drawable.setBounds(0, 0, dp(18), dp(18));
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("￼  " + getString(R.string.phone_update_check_status));
        spannableStringBuilder.setSpan(new ImageSpan(drawable, 0), 0, 1, 33);
        button.setText(spannableStringBuilder);
        button.setContentDescription(getString(R.string.phone_update_check_status));
    }

    private void setVersionInfo() {
        try {
            PackageInfo packageInfo = getPackageManager().getPackageInfo(getPackageName(), 0);
            ((TextView) findViewById(R.id.phone_version)).setText(getString(R.string.phone_version_format, new Object[]{packageInfo.versionName}));
            ((TextView) findViewById(R.id.phone_build_number)).setText(getString(R.string.phone_build_format, new Object[]{Long.valueOf(packageInfo.getLongVersionCode())}));
        } catch (PackageManager.NameNotFoundException unused) {
            ((TextView) findViewById(R.id.phone_version)).setText(R.string.app_name);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateGreeting() {
        ((TextView) findViewById(R.id.phone_header_subtitle)).setText(PhoneGreeting.forHour(Calendar.getInstance().get(11)));
    }

    private void handlePhoneLaunch(Intent intent) {
        if (intent == null) {
            return;
        }
        if (intent.getBooleanExtra(EXTRA_REQUEST_VOICE_PERMISSION, false)) {
            intent.removeExtra(EXTRA_REQUEST_VOICE_PERMISSION);
            showSettings();
            findViewById(R.id.phone_root).post(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda33
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.requestPhoneVoicePermission();
                }
            });
        } else if (intent.getBooleanExtra(EXTRA_SHOW_PLAYER, false) || !(intent.getAction() == null || "android.intent.action.MAIN".equals(intent.getAction()))) {
            showScreen();
            openLiveScreen();
            this.screen.handleLaunch(intent);
        }
    }

    private void leaveScreen() {
        PlayerScreen playerScreen;
        if (this.currentPage != 1 || (playerScreen = this.screen) == null) {
            return;
        }
        playerScreen.leaveFullView();
        this.screen.pause();
        showScreenPreview();
    }

    private void showHome() {
        leaveScreen();
        this.currentPage = 0;
        showOnly(R.id.phone_home_panel);
        updateTabs();
    }

    private void showSettings() {
        leaveScreen();
        this.currentPage = 2;
        showOnly(R.id.phone_settings_panel);
        updateTabs();
        updatePermissions();
        ((Spinner) findViewById(R.id.video_quality)).setSelection(PlaybackPreferences.videoQualityIndex(this), false);
    }

    private void updateFirstQrImageSetting() {
        String strFirstQrImage = PlaybackPreferences.firstQrImage(this);
        ImageView imageView = (ImageView) findViewById(R.id.first_qr_image_preview);
        View viewFindViewById = findViewById(R.id.first_qr_image_placeholder);
        View viewFindViewById2 = findViewById(R.id.first_qr_image_remove);
        if (strFirstQrImage == null) {
            imageView.setImageDrawable(null);
            imageView.setVisibility(8);
            viewFindViewById.setVisibility(0);
            viewFindViewById2.setVisibility(8);
            return;
        }
        try {
            imageView.setImageURI(Uri.parse(strFirstQrImage));
        } catch (RuntimeException unused) {
            imageView.setImageDrawable(null);
        }
        boolean z = imageView.getDrawable() != null;
        imageView.setVisibility(z ? 0 : 8);
        viewFindViewById.setVisibility(z ? 8 : 0);
        viewFindViewById2.setVisibility(0);
    }

    private void removeFirstQrImage() {
        String strFirstQrImage = PlaybackPreferences.firstQrImage(this);
        if (strFirstQrImage != null) {
            try {
                getContentResolver().releasePersistableUriPermission(Uri.parse(strFirstQrImage), 1);
            } catch (IllegalArgumentException | SecurityException unused) {
            }
        }
        PlaybackPreferences.setFirstQrImage(this, null);
        new BackupManager(this).dataChanged();
        updateFirstQrImageSetting();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showScreen() {
        if (this.screen == null) {
            this.screen = new PlayerScreen(this);
            ((FrameLayout) findViewById(R.id.phone_player_container)).addView(this.screen.view(), new FrameLayout.LayoutParams(-1, -1));
        }
        updateFirstQrImageSetting();
        if (this.currentPage == 1) {
            return;
        }
        this.currentPage = 1;
        showOnly(R.id.phone_screen_panel);
        updateTabs();
        renderBookmarks();
    }

    private void openLiveScreen() {
        showScreen();
        setRequestedOrientation(-1);
        findViewById(R.id.phone_top_bar).setVisibility(8);
        findViewById(R.id.phone_screen_heading).setVisibility(8);
        findViewById(R.id.phone_player_container).setVisibility(0);
        getPreferences(0).edit().putBoolean("resume_live_player", true).apply();
        onFullViewChanged(this.screen.isFullView());
        if (this.resumed) {
            this.screen.resume();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showScreenPreview() {
        getPreferences(0).edit().putBoolean("resume_live_player", false).apply();
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.pause();
        }
        setRequestedOrientation(-1);
        findViewById(R.id.phone_top_bar).setVisibility(0);
        findViewById(R.id.phone_player_container).setVisibility(8);
        findViewById(R.id.phone_screen_heading).setVisibility(0);
    }

    private void openService(String str) {
        openLiveScreen();
        this.screen.openUrl(str);
    }

    private void showOnly(int i) {
        View[] viewArr = {findViewById(R.id.phone_home_panel), findViewById(R.id.phone_screen_panel), findViewById(R.id.phone_settings_panel)};
        int i2 = -1;
        int i3 = -1;
        for (int i4 = 0; i4 < 3; i4++) {
            if (viewArr[i4].getVisibility() == 0) {
                i3 = i4;
            }
            if (viewArr[i4].getId() == i) {
                i2 = i4;
            }
        }
        if (i2 < 0) {
            return;
        }
        for (int i5 = 0; i5 < 3; i5++) {
            View view = viewArr[i5];
            view.animate().cancel();
            view.setAlpha(1.0f);
            view.setTranslationX(0.0f);
            view.setVisibility(view.getId() == i ? 0 : 8);
        }
        if (i3 < 0 || i3 == i2 || !ValueAnimator.areAnimatorsEnabled()) {
            return;
        }
        View view2 = viewArr[i2];
        view2.setAlpha(0.65f);
        view2.setTranslationX(dp(i2 > i3 ? 16 : -16));
        view2.animate().alpha(1.0f).translationX(0.0f).setDuration(190L).setInterpolator(new DecelerateInterpolator()).start();
    }

    private void updateTabs() {
        int i;
        selectTab(R.id.phone_home_tab, R.id.phone_home_tab_icon, R.id.phone_home_tab_label, this.currentPage == 0);
        selectTab(R.id.phone_screen_tab, R.id.phone_screen_tab_icon, R.id.phone_screen_tab_label, this.currentPage == 1);
        selectTab(R.id.phone_settings_tab, R.id.phone_settings_tab_icon, R.id.phone_settings_tab_label, this.currentPage == 2);
        updateTabIndicator();
        TextView textView = (TextView) findViewById(R.id.phone_page_title);
        int i2 = this.currentPage;
        if (i2 == 1) {
            i = R.string.phone_screen;
        } else if (i2 == 2) {
            i = R.string.phone_settings;
        } else {
            i = R.string.phone_home;
        }
        textView.setText(i);
        findViewById(R.id.phone_header_subtitle).setVisibility(this.currentPage == 0 ? 0 : 8);
        findViewById(R.id.phone_notifications_shortcut).setVisibility(this.currentPage != 0 ? 8 : 0);
    }

    private void selectTab(int i, int i2, int i3, boolean z) {
        findViewById(i).setSelected(z);
        int color = ContextCompat.getColor(this, z ? R.color.phone_accent : R.color.phone_muted);
        ((TextView) findViewById(i3)).setTextColor(color);
        ImageView imageView = (ImageView) findViewById(i2);
        imageView.setImageTintList(ColorStateList.valueOf(color));
        imageView.animate().cancel();
        float f = z ? 1.08f : 1.0f;
        if (this.tabIndicatorReady && ValueAnimator.areAnimatorsEnabled()) {
            imageView.animate().scaleX(f).scaleY(f).setDuration(190L).setInterpolator(new DecelerateInterpolator()).start();
        } else {
            imageView.setScaleX(f);
            imageView.setScaleY(f);
        }
    }

    private void updateTabIndicator() {
        ((FrameLayout) findViewById(R.id.phone_tabs)).post(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda53
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$updateTabIndicator$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$updateTabIndicator$0() {
        int i;
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.phone_tab_items);
        int i2 = this.currentPage;
        if (i2 == 1) {
            i = R.id.phone_screen_tab;
        } else if (i2 == 2) {
            i = R.id.phone_settings_tab;
        } else {
            i = R.id.phone_home_tab;
        }
        View viewFindViewById = findViewById(i);
        if (viewFindViewById.getWidth() == 0) {
            return;
        }
        View viewFindViewById2 = findViewById(R.id.phone_tab_indicator);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) viewFindViewById2.getLayoutParams();
        if (layoutParams.width != viewFindViewById.getWidth()) {
            layoutParams.width = viewFindViewById.getWidth();
            viewFindViewById2.setLayoutParams(layoutParams);
        }
        float left = linearLayout.getLeft() + viewFindViewById.getLeft();
        viewFindViewById2.animate().cancel();
        if (this.tabIndicatorReady && ValueAnimator.areAnimatorsEnabled()) {
            viewFindViewById2.animate().x(left).setDuration(220L).setInterpolator(new DecelerateInterpolator()).start();
        } else {
            viewFindViewById2.setX(left);
        }
        this.tabIndicatorReady = true;
    }

    private void captureBookmarkScroll() {
        if (this.currentPage == 1 && !this.bookmarkScrollCaptured && findViewById(R.id.phone_screen_heading).getVisibility() == 0) {
            this.bookmarkScrollBeforeKeyboard = ((ScrollView) findViewById(R.id.phone_screen_heading)).getScrollY();
            this.bookmarkScrollCaptured = true;
        }
    }

    private void keepBookmarkInputVisible() {
        if (this.currentPage != 1) {
            return;
        }
        final ScrollView scrollView = (ScrollView) findViewById(R.id.phone_screen_heading);
        scrollView.postDelayed(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.lambda$keepBookmarkInputVisible$0(scrollView);
            }
        }, 200L);
    }

    static /* synthetic */ void lambda$keepBookmarkInputVisible$0(ScrollView scrollView) {
        View viewFindFocus = scrollView.findFocus();
        if (viewFindFocus != null) {
            scrollView.requestChildFocus(viewFindFocus, viewFindFocus);
        }
    }

    private void restoreBookmarkScroll() {
        if (this.bookmarkScrollCaptured) {
            final ScrollView scrollView = (ScrollView) findViewById(R.id.phone_screen_heading);
            final int i = this.bookmarkScrollBeforeKeyboard;
            this.bookmarkScrollCaptured = false;
            scrollView.post(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda61
                @Override // java.lang.Runnable
                public final void run() {
                    scrollView.smoothScrollTo(0, i);
                }
            });
        }
    }

    private boolean hasPermission(String str) {
        return ContextCompat.checkSelfPermission(this, str) == 0;
    }

    private void updatePermissions() {
        String string;
        boolean zHasPermission = hasPermission("android.permission.RECORD_AUDIO");
        setPermissionStatus((TextView) findViewById(R.id.phone_microphone_status), zHasPermission);
        boolean z = true;
        int i = !zHasPermission ? 1 : 0;
        TextView textView = (TextView) findViewById(R.id.phone_notification_status);
        if (Build.VERSION.SDK_INT < 33) {
            textView.setText(R.string.permission_not_required_short);
            textView.setTextColor(ContextCompat.getColor(this, R.color.phone_success));
        } else {
            boolean zHasPermission2 = hasPermission("android.permission.POST_NOTIFICATIONS");
            setPermissionStatus(textView, zHasPermission2);
            if (!zHasPermission2) {
                i++;
            }
        }
        TextView textView2 = (TextView) findViewById(R.id.phone_permissions_summary);
        if (i == 0) {
            string = getString(R.string.phone_permissions_all_granted);
        } else {
            string = getString(R.string.phone_permissions_missing_count, new Object[]{Integer.valueOf(i)});
        }
        textView2.setText(string);
        textView2.setTextColor(ContextCompat.getColor(this, i == 0 ? R.color.phone_success : R.color.warning));
        setPermissionStatus((TextView) findViewById(R.id.phone_internet_status), hasPermission("android.permission.INTERNET"));
        setPermissionStatus((TextView) findViewById(R.id.phone_network_status), hasPermission("android.permission.ACCESS_NETWORK_STATE"));
        if (!hasPermission("android.permission.FOREGROUND_SERVICE") || (Build.VERSION.SDK_INT >= 34 && !hasPermission("android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"))) {
            z = false;
        }
        setPermissionStatus((TextView) findViewById(R.id.phone_media_status), z);
        setPermissionStatus((TextView) findViewById(R.id.phone_wake_status), hasPermission("android.permission.WAKE_LOCK"));
        StringBuilder sb = new StringBuilder(getString(R.string.phone_permissions_open_description));
        int[] iArr = {R.id.phone_microphone_status, R.id.phone_notification_status, R.id.phone_internet_status, R.id.phone_network_status, R.id.phone_media_status, R.id.phone_wake_status};
        int[] iArr2 = {R.string.permission_microphone, R.string.permission_notifications, R.string.permission_internet, R.string.permission_network, R.string.permission_media, R.string.permission_wake};
        for (int i2 = 0; i2 < 6; i2++) {
            sb.append(". ");
            sb.append(getString(iArr2[i2]));
            sb.append(": ");
            sb.append(((TextView) findViewById(iArr[i2])).getText());
        }
        findViewById(R.id.phone_app_settings).setContentDescription(sb.toString());
    }

    private void setPermissionStatus(TextView textView, boolean z) {
        textView.setText(z ? R.string.permission_granted : R.string.permission_not_granted);
        textView.setTextColor(ContextCompat.getColor(this, z ? R.color.phone_success : R.color.warning));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestPhoneVoicePermission() {
        requestVoicePermission(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$requestPhoneVoicePermission$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$requestPhoneVoicePermission$0() {
        updatePermissions();
        sendBroadcast(new Intent(ACTION_VOICE_PERMISSION_GRANTED).setPackage(getPackageName()));
        Toast.makeText(this, R.string.mic_permission_ready, 0).show();
    }

    private void openPermissionSettings() {
        try {
            startActivity(new Intent("android.intent.action.MANAGE_APP_PERMISSIONS").putExtra("android.intent.extra.PACKAGE_NAME", getPackageName()));
        } catch (ActivityNotFoundException | SecurityException unused) {
            startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts(Car.PACKAGE_SERVICE, getPackageName(), null)));
        }
    }

    private void confirmLogout() {
        new AlertDialog.Builder(this).setTitle(R.string.phone_logout_confirm_title).setMessage(R.string.phone_logout_confirm_message).setNegativeButton(R.string.phone_logout_cancel, (DialogInterface.OnClickListener) null).setPositiveButton(R.string.phone_logout, new DialogInterface.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$confirmLogout$0(dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$confirmLogout$0(DialogInterface dialogInterface, int i) {
        logout();
    }

    private void logout() {
        new AccountStore(this).signOut();
        showHome();
    }

    private void openExternal(String str) {
        startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
    }

    private void showDonateQr() {
        this.pendingDonationImage = null;
        final View viewInflate = LayoutInflater.from(new ContextThemeWrapper(this, R.style.Theme_YTCar_Donate)).inflate(R.layout.dialog_donation, (ViewGroup) null);
        final ScrollView scrollView = (ScrollView) viewInflate.findViewById(R.id.donation_scroll);
        final EditText editText = (EditText) viewInflate.findViewById(R.id.donation_amount);
        editText.addTextChangedListener(new TextWatcher(this) { // from class: com.otonoj1301.ytcar.MainActivity.5
            private boolean formatting;
            private int removedSeparatorAt = -1;
            final /* synthetic */ MainActivity this$0;

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            {
                this.this$0 = this;
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                if (this.formatting) {
                    return;
                }
                if (i2 != 1 || i3 != 0 || charSequence.charAt(i) != '.') {
                    i = -1;
                }
                this.removedSeparatorAt = i;
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (this.formatting) {
                    return;
                }
                this.formatting = true;
                try {
                    int selectionStart = editText.getSelectionStart();
                    if (selectionStart < 0) {
                        selectionStart = editable.length();
                    }
                    int i = 0;
                    while (selectionStart < editable.length()) {
                        if (Character.isDigit(editable.charAt(selectionStart))) {
                            i++;
                        }
                        selectionStart++;
                    }
                    int i2 = this.removedSeparatorAt;
                    if (i2 > 0) {
                        editable.delete(i2 - 1, i2);
                    }
                    String strReplaceAll = editable.toString().replace(".", "").replaceAll("(\\d)(?=(\\d{3})+$)", "$1.");
                    if (!strReplaceAll.contentEquals(editable)) {
                        editable.replace(0, editable.length(), strReplaceAll);
                    }
                    int length = editable.length();
                    while (length > 0 && i > 0) {
                        length--;
                        if (Character.isDigit(editable.charAt(length))) {
                            i--;
                        }
                    }
                    if (length > 0 && editable.charAt(length - 1) == '.') {
                        length--;
                    }
                    editText.setSelection(length);
                } finally {
                    this.formatting = false;
                }
            }
        });
        final EditText editText2 = (EditText) viewInflate.findViewById(R.id.donation_name);
        final EditText editText3 = (EditText) viewInflate.findViewById(R.id.donation_message);
        final View viewFindViewById = viewInflate.findViewById(R.id.donation_result);
        final ImageView imageView = (ImageView) viewInflate.findViewById(R.id.donation_qr);
        final TextView textView = (TextView) viewInflate.findViewById(R.id.donation_summary);
        final TextView textView2 = (TextView) viewInflate.findViewById(R.id.donation_note_summary);
        final Button button = (Button) viewInflate.findViewById(R.id.donation_20k);
        final Button button2 = (Button) viewInflate.findViewById(R.id.donation_50k);
        final Button button3 = (Button) viewInflate.findViewById(R.id.donation_100k);
        button.setSelected(true);
        viewInflate.findViewById(R.id.donation_copy_account).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showDonateQr$0(view);
            }
        });
        viewInflate.findViewById(R.id.donation_20k).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                editText.setText("20000");
            }
        });
        viewInflate.findViewById(R.id.donation_50k).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                editText.setText("50000");
            }
        });
        viewInflate.findViewById(R.id.donation_100k).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                editText.setText("100000");
            }
        });
        viewInflate.findViewById(R.id.donation_save).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showDonateQr$4(view);
            }
        });
        TextWatcher textWatcher = new TextWatcher(this) { // from class: com.otonoj1301.ytcar.MainActivity.6
            final /* synthetic */ MainActivity this$0;

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            {
                this.this$0 = this;
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                long amount;
                viewFindViewById.setVisibility(8);
                this.this$0.pendingDonationImage = null;
                ((TextView) viewInflate.findViewById(R.id.donation_message_count)).setText(editText3.length() + "/45");
                try {
                    amount = DonationQr.parseAmount(editText.getText().toString());
                } catch (IllegalArgumentException unused) {
                    amount = -1;
                }
                button.setSelected(amount == 20000);
                button2.setSelected(amount == 50000);
                button3.setSelected(amount == 100000);
            }
        };
        editText.addTextChangedListener(textWatcher);
        editText2.addTextChangedListener(textWatcher);
        editText3.addTextChangedListener(textWatcher);
        viewInflate.findViewById(R.id.donation_generate).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showDonateQr$6(editText, editText2, editText3, imageView, textView, textView2, viewFindViewById, viewInflate, scrollView, view);
            }
        });
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this, R.style.Theme_YTCar_Donate).setView(viewInflate).create();
        viewInflate.findViewById(R.id.donation_close).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda43
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                alertDialogCreate.dismiss();
            }
        });
        alertDialogCreate.show();
        alertDialogCreate.getWindow().setLayout(-1, -1);
        WindowCompat.setDecorFitsSystemWindows(alertDialogCreate.getWindow(), false);
        ViewCompat.setOnApplyWindowInsetsListener(viewInflate, new OnApplyWindowInsetsListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda45
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return MainActivity.lambda$showDonateQr$9(view, windowInsetsCompat);
            }
        });
        ViewCompat.requestApplyInsets(viewInflate);
        alertDialogCreate.getWindow().setSoftInputMode(19);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showDonateQr$0(View view) {
        copyDonationInfo("số tài khoản", DonationQr.ACCOUNT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showDonateQr$4(final View view) {
        final Bitmap bitmap = this.pendingDonationImage;
        if (bitmap == null || this.donationSaveInProgress) {
            return;
        }
        if (Build.VERSION.SDK_INT < 29 && ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            this.donationSaveAfterPermission = new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda54
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$showDonateQr$5(bitmap, view);
                }
            };
            this.donationStoragePermission.launch("android.permission.WRITE_EXTERNAL_STORAGE");
        } else {
            lambda$showDonateQr$5(bitmap, view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showDonateQr$6(EditText editText, EditText editText2, EditText editText3, ImageView imageView, TextView textView, TextView textView2, final View view, View view2, final ScrollView scrollView, View view3) {
        try {
            long amount = DonationQr.parseAmount(editText.getText().toString());
            try {
                String strTransferNote = DonationQr.transferNote(editText2.getText().toString(), editText3.getText().toString());
                try {
                    Bitmap bitmap = DonationQr.bitmap(DonationQr.payload(amount, strTransferNote), 720);
                    imageView.setImageBitmap(bitmap);
                    this.pendingDonationImage = DonationQr.imageForSaving(bitmap, amount, strTransferNote, BitmapFactory.decodeResource(getResources(), R.drawable.donation_logo_techcombank), BitmapFactory.decodeResource(getResources(), R.drawable.donation_logo_vietqr), BitmapFactory.decodeResource(getResources(), R.drawable.donation_logo_napas247));
                    textView.setText(NumberFormat.getNumberInstance(new Locale("vi", "VN")).format(amount) + " đ");
                    textView2.setText(strTransferNote);
                    view.setVisibility(0);
                    ((InputMethodManager) getSystemService("input_method")).hideSoftInputFromWindow(view2.getWindowToken(), 0);
                    view2.clearFocus();
                    view.post(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda58
                        @Override // java.lang.Runnable
                        public final void run() {
                            scrollView.smoothScrollTo(0, view.getTop());
                        }
                    });
                } catch (WriterException unused) {
                    Toast.makeText(this, "Không tạo được mã QR. Hãy thử lại.", 1).show();
                }
            } catch (IllegalArgumentException unused2) {
                editText3.setError("Tên và lời nhắn quá dài; rút ngắn còn tối đa 50 ký tự");
                editText3.requestFocus();
            }
        } catch (IllegalArgumentException unused3) {
            editText.setError("Nhập số tiền hợp lệ lớn hơn 0");
            editText.requestFocus();
        }
    }

    static /* synthetic */ WindowInsetsCompat lambda$showDonateQr$9(View view, WindowInsetsCompat windowInsetsCompat) {
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
        view.setPadding(insets.left, insets.top, insets.right, Math.max(insets.bottom, windowInsetsCompat.getInsets(WindowInsetsCompat.Type.ime()).bottom));
        return windowInsetsCompat;
    }

    private void copyDonationInfo(String str, String str2) {
        ((ClipboardManager) getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(str, str2));
        Toast.makeText(this, "Đã sao chép " + str, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: saveDonationToGallery, reason: merged with bridge method [inline-methods] */
    public void lambda$showDonateQr$5(final Bitmap bitmap, final View view) {
        if (this.donationSaveInProgress) {
            return;
        }
        this.donationSaveInProgress = true;
        view.setEnabled(false);
        new Thread(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$saveDonationToGallery$0(bitmap, view);
            }
        }, "donation-image-save").start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveDonationToGallery$0(Bitmap bitmap, final View view) {
        final boolean z;
        try {
            DonationImageStore.save(getContentResolver(), bitmap);
            z = true;
        } catch (IOException | RuntimeException unused) {
            z = false;
        }
        runOnUiThread(new Runnable() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$saveDonationToGallery$1(view, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveDonationToGallery$1(View view, boolean z) {
        String str;
        this.donationSaveInProgress = false;
        if (isDestroyed()) {
            return;
        }
        view.setEnabled(true);
        if (z) {
            str = "Đã lưu ảnh QR vào thư viện ảnh · YTCar";
        } else {
            str = "Không lưu được ảnh QR. Hãy kiểm tra dung lượng và thử lại.";
        }
        Toast.makeText(this, str, 1).show();
    }

    private void checkForUpdate(final boolean z) {
        ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_checking);
        if (z) {
            findViewById(R.id.phone_check_update).setEnabled(false);
        }
        this.appUpdateManager.getAppUpdateInfo().addOnSuccessListener(new OnSuccessListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda59
            @Override // com.google.android.gms.tasks.OnSuccessListener
            public final void onSuccess(Object obj) {
                this.f$0.lambda$checkForUpdate$0(z, (AppUpdateInfo) obj);
            }
        }).addOnFailureListener(new OnFailureListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda60
            @Override // com.google.android.gms.tasks.OnFailureListener
            public final void onFailure(Exception exc) {
                this.f$0.lambda$checkForUpdate$1(z, exc);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkForUpdate$0(boolean z, AppUpdateInfo appUpdateInfo) {
        findViewById(R.id.phone_check_update).setEnabled(true);
        handleUpdateInfo(appUpdateInfo, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkForUpdate$1(boolean z, Exception exc) {
        findViewById(R.id.phone_check_update).setEnabled(true);
        ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_unavailable);
        if (z) {
            Toast.makeText(this, R.string.update_unavailable, 1).show();
        }
    }

    private void handleUpdateInfo(AppUpdateInfo appUpdateInfo, boolean z) {
        if (appUpdateInfo.installStatus() == 11) {
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.phone_update_ready);
            showUpdateReady();
            return;
        }
        if (appUpdateInfo.updateAvailability() == 3 && appUpdateInfo.isUpdateTypeAllowed(1)) {
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.phone_update_available);
            startUpdate(appUpdateInfo, 1);
            return;
        }
        int i = 0;
        if (appUpdateInfo.updateAvailability() != 2) {
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_none);
            if (z) {
                Toast.makeText(this, R.string.update_none, 0).show();
                return;
            }
            return;
        }
        ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.phone_update_available);
        if (appUpdateInfo.updatePriority() >= 4 && appUpdateInfo.isUpdateTypeAllowed(1)) {
            i = 1;
        }
        if (!appUpdateInfo.isUpdateTypeAllowed(i)) {
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_unavailable);
            if (z) {
                Toast.makeText(this, R.string.update_unavailable, 1).show();
                return;
            }
            return;
        }
        startUpdate(appUpdateInfo, i);
    }

    private void startUpdate(AppUpdateInfo appUpdateInfo, int i) {
        if (this.updateFlowStarted) {
            return;
        }
        this.updateFlowStarted = true;
        try {
            if (this.appUpdateManager.startUpdateFlowForResult(appUpdateInfo, this.updateLauncher, AppUpdateOptions.newBuilder(i).build())) {
                return;
            }
            this.updateFlowStarted = false;
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_unavailable);
        } catch (RuntimeException unused) {
            this.updateFlowStarted = false;
            ((TextView) findViewById(R.id.phone_update_status)).setText(R.string.update_unavailable);
            Toast.makeText(this, R.string.update_unavailable, 1).show();
        }
    }

    private void showUpdateReady() {
        if (isFinishing() || this.updateReadyDialogShown) {
            return;
        }
        this.updateReadyDialogShown = true;
        new AlertDialog.Builder(this).setTitle(R.string.update_ready_title).setMessage(R.string.update_ready_message).setPositiveButton(R.string.update_restart, new DialogInterface.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$showUpdateReady$0(dialogInterface, i);
            }
        }).setNegativeButton(R.string.update_later, (DialogInterface.OnClickListener) null).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                this.f$0.lambda$showUpdateReady$1(dialogInterface);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showUpdateReady$0(DialogInterface dialogInterface, int i) {
        this.appUpdateManager.completeUpdate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showUpdateReady$1(DialogInterface dialogInterface) {
        this.updateReadyDialogShown = false;
    }

    private void addBookmark() {
        EditText editText = (EditText) findViewById(R.id.phone_bookmark_title);
        EditText editText2 = (EditText) findViewById(R.id.phone_bookmark_address);
        String strBookmarkAddress = NavigationRules.bookmarkAddress(editText2.getText().toString());
        if (strBookmarkAddress == null) {
            editText2.setError(getString(R.string.bookmark_invalid));
            return;
        }
        if (!this.bookmarks.save(editText.getText().toString(), strBookmarkAddress)) {
            Toast.makeText(this, R.string.bookmark_limit, 0).show();
            return;
        }
        editText.setText("");
        editText2.setText("");
        renderBookmarks();
        Toast.makeText(this, R.string.bookmark_saved, 0).show();
    }

    private void renderBookmarks() {
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.refreshBookmarks();
        }
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.phone_bookmark_list);
        linearLayout.removeAllViews();
        List<BookmarkStore.Bookmark> list = this.bookmarks.read();
        renderQuickAccess(list);
        findViewById(R.id.phone_bookmark_restore).setVisibility(this.bookmarks.hasDefaultBookmarks() ? 8 : 0);
        int i = 4;
        if (list.isEmpty()) {
            TextView textView = new TextView(this);
            textView.setText(R.string.phone_bookmarks_empty);
            textView.setTextColor(ContextCompat.getColor(this, R.color.phone_muted));
            textView.setPadding(0, dp(12), 0, dp(4));
            linearLayout.addView(textView);
            return;
        }
        for (final BookmarkStore.Bookmark bookmark : list) {
            final LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout2.setGravity(16);
            linearLayout2.setPadding(dp(10), dp(i), dp(8), dp(i));
            linearLayout2.setBackgroundResource(R.drawable.phone_card_background);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = dp(8);
            ImageView imageView = new ImageView(this);
            imageView.setImageResource(R.drawable.phone_ic_bookmark_globe);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setContentDescription(getString(R.string.bookmark_favicon, new Object[]{bookmark.title()}));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(36), dp(36));
            layoutParams2.rightMargin = dp(10);
            linearLayout2.addView(imageView, layoutParams2);
            this.faviconLoader.load(bookmark.url(), imageView);
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda46
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$renderBookmarks$0(bookmark, view);
                }
            });
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(16);
            linearLayout3.setContentDescription(getString(R.string.bookmark_open) + ": " + bookmark.title());
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda47
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$renderBookmarks$1(bookmark, view);
                }
            });
            TextView textView2 = new TextView(this);
            textView2.setText(bookmark.title());
            textView2.setTextColor(ContextCompat.getColor(this, R.color.phone_text));
            textView2.setTextSize(15.0f);
            textView2.setTypeface(null, 1);
            textView2.setSingleLine(true);
            textView2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout3.addView(textView2, new LinearLayout.LayoutParams(-1, -2));
            TextView textView3 = new TextView(this);
            textView3.setText(bookmark.url());
            textView3.setTextColor(ContextCompat.getColor(this, R.color.phone_muted));
            textView3.setTextSize(11.0f);
            textView3.setSingleLine(true);
            textView3.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout3.addView(textView3, new LinearLayout.LayoutParams(-1, -2));
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, dp(64), 1.0f));
            ImageButton imageButton = new ImageButton(this);
            imageButton.setImageResource(R.drawable.phone_ic_edit);
            imageButton.setBackgroundResource(R.drawable.phone_bookmark_icon_touch);
            imageButton.setContentDescription(getString(R.string.bookmark_edit) + ": " + bookmark.title());
            imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda48
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$renderBookmarks$2(bookmark, view);
                }
            });
            linearLayout2.addView(imageButton, new LinearLayout.LayoutParams(dp(40), dp(64)));
            ImageButton imageButton2 = new ImageButton(this);
            imageButton2.setImageResource(R.drawable.phone_ic_drag_handle);
            imageButton2.setBackgroundResource(R.drawable.phone_bookmark_icon_touch);
            imageButton2.setContentDescription(getString(R.string.bookmark_drag, new Object[]{bookmark.title()}));
            imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda49
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$renderBookmarks$3(view);
                }
            });
            imageButton2.setOnTouchListener(new View.OnTouchListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda50
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    return MainActivity.lambda$renderBookmarks$4(bookmark, linearLayout2, view, motionEvent);
                }
            });
            linearLayout2.addView(imageButton2, new LinearLayout.LayoutParams(dp(48), dp(64)));
            linearLayout2.setOnDragListener(new View.OnDragListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda51
                @Override // android.view.View.OnDragListener
                public final boolean onDrag(View view, DragEvent dragEvent) {
                    return this.f$0.lambda$renderBookmarks$5(linearLayout2, bookmark, view, dragEvent);
                }
            });
            ImageButton imageButton3 = new ImageButton(this);
            imageButton3.setImageResource(R.drawable.phone_ic_delete);
            imageButton3.setBackgroundResource(R.drawable.phone_bookmark_icon_touch);
            imageButton3.setContentDescription(getString(R.string.delete_bookmark) + ": " + bookmark.title());
            imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda52
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$renderBookmarks$6(bookmark, view);
                }
            });
            linearLayout2.addView(imageButton3, new LinearLayout.LayoutParams(dp(48), dp(64)));
            linearLayout.addView(linearLayout2, layoutParams);
            i = 4;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderBookmarks$0(BookmarkStore.Bookmark bookmark, View view) {
        openService(bookmark.url());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderBookmarks$1(BookmarkStore.Bookmark bookmark, View view) {
        openService(bookmark.url());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderBookmarks$2(BookmarkStore.Bookmark bookmark, View view) {
        showEditBookmark(bookmark);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderBookmarks$3(View view) {
        Toast.makeText(this, R.string.bookmark_drag_hint, 0).show();
    }

    static /* synthetic */ boolean lambda$renderBookmarks$4(BookmarkStore.Bookmark bookmark, LinearLayout linearLayout, View view, MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            return view.startDragAndDrop(ClipData.newPlainText("bookmark", bookmark.url()), new View.DragShadowBuilder(linearLayout), bookmark.url(), 0);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$renderBookmarks$5(LinearLayout linearLayout, BookmarkStore.Bookmark bookmark, View view, DragEvent dragEvent) {
        return onBookmarkDrag(linearLayout, bookmark.url(), dragEvent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderBookmarks$6(BookmarkStore.Bookmark bookmark, View view) {
        this.bookmarks.remove(bookmark.url());
        renderBookmarks();
    }

    private void renderQuickAccess(List<BookmarkStore.Bookmark> list) {
        bindQuickAccess(R.id.phone_service_vtvgo, R.id.phone_quick_1_icon, R.id.phone_quick_1_label, list.size() > 0 ? list.get(0) : null);
        bindQuickAccess(R.id.phone_service_tv360, R.id.phone_quick_2_icon, R.id.phone_quick_2_label, list.size() > 1 ? list.get(1) : null);
    }

    private void bindQuickAccess(int i, int i2, int i3, final BookmarkStore.Bookmark bookmark) {
        View viewFindViewById = findViewById(i);
        if (bookmark == null) {
            viewFindViewById.setVisibility(8);
            viewFindViewById.setOnClickListener(null);
            return;
        }
        viewFindViewById.setVisibility(0);
        viewFindViewById.setContentDescription(bookmark.title());
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$bindQuickAccess$0(bookmark, view);
            }
        });
        ImageView imageView = (ImageView) findViewById(i2);
        imageView.setImageResource(R.drawable.phone_ic_bookmark_globe);
        this.faviconLoader.load(bookmark.url(), imageView);
        ((TextView) findViewById(i3)).setText(bookmark.title());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$bindQuickAccess$0(BookmarkStore.Bookmark bookmark, View view) {
        openService(bookmark.url());
    }

    private void restoreDefaultBookmarks() {
        this.bookmarks.restoreDefaults();
        renderBookmarks();
        Toast.makeText(this, R.string.bookmark_defaults_restored, 0).show();
    }

    private void showEditBookmark(final BookmarkStore.Bookmark bookmark) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20), dp(8), dp(20), 0);
        final EditText editText = new EditText(this);
        editText.setId(R.id.phone_bookmark_edit_title);
        editText.setSingleLine(true);
        editText.setHint(R.string.bookmark_title_hint);
        editText.setText(bookmark.title());
        linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        final EditText editText2 = new EditText(this);
        editText2.setId(R.id.phone_bookmark_edit_address);
        editText2.setSingleLine(true);
        editText2.setInputType(17);
        editText2.setHint(R.string.bookmark_address_hint);
        editText2.setText(bookmark.url());
        linearLayout.addView(editText2, new LinearLayout.LayoutParams(-1, -2));
        final AlertDialog alertDialogShow = new AlertDialog.Builder(this).setTitle(R.string.bookmark_edit).setView(linearLayout).setNegativeButton(R.string.close, (DialogInterface.OnClickListener) null).setPositiveButton(R.string.bookmark_update, (DialogInterface.OnClickListener) null).show();
        alertDialogShow.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda66
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showEditBookmark$0(editText2, bookmark, editText, alertDialogShow, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showEditBookmark$0(EditText editText, BookmarkStore.Bookmark bookmark, EditText editText2, AlertDialog alertDialog, View view) {
        String strBookmarkAddress = NavigationRules.bookmarkAddress(editText.getText().toString());
        if (strBookmarkAddress == null) {
            editText.setError(getString(R.string.bookmark_invalid));
        } else if (!this.bookmarks.update(bookmark.url(), editText2.getText().toString(), strBookmarkAddress)) {
            editText.setError(getString(R.string.bookmark_duplicate));
        } else {
            alertDialog.dismiss();
            renderBookmarks();
        }
    }

    private boolean onBookmarkDrag(View view, String str, DragEvent dragEvent) {
        Object localState = dragEvent.getLocalState();
        if (!(localState instanceof String)) {
            return false;
        }
        String str2 = (String) localState;
        int action = dragEvent.getAction();
        if (action == 2) {
            ScrollView scrollView = (ScrollView) findViewById(R.id.phone_screen_heading);
            int[] iArr = new int[2];
            int[] iArr2 = new int[2];
            view.getLocationOnScreen(iArr);
            scrollView.getLocationOnScreen(iArr2);
            int y = iArr[1] + ((int) dragEvent.getY());
            if (y > (iArr2[1] + scrollView.getHeight()) - dp(56)) {
                scrollView.scrollBy(0, dp(18));
            } else if (y < iArr2[1] + dp(56)) {
                scrollView.scrollBy(0, -dp(18));
            }
            return true;
        }
        if (action == 3) {
            if (this.bookmarks.move(str2, str, dragEvent.getY() >= ((float) view.getHeight()) / 2.0f)) {
                renderBookmarks();
            }
            return true;
        }
        if (action != 4) {
            if (action == 5) {
                if (!str2.equals(str)) {
                    view.setAlpha(0.55f);
                }
                return true;
            }
            if (action != 6) {
                return true;
            }
        }
        view.setAlpha(1.0f);
        return true;
    }

    private int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        if ("android.intent.action.MAIN".equals(intent.getAction()) && !intent.getBooleanExtra(EXTRA_SHOW_PLAYER, false) && !intent.getBooleanExtra(EXTRA_REQUEST_VOICE_PERMISSION, false)) {
            if (getPreferences(0).getBoolean("resume_live_player", false)) {
                openLiveScreen();
                return;
            } else {
                showScreen();
                return;
            }
        }
        handlePhoneLaunch(intent);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.core.app.ComponentActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        PlayerScreen playerScreen;
        if (this.currentPage == 1 && (playerScreen = this.screen) != null && playerScreen.handleMediaKey(keyEvent)) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (redirectForAccessIfNeeded()) {
            return;
        }
        this.resumed = true;
        updateGreeting();
        IntentFilter intentFilter = new IntentFilter("android.intent.action.TIME_TICK");
        intentFilter.addAction("android.intent.action.TIME_SET");
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        registerReceiver(this.clockReceiver, intentFilter);
        if (!this.automaticUpdateChecked) {
            this.automaticUpdateChecked = true;
            checkForUpdate(false);
        } else {
            this.appUpdateManager.getAppUpdateInfo().addOnSuccessListener(new OnSuccessListener() { // from class: com.otonoj1301.ytcar.MainActivity$$ExternalSyntheticLambda0
                @Override // com.google.android.gms.tasks.OnSuccessListener
                public final void onSuccess(Object obj) {
                    this.f$0.lambda$onResume$0((AppUpdateInfo) obj);
                }
            });
        }
        if (this.currentPage == 1 && this.screen != null && findViewById(R.id.phone_player_container).getVisibility() == 0) {
            this.screen.resume();
        }
        if (this.currentPage == 2) {
            updatePermissions();
        }
        if (this.currentPage == 1) {
            renderBookmarks();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onResume$0(AppUpdateInfo appUpdateInfo) {
        if (appUpdateInfo.installStatus() == 11 || appUpdateInfo.updateAvailability() == 3) {
            handleUpdateInfo(appUpdateInfo, false);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        verifyCurrentActivation();
    }

    private /* synthetic */ void lambda$verifyCurrentActivation$0(AccountStore accountStore, AccountStore.Session session, ActivationClient.Result result) {
        int i;
        this.activationCheckInProgress = false;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (result.status() == ActivationClient.Status.AUTHORIZED) {
            accountStore.saveActivation(session.email(), DeviceIdentity.get(this), result.remainingActivations());
            return;
        }
        if (result.status() == ActivationClient.Status.ACCOUNT_NOT_FOUND || result.status() == ActivationClient.Status.REJECTED || result.status() == ActivationClient.Status.LIMIT_REACHED) {
            accountStore.invalidate();
        }
        int i2 = AnonymousClass7.$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[result.status().ordinal()];
        if (i2 == 1) {
            i = R.string.account_activation_limit_reached;
        } else if (i2 == 2 || i2 == 3) {
            i = R.string.account_not_found;
        } else {
            i = R.string.account_network_error;
        }
        Toast.makeText(this, i, 1).show();
        startActivity(new Intent(this, (Class<?>) AccountActivity.class).addFlags(268468224));
        finish();
    }

    /* JADX INFO: renamed from: com.otonoj1301.ytcar.MainActivity$7, reason: invalid class name */
    static /* synthetic */ class AnonymousClass7 {
        static final /* synthetic */ int[] $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status;

        static {
            int[] iArr = new int[ActivationClient.Status.values().length];
            $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status = iArr;
            try {
                iArr[ActivationClient.Status.LIMIT_REACHED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[ActivationClient.Status.ACCOUNT_NOT_FOUND.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[ActivationClient.Status.REJECTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        PlayerScreen playerScreen;
        if (this.resumed) {
            unregisterReceiver(this.clockReceiver);
        }
        this.resumed = false;
        if (this.currentPage == 1 && (playerScreen = this.screen) != null) {
            playerScreen.pause();
        }
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        ActivationClient activationClient = this.activationClient;
        if (activationClient != null) {
            activationClient.close();
        }
        AppUpdateManager appUpdateManager = this.appUpdateManager;
        if (appUpdateManager != null) {
            appUpdateManager.unregisterListener(this.updateStateListener);
        }
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.destroy();
        }
        super.onDestroy();
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public Window window() {
        return getWindow();
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public EditText createEditor() {
        return new EditText(this);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void startInput(EditText editText) {
        editText.requestFocus();
        ((InputMethodManager) getSystemService("input_method")).showSoftInput(editText, 1);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void stopInput() {
        PlayerScreen playerScreen = this.screen;
        ((InputMethodManager) getSystemService("input_method")).hideSoftInputFromWindow((playerScreen == null ? findViewById(R.id.phone_root) : playerScreen.view()).getWindowToken(), 0);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void onFullViewChanged(boolean z) {
        boolean z2 = findViewById(R.id.phone_player_container).getVisibility() == 0;
        findViewById(R.id.phone_top_bar).setVisibility((z || z2) ? 8 : 0);
        findViewById(R.id.phone_tabs).setVisibility(z ? 8 : 0);
        findViewById(R.id.phone_screen_heading).setVisibility((z || z2) ? 8 : 0);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void requestVoicePermission(Runnable runnable) {
        if (hasPermission("android.permission.RECORD_AUDIO")) {
            runnable.run();
        } else {
            this.permissionGranted = runnable;
            requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, 21);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 21) {
            Runnable runnable = this.permissionGranted;
            this.permissionGranted = null;
            if (iArr.length > 0 && iArr[0] == 0 && runnable != null) {
                runnable.run();
            } else {
                Toast.makeText(this, R.string.mic_permission, 1).show();
            }
        }
        if (i == 21) {
            updatePermissions();
        }
    }
}
