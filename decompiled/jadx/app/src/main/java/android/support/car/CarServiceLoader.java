package android.support.car;

import android.content.Context;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public abstract class CarServiceLoader {
    private final CarConnectionCallbackProxy mCallback;
    private final Context mContext;
    private final Handler mEventHandler;

    public static abstract class CarConnectionCallbackProxy {
        public abstract void onConnected();

        public abstract void onDisconnected();
    }

    public CarServiceLoader(Context context, CarConnectionCallbackProxy carConnectionCallbackProxy, Handler handler) {
        this.mContext = context;
        this.mCallback = carConnectionCallbackProxy;
        this.mEventHandler = handler;
    }

    public abstract void connect() throws IllegalStateException;

    public abstract void disconnect();

    public abstract int getCarConnectionType() throws CarNotConnectedException;

    public abstract Object getCarManager(String str) throws CarNotConnectedException;

    protected CarConnectionCallbackProxy getConnectionCallback() {
        return this.mCallback;
    }

    protected Context getContext() {
        return this.mContext;
    }

    protected Handler getEventHandler() {
        return this.mEventHandler;
    }

    public abstract boolean isConnected();
}
