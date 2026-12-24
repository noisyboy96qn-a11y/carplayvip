package com.otonoj1301.ytcar.core;

import java.net.URI;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;

/* JADX INFO: loaded from: classes.dex */
public final class ArtworkSource {
    private ArtworkSource() {
    }

    public static String resolve(String str, String str2) {
        String strDecode;
        if (!NavigationRules.isHttps(str)) {
            return null;
        }
        URI uriCreate = URI.create(str);
        if (NavigationRules.isYoutube(str)) {
            int i = 0;
            if ("youtu.be".equalsIgnoreCase(uriCreate.getHost()) && uriCreate.getPath().length() > 1) {
                strDecode = uriCreate.getPath().substring(1).split("/")[0];
            } else if (uriCreate.getPath().startsWith("/shorts/") || uriCreate.getPath().startsWith("/embed/")) {
                strDecode = uriCreate.getPath().split("/", 4)[2];
            } else {
                if (uriCreate.getRawQuery() == null) {
                    strDecode = null;
                    break;
                }
                String[] strArrSplit = uriCreate.getRawQuery().split("&");
                int length = strArrSplit.length;
                while (true) {
                    if (i < length) {
                        String str3 = strArrSplit[i];
                        if (str3.startsWith("v=")) {
                            try {
                                strDecode = URLDecoder.decode(str3.substring(2), StandardCharsets.UTF_8.name());
                                break;
                            } catch (Exception unused) {
                                strDecode = null;
                                break;
                            }
                        }
                        i++;
                    }
                    strDecode = null;
                    break;
                }
            }
            if (strDecode != null && strDecode.matches("[A-Za-z0-9_-]{11}")) {
                return "https://i.ytimg.com/vi/" + strDecode + "/hqdefault.jpg";
            }
        }
        if (str2 == null || str2.length() > 8192 || !NavigationRules.isHttps(str2)) {
            return null;
        }
        return str2;
    }
}
