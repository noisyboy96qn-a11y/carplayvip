package com.otonoj1301.ytcar.account;

import android.content.Context;
import android.provider.Settings;
import androidx.core.os.EnvironmentCompat;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceIdentity {
    private DeviceIdentity() {
    }

    public static String get(Context context) {
        String string = Settings.Secure.getString(context.getContentResolver(), "android_id");
        if (string == null || VoiceCommand$$ExternalSyntheticRecord0.m(string)) {
            string = EnvironmentCompat.MEDIA_UNKNOWN;
        }
        return sha256(context.getPackageName() + ":" + string);
    }

    static String sha256(String str) {
        try {
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
            for (byte b : bArrDigest) {
                sb.append(String.format("%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }
}
