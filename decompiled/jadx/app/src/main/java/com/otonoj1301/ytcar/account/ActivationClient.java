package com.otonoj1301.ytcar.account;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.android.tools.r8.RecordTag;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class ActivationClient {
    public static final String DEBUG_ACTIVE_EMAIL = "active@ytcar.test";
    public static final String DEBUG_LIMIT_REACHED_EMAIL = "hetluot@ytcar.test";
    private static final int TIMEOUT_MILLIS = 10000;
    private final Context context;
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());

    public interface Callback {
        void onResult(Result result);
    }

    public enum Status {
        AUTHORIZED,
        LIMIT_REACHED,
        ACCOUNT_NOT_FOUND,
        REJECTED,
        NETWORK_ERROR,
        NOT_CONFIGURED
    }

    public ActivationClient(Context context) {
        this.context = context.getApplicationContext();
    }

    public void verify(final String str, final Callback callback) {
        final Result resultDebugResult = debugResult(str);
        if (resultDebugResult != null) {
            this.main.post(new Runnable() { // from class: com.otonoj1301.ytcar.account.ActivationClient$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    callback.onResult(resultDebugResult);
                }
            });
        } else {
            this.executor.execute(new Runnable() { // from class: com.otonoj1301.ytcar.account.ActivationClient$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$verify$1(str, callback);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$verify$1(String str, final Callback callback) {
        final Result result;
        try {
            result = request(str, DeviceIdentity.get(this.context));
        } catch (Exception unused) {
            result = new Result(Status.NETWORK_ERROR, 0, false);
        }
        this.main.post(new Runnable() { // from class: com.otonoj1301.ytcar.account.ActivationClient$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                callback.onResult(result);
            }
        });
    }

    private Result debugResult(String str) {
        if ((this.context.getApplicationInfo().flags & 2) == 0) {
            return null;
        }
        String strNormalizeEmail = AccountStore.normalizeEmail(str);
        if (DEBUG_ACTIVE_EMAIL.equals(strNormalizeEmail)) {
            return new Result(Status.AUTHORIZED, 1, true);
        }
        if (DEBUG_LIMIT_REACHED_EMAIL.equals(strNormalizeEmail)) {
            return new Result(Status.LIMIT_REACHED, 0, false);
        }
        return null;
    }

    Result request(String str, String str2) throws Exception {
        String strTrim = this.context.getString(R.string.activation_api_base_url).trim();
        if (strTrim.isEmpty()) {
            return new Result(Status.NOT_CONFIGURED, 0, false);
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(strTrim.replaceAll("/+$", "") + "/api/v1/activations/verify").openConnection();
        httpURLConnection.setRequestMethod("POST");
        httpURLConnection.setConnectTimeout(TIMEOUT_MILLIS);
        httpURLConnection.setReadTimeout(TIMEOUT_MILLIS);
        httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setDoOutput(true);
        JSONObject jSONObjectPut = new JSONObject().put("email", AccountStore.normalizeEmail(str)).put("deviceId", str2);
        OutputStream outputStream = httpURLConnection.getOutputStream();
        try {
            outputStream.write(jSONObjectPut.toString().getBytes(StandardCharsets.UTF_8));
            if (outputStream != null) {
                outputStream.close();
            }
            int responseCode = httpURLConnection.getResponseCode();
            JSONObject json = readJson(responseCode >= 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream());
            httpURLConnection.disconnect();
            if (responseCode == 200 && json.optBoolean("authorized")) {
                return new Result(Status.AUTHORIZED, Math.max(0, json.optInt("remainingActivations", 0)), json.optBoolean("existingDevice", false));
            }
            String strOptString = json.optString("reason");
            if (responseCode == 409 || "activation_limit_reached".equals(strOptString)) {
                return new Result(Status.LIMIT_REACHED, 0, false);
            }
            if (responseCode == 404 || "account_not_found".equals(strOptString)) {
                return new Result(Status.ACCOUNT_NOT_FOUND, 0, false);
            }
            if (responseCode >= 400 && responseCode < 500) {
                return new Result(Status.REJECTED, 0, false);
            }
            return new Result(Status.NETWORK_ERROR, 0, false);
        } catch (Throwable th) {
            if (outputStream != null) {
                try {
                    outputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static JSONObject readJson(InputStream inputStream) throws Exception {
        if (inputStream == null) {
            return new JSONObject();
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb.append(line);
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        bufferedReader.close();
        return sb.length() == 0 ? new JSONObject() : new JSONObject(sb.toString());
    }

    public void close() {
        this.executor.shutdownNow();
    }

    public static final class Result extends RecordTag {
        private final boolean existingDevice;
        private final int remainingActivations;
        private final Status status;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Result)) {
                return false;
            }
            Result result = (Result) obj;
            return this.existingDevice == result.existingDevice && this.remainingActivations == result.remainingActivations && Objects.equals(this.status, result.status);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.status, Integer.valueOf(this.remainingActivations), Boolean.valueOf(this.existingDevice)};
        }

        public Result(Status status, int remainingActivations, boolean existingDevice) {
            this.status = status;
            this.remainingActivations = remainingActivations;
            this.existingDevice = existingDevice;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public boolean existingDevice() {
            return this.existingDevice;
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m(this.existingDevice, this.remainingActivations, this.status);
        }

        public int remainingActivations() {
            return this.remainingActivations;
        }

        public Status status() {
            return this.status;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Result.class, "status;remainingActivations;existingDevice");
        }
    }
}
