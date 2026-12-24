package com.otonoj1301.ytcar.core;

import androidx.webkit.ProxyConfig;
import java.io.UnsupportedEncodingException;
import java.net.URI;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class NavigationRules {
    public static final String FACEBOOK_REELS = "https://www.facebook.com/reel/";
    public static final String INSTAGRAM_REELS = "https://www.instagram.com/reels/";
    public static final String TV360 = "https://tv360.vn/tv/vtv1-hd?ch=2";
    public static final String VTVGO = "https://www.vtvgo.vn/channel/1";
    public static final String WEB_HOME = "https://www.google.com/";
    public static final String YOUTUBE = "https://m.youtube.com/";

    private NavigationRules() {
    }

    public static boolean isHttps(String str) {
        try {
            URI uriCreate = URI.create(str);
            return ProxyConfig.MATCH_HTTPS.equalsIgnoreCase(uriCreate.getScheme()) && uriCreate.getHost() != null && uriCreate.getUserInfo() == null;
        } catch (IllegalArgumentException unused) {
        }
    }

    public static boolean isYoutube(String str) {
        if (!isHttps(str)) {
            return false;
        }
        String lowerCase = URI.create(str).getHost().toLowerCase(Locale.ROOT);
        return lowerCase.equals("youtube.com") || lowerCase.endsWith(".youtube.com") || lowerCase.equals("youtu.be");
    }

    public static boolean isVtvgo(String str) {
        if (!isHttps(str)) {
            return false;
        }
        String lowerCase = URI.create(str).getHost().toLowerCase(Locale.ROOT);
        return lowerCase.equals("vtvgo.vn") || lowerCase.endsWith(".vtvgo.vn");
    }

    public static boolean isFacebook(String str) {
        if (str == null || !isHttps(str)) {
            return false;
        }
        String lowerCase = URI.create(str).getHost().toLowerCase(Locale.ROOT);
        return lowerCase.equals("facebook.com") || lowerCase.endsWith(".facebook.com");
    }

    public static boolean isFacebookReel(String str) {
        return isFacebook(str) && URI.create(str).getPath().matches("(?i)^/reels?(?:/.*)?$");
    }

    public static boolean isTv360(String str) {
        if (!isHttps(str)) {
            return false;
        }
        String lowerCase = URI.create(str).getHost().toLowerCase(Locale.ROOT);
        return lowerCase.equals("tv360.vn") || lowerCase.endsWith(".tv360.vn");
    }

    public static boolean sameOrigin(String str, String str2) {
        if (isHttps(str) && isHttps(str2)) {
            URI uriCreate = URI.create(str);
            URI uriCreate2 = URI.create(str2);
            if (uriCreate.getHost().equalsIgnoreCase(uriCreate2.getHost()) && port(uriCreate) == port(uriCreate2)) {
                return true;
            }
        }
        return false;
    }

    public static String bookmarkAddress(String str) {
        if (str != null && !VoiceCommand$$ExternalSyntheticRecord0.m(str)) {
            String strTrim = str.trim();
            if (!strTrim.matches("(?i)^https://.*")) {
                if (strTrim.matches("(?i)^[a-z][a-z0-9+.-]*:.*")) {
                    return null;
                }
                strTrim = "https://" + strTrim;
            }
            if (isHttps(strTrim)) {
                return strTrim;
            }
        }
        return null;
    }

    private static int port(URI uri) {
        if (uri.getPort() == -1) {
            return 443;
        }
        return uri.getPort();
    }

    public static String youtubeSearch(String str) {
        String strTrim = str == null ? "" : str.trim();
        if (strTrim.isEmpty()) {
            return YOUTUBE;
        }
        return "https://m.youtube.com/results?search_query=" + encode(strTrim);
    }

    public static String address(String str, boolean z) {
        String strTrim = str == null ? "" : str.trim();
        if (strTrim.isEmpty()) {
            return z ? YOUTUBE : WEB_HOME;
        }
        if (isHttps(strTrim)) {
            return strTrim;
        }
        if (strTrim.matches("(?i)^[a-z][a-z0-9+.-]*:.*")) {
            throw new IllegalArgumentException("Chỉ hỗ trợ địa chỉ HTTPS.");
        }
        if (!strTrim.contains(" ") && strTrim.matches("(?i)^[a-z0-9-]+(?:\\.[a-z0-9-]+)+(?:[:/].*)?$")) {
            String str2 = "https://" + strTrim;
            if (isHttps(str2)) {
                return str2;
            }
        }
        if (z) {
            return youtubeSearch(strTrim);
        }
        return "https://www.google.com/search?q=" + encode(strTrim);
    }

    private static String encode(String str) {
        try {
            return URLEncoder.encode(str, StandardCharsets.UTF_8.name());
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }
}
