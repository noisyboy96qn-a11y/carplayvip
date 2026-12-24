package com.google.android.apps.auto.sdk;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.IBinder;
import android.support.car.Car;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.FragmentManager;
import com.google.android.gms.car.CarInfoManager;
import com.google.android.gms.car.CarNotConnectedException;
import com.google.android.gms.car.CarNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public class CarActivity extends com.google.android.gms.car.e {
    private CarUiController d;
    private ad e;
    private SupportLibViewLoader f;
    private ViewGroup g;

    @Override // com.google.android.gms.car.c
    public View findViewById(int i) {
        return super.findViewById(i);
    }

    public CarUiController getCarUiController() {
        return this.d;
    }

    @Override // com.google.android.gms.car.c
    public Intent getIntent() {
        return super.getIntent();
    }

    @Override // com.google.android.gms.car.c
    public LayoutInflater getLayoutInflater() {
        return super.getLayoutInflater();
    }

    @Override // com.google.android.gms.car.e
    public FragmentManager getSupportFragmentManager() {
        return super.getSupportFragmentManager();
    }

    @Override // com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onAccessibilityScanRequested(IBinder iBinder) {
        this.d.a(iBinder);
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c
    public void onBackPressed() {
        super.onBackPressed();
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        String strValueOf = String.valueOf(configuration);
        StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 23);
        sb.append("onConfigurationChanged ");
        sb.append(strValueOf);
        Log.d("CSL.CarActivity", sb.toString());
        getResources().getConfiguration().updateFrom(configuration);
        this.d.a(getResources().getConfiguration());
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onCreate(Bundle bundle) {
        CarInfoManager.CarInfo carInfoLoadCarInfo;
        super.onCreate(bundle);
        this.e = new ad(getBaseContext());
        this.f = new SupportLibViewLoader();
        try {
            carInfoLoadCarInfo = ((CarInfoManager) a(Car.INFO_SERVICE)).loadCarInfo();
        } catch (CarNotConnectedException | CarNotSupportedException e) {
            Log.w("CSL.CarActivity", "Unable to get car info", e);
            carInfoLoadCarInfo = null;
        }
        CarUiController carUiController = new CarUiController(this.e, a(), this.f, carInfoLoadCarInfo);
        this.d = carUiController;
        super.setContentView(carUiController.d());
        this.g = (ViewGroup) findViewById(this.d.c());
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, android.view.LayoutInflater.Factory
    public View onCreateView(String str, Context context, AttributeSet attributeSet) {
        View viewOnCreateView = this.f.onCreateView(str, context, attributeSet);
        return viewOnCreateView != null ? viewOnCreateView : super.onCreateView(str, context, attributeSet);
    }

    @Override // com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onRestoreInstanceState(Bundle bundle) {
        Bundle bundle2 = bundle.getBundle("android:viewHierarchyState");
        if (bundle2 != null) {
            bundle2.setClassLoader(this.e.a().getClassLoader());
        }
        super.onRestoreInstanceState(bundle);
        this.d.a(bundle);
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        this.d.b(bundle);
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onStart() {
        super.onStart();
        this.d.a();
    }

    @Override // com.google.android.gms.car.e, com.google.android.gms.car.c, com.google.android.gms.car.CarActivityHost.HostedCarActivity
    public void onStop() {
        super.onStop();
        this.d.b();
    }

    @Override // com.google.android.gms.car.c
    public void setContentView(int i) {
        this.g.removeAllViews();
        getLayoutInflater().inflate(i, this.g, true);
    }

    @Override // com.google.android.gms.car.c
    public void setContentView(View view) {
        this.g.removeAllViews();
        this.g.addView(view);
    }

    @Override // com.google.android.gms.car.c
    public void setIgnoreConfigChanges(int i) {
        super.setIgnoreConfigChanges(i);
    }

    @Override // com.google.android.gms.car.c
    public void setIntent(Intent intent) {
        super.setIntent(intent);
    }

    public void startCarActivity(Intent intent) {
        intent.putExtra("android.intent.extra.PACKAGE_NAME", getBaseContext().getPackageName());
        this.d.a(intent);
    }
}
