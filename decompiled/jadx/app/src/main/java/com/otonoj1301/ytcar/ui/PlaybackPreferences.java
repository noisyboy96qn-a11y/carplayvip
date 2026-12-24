package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.content.SharedPreferences;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import kotlinx.coroutines.DebugKt;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackPreferences {
    public static final String FILE = "playback_settings";
    public static final String FIRST_QR_IMAGE = "first_qr_image";
    public static final String VIDEO_QUALITY = "video_quality";
    public static final String DEFAULT_VIDEO_QUALITY = "hd720";
    private static final String[] VIDEO_QUALITIES = {DebugKt.DEBUG_PROPERTY_VALUE_AUTO, "medium", "large", DEFAULT_VIDEO_QUALITY, "hd1080", "hd1440", "hd2160"};

    private PlaybackPreferences() {
    }

    public static SharedPreferences store(Context context) {
        return context.getSharedPreferences(FILE, 0);
    }

    public static String videoQuality(Context context) {
        return normalize(store(context).getString(VIDEO_QUALITY, DEFAULT_VIDEO_QUALITY));
    }

    public static void setVideoQuality(Context context, String str) {
        store(context).edit().putString(VIDEO_QUALITY, normalize(str)).apply();
    }

    public static String firstQrImage(Context context) {
        return store(context).getString(FIRST_QR_IMAGE, null);
    }

    public static void setFirstQrImage(Context context, String str) {
        SharedPreferences.Editor editorEdit = store(context).edit();
        if (str == null || VoiceCommand$$ExternalSyntheticRecord0.m(str)) {
            editorEdit.remove(FIRST_QR_IMAGE);
        } else {
            editorEdit.putString(FIRST_QR_IMAGE, str);
        }
        editorEdit.apply();
    }

    public static int videoQualityIndex(Context context) {
        String strVideoQuality = videoQuality(context);
        int i = 0;
        while (true) {
            String[] strArr = VIDEO_QUALITIES;
            if (i >= strArr.length) {
                return 3;
            }
            if (strArr[i].equals(strVideoQuality)) {
                return i;
            }
            i++;
        }
    }

    public static String videoQualityAt(int i) {
        if (i < 0) {
            return DEFAULT_VIDEO_QUALITY;
        }
        String[] strArr = VIDEO_QUALITIES;
        return i < strArr.length ? strArr[i] : DEFAULT_VIDEO_QUALITY;
    }

    private static String normalize(String str) {
        if (str != null) {
            for (String str2 : VIDEO_QUALITIES) {
                if (str2.equals(str)) {
                    return str;
                }
            }
            return DEFAULT_VIDEO_QUALITY;
        }
        return DEFAULT_VIDEO_QUALITY;
    }
}
