package com.otonoj1301.ytcar.car;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.Window;
import android.widget.EditText;
import android.widget.Toast;
import androidx.core.content.ContextCompat;
import com.google.android.apps.auto.sdk.CarActivity;
import com.otonoj1301.ytcar.MainActivity;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.account.AccountStore;
import com.otonoj1301.ytcar.account.ActivationClient;
import com.otonoj1301.ytcar.account.DeviceIdentity;
import com.otonoj1301.ytcar.core.TermsAcceptance;
import com.otonoj1301.ytcar.ui.PlayerScreen;
import com.otonoj1301.ytcar.ui.UiHost;

/* JADX INFO: loaded from: classes.dex */
public final class YTCarActivity extends CarActivity implements UiHost {
    private ActivationClient activations;
    private boolean destroyed;
    private boolean receiverRegistered;
    private PlayerScreen screen;
    private Runnable voicePermissionGranted;
    private final BroadcastReceiver voicePermissionReceiver = new BroadcastReceiver() { // from class: com.otonoj1301.ytcar.car.YTCarActivity.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("com.otonoj1301.ytcar.VOICE_PERMISSION_GRANTED".equals(intent.getAction())) {
                Runnable runnable = YTCarActivity.this.voicePermissionGranted;
                YTCarActivity.this.voicePermissionGranted = null;
                if (runnable == null || ContextCompat.checkSelfPermission(YTCarActivity.this, "android.permission.RECORD_AUDIO") != 0) {
                    return;
                }
                runnable.run();
            }
        }
    };

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public Context context() {
        return this;
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public boolean isCar() {
        return true;
    }

    @Override // com.google.android.apps.auto.sdk.CarActivity, com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onCreate(Bundle bundle) {
        setTheme(R.style.Theme_YTCar);
        super.onCreate(bundle);
        new AccountStore(this);
        if (!TermsAcceptance.accepted(this)) {
            Toast.makeText(this, R.string.phone_required, 1).show();
            super.onBackPressed();
        } else {
            startCarUi();
        }
    }

    private /* synthetic */ void lambda$onCreate$0(AccountStore accountStore, AccountStore.Session session, ActivationClient.Result result) {
        int i;
        if (this.destroyed) {
            return;
        }
        if (result.status() != ActivationClient.Status.AUTHORIZED) {
            accountStore.invalidate();
            int i2 = AnonymousClass2.$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[result.status().ordinal()];
            if (i2 == 1) {
                i = R.string.account_activation_limit_reached;
            } else if (i2 == 2 || i2 == 3) {
                i = R.string.account_not_found;
            } else {
                i = R.string.account_network_error;
            }
            Toast.makeText(this, i, 1).show();
            super.onBackPressed();
            return;
        }
        accountStore.saveActivation(session.email(), DeviceIdentity.get(this), result.remainingActivations());
        startCarUi();
    }

    /* JADX INFO: renamed from: com.otonoj1301.ytcar.car.YTCarActivity$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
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

    private void startCarUi() {
        setIgnoreConfigChanges(-1);
        getCarUiController().getStatusBarController().hideAppHeader();
        getCarUiController().getMenuController().hideMenuButton();
        PlayerScreen playerScreen = new PlayerScreen(this);
        this.screen = playerScreen;
        setContentView(playerScreen.view());
        CarViewRouter.register(this);
        ContextCompat.registerReceiver(this, this.voicePermissionReceiver, new IntentFilter("com.otonoj1301.ytcar.VOICE_PERMISSION_GRANTED"), 4);
        this.receiverRegistered = true;
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onResume() {
        super.onResume();
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.resume();
        }
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onPause() {
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.pause();
        }
        super.onPause();
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onDestroy() {
        this.destroyed = true;
        ActivationClient activationClient = this.activations;
        if (activationClient != null) {
            activationClient.close();
        }
        CarViewRouter.unregister(this);
        if (this.receiverRegistered) {
            unregisterReceiver(this.voicePermissionReceiver);
        }
        PlayerScreen playerScreen = this.screen;
        if (playerScreen != null) {
            playerScreen.destroy();
        }
        super.onDestroy();
    }

    private void blockExpiredAccess() {
        Toast.makeText(this, R.string.account_access_denied_car, 1).show();
        super.onBackPressed();
    }

    @Override // com.google.android.apps.auto.sdk.CarActivity, com.google.android.gms.car.e, com.google.android.gms.car.c
    public void onBackPressed() {
        PlayerScreen playerScreen = this.screen;
        if (playerScreen == null || !playerScreen.back()) {
            super.onBackPressed();
        }
    }

    @Override // com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        PlayerScreen playerScreen;
        PlayerScreen playerScreen2 = this.screen;
        if (playerScreen2 != null && playerScreen2.handleMediaKey(keyEvent)) {
            return true;
        }
        if (i == 4 && (playerScreen = this.screen) != null && playerScreen.back()) {
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PlayerScreen playerScreen = this.screen;
        if (playerScreen == null || !playerScreen.handleMediaKey(keyEvent)) {
            return super.onKeyDown(i, keyEvent);
        }
        return true;
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public Window window() {
        return c();
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public EditText createEditor() {
        return new CarTextInput(this);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void startInput(EditText editText) {
        editText.requestFocus();
        a().startInput((CarTextInput) editText);
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void stopInput() {
        if (a().isInputActive()) {
            a().stopInput();
        }
    }

    @Override // com.otonoj1301.ytcar.ui.UiHost
    public void requestVoicePermission(Runnable runnable) {
        if (ContextCompat.checkSelfPermission(this, "android.permission.RECORD_AUDIO") == 0) {
            runnable.run();
            return;
        }
        this.voicePermissionGranted = runnable;
        Toast.makeText(this, R.string.mic_permission_request, 1).show();
        try {
            startActivity(new Intent(this, (Class<?>) MainActivity.class).putExtra("com.otonoj1301.ytcar.REQUEST_VOICE_PERMISSION", true).addFlags(805437440));
        } catch (RuntimeException unused) {
            this.voicePermissionGranted = null;
            Toast.makeText(this, R.string.mic_permission, 1).show();
        }
    }
}
