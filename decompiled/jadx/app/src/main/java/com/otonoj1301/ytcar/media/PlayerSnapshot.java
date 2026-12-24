package com.otonoj1301.ytcar.media;

import com.android.tools.r8.RecordTag;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class PlayerSnapshot extends RecordTag {
    private final boolean available;
    private final long duration;
    private final boolean ended;
    private final boolean playing;
    private final long position;
    private final boolean seekable;
    private final float speed;
    private final String title;

    private /* synthetic */ boolean $record$equals(Object obj) {
        if (!(obj instanceof PlayerSnapshot)) {
            return false;
        }
        PlayerSnapshot playerSnapshot = (PlayerSnapshot) obj;
        return this.available == playerSnapshot.available && this.playing == playerSnapshot.playing && this.ended == playerSnapshot.ended && this.seekable == playerSnapshot.seekable && this.position == playerSnapshot.position && this.duration == playerSnapshot.duration && this.speed == playerSnapshot.speed && Objects.equals(this.title, playerSnapshot.title);
    }

    private /* synthetic */ Object[] $record$getFieldsAsObjects() {
        return new Object[]{Boolean.valueOf(this.available), Boolean.valueOf(this.playing), Boolean.valueOf(this.ended), Long.valueOf(this.position), Long.valueOf(this.duration), Float.valueOf(this.speed), this.title, Boolean.valueOf(this.seekable)};
    }

    public PlayerSnapshot(boolean available, boolean playing, boolean ended, long position, long duration, float speed, String title, boolean seekable) {
        this.available = available;
        this.playing = playing;
        this.ended = ended;
        this.position = position;
        this.duration = duration;
        this.speed = speed;
        this.title = title;
        this.seekable = seekable;
    }

    public boolean available() {
        return this.available;
    }

    public long duration() {
        return this.duration;
    }

    public boolean ended() {
        return this.ended;
    }

    public final boolean equals(Object obj) {
        return $record$equals(obj);
    }

    public final int hashCode() {
        return VoiceCommand$$ExternalSyntheticRecord0.m(this.available, this.playing, this.ended, this.seekable, this.position, this.duration, this.speed, this.title);
    }

    public boolean playing() {
        return this.playing;
    }

    public long position() {
        return this.position;
    }

    public boolean seekable() {
        return this.seekable;
    }

    public float speed() {
        return this.speed;
    }

    public String title() {
        return this.title;
    }

    public final String toString() {
        return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), PlayerSnapshot.class, "available;playing;ended;position;duration;speed;title;seekable");
    }

    public static PlayerSnapshot idle() {
        return new PlayerSnapshot(false, false, false, 0L, 0L, 1.0f, "YouTube", false);
    }

    public static PlayerSnapshot fromJson(JSONObject jSONObject) throws JSONException {
        long jBoundedMillis = boundedMillis(jSONObject.optDouble("duration", 0.0d));
        long jBoundedMillis2 = boundedMillis(jSONObject.optDouble("position", 0.0d));
        if (jBoundedMillis > 0) {
            jBoundedMillis2 = Math.min(jBoundedMillis2, jBoundedMillis);
        }
        long j = jBoundedMillis2;
        double d = 1.0d;
        double dOptDouble = jSONObject.optDouble("speed", 1.0d);
        if (Double.isFinite(dOptDouble) && dOptDouble > 0.0d && dOptDouble <= 16.0d) {
            d = dOptDouble;
        }
        String strOptString = jSONObject.optString("title", "YouTube");
        boolean z = false;
        if (strOptString.length() > 300) {
            strOptString = strOptString.substring(0, 300);
        }
        String str = strOptString;
        boolean zOptBoolean = jSONObject.optBoolean("available");
        boolean zOptBoolean2 = jSONObject.optBoolean("playing");
        boolean zOptBoolean3 = jSONObject.optBoolean("ended");
        float f = (float) d;
        if (jSONObject.optBoolean("seekable") && jBoundedMillis > 0) {
            z = true;
        }
        return new PlayerSnapshot(zOptBoolean, zOptBoolean2, zOptBoolean3, j, jBoundedMillis, f, str, z);
    }

    private static long boundedMillis(double d) {
        if (Double.isFinite(d)) {
            return (long) (Math.max(0.0d, Math.min(d, 604800.0d)) * 1000.0d);
        }
        return 0L;
    }
}
