package com.google.android.gms.car;

/* JADX INFO: loaded from: classes.dex */
public interface CarApiConnection {

    public interface ApiConnectionCallback {
        void onConnected();

        void onConnectionFailed();

        void onConnectionSuspended();
    }

    void connect();

    void disconnect();

    CarApi getCarApi();
}
