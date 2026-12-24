package com.google.android.gms.car;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.IBinder;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import com.google.android.gms.car.input.InputManager;
import java.io.FileDescriptor;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public class c extends ContextWrapper implements LayoutInflater.Factory, CarActivityHost.HostedCarActivity {
    private CarActivityHost a;
    private boolean b;

    public c() {
        super(null);
    }

    public final InputManager a() {
        return this.a.getInputManager();
    }

    public final Object a(String str) throws CarNotSupportedException, CarNotConnectedException {
        return this.a.getCarManager(str);
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void attach(CarActivityHost carActivityHost) {
        if (Log.isLoggable("CAR.PROJECTION", 2)) {
            int i = getResources().getConfiguration().densityDpi;
            StringBuilder sb = new StringBuilder(24);
            sb.append("Context DPI: ");
            sb.append(i);
            Log.v("CAR.PROJECTION", sb.toString());
        }
        this.a = carActivityHost;
    }

    public final boolean b() {
        CarActivityHost carActivityHost = this.a;
        if (carActivityHost != null) {
            return carActivityHost.isFinishing();
        }
        return true;
    }

    public final Window c() {
        return this.a.getWindow();
    }

    public final Object d() {
        return this.a.getNonConfigurationInstance();
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
    }

    public View findViewById(int i) {
        return this.a.findViewById(i);
    }

    public Intent getIntent() {
        return this.a.getIntent();
    }

    public LayoutInflater getLayoutInflater() {
        return this.a.getLayoutInflater();
    }

    public void onAccessibilityScanRequested(IBinder iBinder) {
    }

    public void onBackPressed() {
        this.b = false;
    }

    public void onConfigurationChanged(Configuration configuration) {
    }

    public void onCreate(Bundle bundle) {
    }

    public View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return null;
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onDestroy() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onFrameRateChange(int i) {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        return false;
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public boolean onKeyLongPress(int i, KeyEvent keyEvent) {
        return false;
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i != 4) {
            return false;
        }
        this.b = true;
        onBackPressed();
        return this.b;
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onLowMemory() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onNewIntent(Intent intent) {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onPause() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onPostResume() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onPowerStateChange(int i) {
    }

    public void onRestoreInstanceState(Bundle bundle) {
        this.a.onRestoreInstanceState(bundle);
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onResume() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public Object onRetainNonConfigurationInstance() {
        return null;
    }

    public void onSaveInstanceState(Bundle bundle) {
        this.a.onSaveInstanceState(bundle);
    }

    public void onStart() {
    }

    public void onStop() {
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onWindowFocusChanged(boolean z, boolean z2) {
    }

    public void setContentView(int i) {
        this.a.setContentView(i);
    }

    public void setContentView(View view) {
        this.a.setContentView(view);
    }

    @Override // com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void setContext(Context context) {
        attachBaseContext(context);
    }

    @Deprecated
    public void setIgnoreConfigChanges(int i) {
        this.a.setIgnoreConfigChanges(i);
    }

    public void setIntent(Intent intent) {
        this.a.setIntent(intent);
    }
}
