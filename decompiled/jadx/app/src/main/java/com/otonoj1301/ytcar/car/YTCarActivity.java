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
import com.otonoj1301.ytcar.core.TermsAcceptance;
import com.otonoj1301.ytcar.ui.PlayerScreen;
import com.otonoj1301.ytcar.ui.UiHost;

/* JADX INFO: loaded from: classes.dex */
public final class YTCarActivity extends CarActivity implements UiHost {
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
        if (!TermsAcceptance.accepted(this)) {
            Toast.makeText(this, R.string.phone_required, 1).show();
            super.onBackPressed();
        } else {
            startCarUi();
        }
    }


    /* JADX INFO: renamed from: com.otonoj1301.ytcar.car.YTCarActivity$2, reason: invalid class name */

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
