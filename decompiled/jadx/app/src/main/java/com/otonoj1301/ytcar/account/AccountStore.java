package com.otonoj1301.ytcar.account;

import android.content.Context;
import android.content.SharedPreferences;
import com.android.tools.r8.RecordTag;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class AccountStore {
    private static final String PREFERENCES = "ytcar_account";
    private final SharedPreferences preferences;

    public boolean hasExpiredAccess() {
        return false;
    }

    public AccountStore(Context context) {
        this.preferences = context.getSharedPreferences(PREFERENCES, 0);
    }

    public boolean saveActivation(String str, String str2, int i) {
        return this.preferences.edit().putString("email", normalizeEmail(str)).putString("device_id", str2).putInt("remaining_activations", Math.max(0, i)).putBoolean("authorized", true).commit();
    }

    public boolean hasSession() {
        return (!this.preferences.getBoolean("authorized", false) || VoiceCommand$$ExternalSyntheticRecord0.m(this.preferences.getString("email", "")) || VoiceCommand$$ExternalSyntheticRecord0.m(this.preferences.getString("device_id", ""))) ? false : true;
    }

    public boolean hasActiveAccess() {
        return hasSession();
    }

    public Session session() {
        if (hasSession()) {
            return new Session(this.preferences.getString("email", ""), this.preferences.getString("device_id", ""), this.preferences.getInt("remaining_activations", 0));
        }
        return null;
    }

    public void invalidate() {
        this.preferences.edit().putBoolean("authorized", false).commit();
    }

    public String rememberedEmail() {
        return this.preferences.getString("email", "");
    }

    public void signOut() {
        invalidate();
    }

    public void clear() {
        this.preferences.edit().clear().commit();
    }

    public static String normalizeEmail(String str) {
        return str == null ? "" : str.trim().toLowerCase(Locale.ROOT);
    }

    public static final class Session extends RecordTag {
        private final String deviceId;
        private final String email;
        private final int remainingActivations;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Session)) {
                return false;
            }
            Session session = (Session) obj;
            return this.remainingActivations == session.remainingActivations && Objects.equals(this.email, session.email) && Objects.equals(this.deviceId, session.deviceId);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.email, this.deviceId, Integer.valueOf(this.remainingActivations)};
        }

        public Session(String email, String deviceId, int remainingActivations) {
            this.email = email;
            this.deviceId = deviceId;
            this.remainingActivations = remainingActivations;
        }

        public String deviceId() {
            return this.deviceId;
        }

        public String email() {
            return this.email;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m(this.remainingActivations, (Object) this.email, (Object) this.deviceId);
        }

        public int remainingActivations() {
            return this.remainingActivations;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Session.class, "email;deviceId;remainingActivations");
        }
    }
}
