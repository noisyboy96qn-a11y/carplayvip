package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.content.SharedPreferences;
import com.android.tools.r8.RecordTag;
import com.google.android.gms.common.internal.ImagesContract;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class ViewStateStore {
    private final String prefix;
    private final SharedPreferences prefs;

    public static final class Saved extends RecordTag {
        private final boolean fullView;
        private final boolean playing;
        private final long position;
        private final String url;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Saved)) {
                return false;
            }
            Saved saved = (Saved) obj;
            return this.fullView == saved.fullView && this.playing == saved.playing && this.position == saved.position && Objects.equals(this.url, saved.url);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.url, Long.valueOf(this.position), Boolean.valueOf(this.fullView), Boolean.valueOf(this.playing)};
        }

        public Saved(String url, long position, boolean fullView, boolean playing) {
            this.url = url;
            this.position = position;
            this.fullView = fullView;
            this.playing = playing;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public boolean fullView() {
            return this.fullView;
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m(this.fullView, this.playing, this.position, this.url);
        }

        public boolean playing() {
            return this.playing;
        }

        public long position() {
            return this.position;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Saved.class, "url;position;fullView;playing");
        }

        public String url() {
            return this.url;
        }
    }

    public ViewStateStore(Context context, boolean z) {
        this.prefs = context.getSharedPreferences("view_resume", 0);
        this.prefix = z ? "car_" : "phone_";
    }

    public Saved read() {
        String string = this.prefs.getString(this.prefix + ImagesContract.URL, NavigationRules.YOUTUBE);
        if (!NavigationRules.isHttps(string)) {
            return new Saved(NavigationRules.YOUTUBE, 0L, false, false);
        }
        return new Saved(string, Math.max(0L, this.prefs.getLong(this.prefix + "position", 0L)), this.prefs.getBoolean(this.prefix + "full_view", false), this.prefs.getBoolean(this.prefix + "playing", false));
    }

    public void write(String str, long j) {
        write(str, j, false, false);
    }

    public void write(String str, long j, boolean z, boolean z2) {
        if (NavigationRules.isHttps(str)) {
            this.prefs.edit().putString(this.prefix + ImagesContract.URL, str).putLong(this.prefix + "position", Math.max(0L, j)).putBoolean(this.prefix + "full_view", z).putBoolean(this.prefix + "playing", z2).apply();
        }
    }
}
