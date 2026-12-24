package com.otonoj1301.ytcar.core;

import java.text.Normalizer;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class VoiceCommandParser {
    private static final String NUMBER_WORD = "(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)";
    private static final Pattern TIME = Pattern.compile("(\\d+)\\s*(gio|hour|phut|minute|giay|second)?");
    private static final Pattern SPOKEN_TIME = Pattern.compile("((?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)(?:\\s+(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le))*)\\s*(gio|phut|giay|hours?|minutes?|seconds?)\\b");
    private static final Pattern QUANTITY = Pattern.compile("\\b(?:\\d+|khong|mot|hai|ba|bon|tu|nam|lam|sau|bay|tam|chin|muoi|tram|nghin|linh|le)\\b");

    private VoiceCommandParser() {
    }

    public static VoiceCommand parse(String str) {
        String strTrim = str == null ? "" : Normalizer.normalize(str, Normalizer.Form.NFC).trim();
        String strNormalize = normalize(strTrim);
        if (strNormalize.isEmpty() || strNormalize.matches("(?:mo |bat )?(?:youtube|you tube|ytcar|yt car|ung dung)(?: len)?")) {
            return VoiceCommand.of(VoiceCommand.Type.OPEN_YOUTUBE);
        }
        if (strNormalize.matches("(?:tam dung|dung|dung lai|pause)(?: video| nhac)?")) {
            return VoiceCommand.of(VoiceCommand.Type.PAUSE);
        }
        if (strNormalize.matches("(?:phat|phat tiep|tiep tuc|play|resume)(?: video| nhac)?")) {
            return VoiceCommand.of(VoiceCommand.Type.PLAY);
        }
        if (strNormalize.matches("(?:quay lai|tro lai|back)")) {
            return VoiceCommand.of(VoiceCommand.Type.BACK);
        }
        if (strNormalize.matches("(?:toan man hinh|full screen|fullscreen)")) {
            return VoiceCommand.of(VoiceCommand.Type.FULLSCREEN);
        }
        if (strNormalize.matches("(?:mo |bat )?instagram(?: reels?)?(?: len)?")) {
            return new VoiceCommand(VoiceCommand.Type.OPEN_WEB, NavigationRules.INSTAGRAM_REELS, 0L);
        }
        if (strNormalize.matches("(?:mo )?(?:web|trinh duyet)")) {
            return new VoiceCommand(VoiceCommand.Type.OPEN_WEB, NavigationRules.WEB_HOME, 0L);
        }
        if (strNormalize.startsWith("mo web ") || strNormalize.startsWith("mo trang ")) {
            return new VoiceCommand(VoiceCommand.Type.OPEN_WEB, afterWords(strTrim, 2), 0L);
        }
        int i = 1;
        if (strNormalize.matches("^(?:tua|lui|seek|rewind|tien)\\b.*")) {
            long jDuration = duration(strNormalize);
            if (jDuration == 0 && !QUANTITY.matcher(strNormalize).find()) {
                jDuration = 10;
            }
            boolean zMatches = strNormalize.matches(".*\\b(?:toi|den|to)\\b.*");
            boolean z = strNormalize.startsWith("lui") || strNormalize.startsWith("rewind") || strNormalize.contains("tua lui");
            VoiceCommand.Type type = zMatches ? VoiceCommand.Type.SEEK_ABSOLUTE : VoiceCommand.Type.SEEK_RELATIVE;
            long j = jDuration * 1000;
            if (z && !zMatches) {
                i = -1;
            }
            return new VoiceCommand(type, "", j * ((long) i));
        }
        Matcher matcher = Pattern.compile("^(?:tim|tim kiem|phat|mo youtube|youtube|search)(?: tren youtube)?\\s+(.+)$").matcher(strNormalize);
        if (matcher.matches()) {
            return new VoiceCommand(VoiceCommand.Type.SEARCH_YOUTUBE, afterWords(strTrim, strNormalize.substring(0, matcher.start(1)).trim().split("\\s+").length), 0L);
        }
        return new VoiceCommand(VoiceCommand.Type.SEARCH_YOUTUBE, strTrim, 0L);
    }

    private static String afterWords(String str, int i) {
        Matcher matcher = Pattern.compile("\\S+\\s*").matcher(str);
        int iEnd = 0;
        for (int i2 = 0; i2 < i && matcher.find(); i2++) {
            iEnd = matcher.end();
        }
        return str.substring(iEnd).trim();
    }

    private static long duration(String str) {
        long jMin;
        long j;
        long j2;
        Matcher matcher = SPOKEN_TIME.matcher(str);
        long jMin2 = 0;
        while (matcher.find()) {
            long jSpokenNumber = spokenNumber(matcher.group(1));
            String strGroup = matcher.group(2);
            if (strGroup.equals("gio") || strGroup.startsWith("hour")) {
                j2 = 3600;
            } else {
                j2 = (strGroup.equals("phut") || strGroup.startsWith("minute")) ? 60L : 1L;
            }
            jMin2 = Math.min(86400L, jMin2 + (jSpokenNumber * j2));
        }
        Matcher matcher2 = TIME.matcher(matcher.replaceAll(" "));
        while (matcher2.find()) {
            try {
                jMin = Math.min(86400L, Long.parseLong(matcher2.group(1)));
            } catch (NumberFormatException unused) {
                jMin = 86400;
            }
            String strGroup2 = matcher2.group(2);
            if ("gio".equals(strGroup2) || "hour".equals(strGroup2)) {
                j = 3600;
            } else {
                j = ("phut".equals(strGroup2) || "minute".equals(strGroup2)) ? 60L : 1L;
            }
            jMin2 = Math.min(86400L, jMin2 + (jMin * j));
        }
        return jMin2;
    }

    private static long spokenNumber(String str) {
        long jMax;
        long j;
        long jMax2 = 0;
        long j2 = 0;
        long j3 = 0;
        for (String str2 : str.split("\\s+")) {
            if (!str2.equals("linh") && !str2.equals("le")) {
                long jMin = 1;
                if (str2.equals("muoi")) {
                    jMax = Math.max(j3, 1L);
                    j = 10;
                } else if (str2.equals("tram")) {
                    jMax = Math.max(j3, 1L);
                    j = 100;
                } else {
                    if (str2.equals("nghin")) {
                        jMax2 += Math.max(j2 + j3, 1L) * 1000;
                        j2 = 0;
                    } else {
                        str2.hashCode();
                        switch (str2) {
                            case "ba":
                                jMin = 3;
                                break;
                            case "tu":
                            case "bon":
                                jMin = 4;
                                break;
                            case "bay":
                                jMin = 7;
                                break;
                            case "hai":
                                jMin = 2;
                                break;
                            case "lam":
                            case "nam":
                                jMin = 5;
                                break;
                            case "mot":
                                break;
                            case "sau":
                                jMin = 6;
                                break;
                            case "tam":
                                jMin = 8;
                                break;
                            case "chin":
                                jMin = 9;
                                break;
                            case "khong":
                                break;
                            default:
                                try {
                                    jMin = Math.min(86400L, Long.parseLong(str2));
                                    break;
                                } catch (NumberFormatException unused) {
                                    j3 = 86400;
                                    break;
                                }
                                break;
                        }
                        j3 = jMin;
                    }
                    j3 = 0;
                    continue;
                }
                j2 += jMax * j;
                j3 = 0;
                continue;
            }
        }
        return Math.min(86400L, jMax2 + j2 + j3);
    }

    static String normalize(String str) {
        return Normalizer.normalize(str, Normalizer.Form.NFD).replaceAll("\\p{M}", "").replace((char) 273, 'd').replace((char) 272, 'D').toLowerCase(Locale.ROOT).replaceAll("[,.!?]", " ").replaceAll("\\s+", " ").trim();
    }
}
