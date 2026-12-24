package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.content.SharedPreferences;
import com.android.tools.r8.RecordTag;
import com.google.android.gms.common.internal.ImagesContract;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.Predicate;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class BookmarkStore {
    private static final String DEFAULTS_INITIALIZED = "defaults_initialized";
    public static final String DEFAULT_TV360 = "https://tv360.vn/tv/vtv1-hd?ch=2";
    public static final String DEFAULT_VTVGO = "https://www.vtvgo.vn/channel/1";
    private static final String FACEBOOK_INITIALIZED = "facebook_reels_initialized";
    private static final String INSTAGRAM_INITIALIZED = "instagram_initialized";
    private static final List<Bookmark> STREAMING_SITES = VoiceCommand$$ExternalSyntheticRecord0.m(new Object[]{new Bookmark("FPT Play", "https://fptplay.vn/"), new Bookmark("VieON", "https://vieon.vn/"), new Bookmark("iQIYI", "https://www.iq.com/?lang=vi_vn"), new Bookmark("WeTV", "https://wetv.vip/vi"), new Bookmark("Instagram Reels", NavigationRules.INSTAGRAM_REELS), new Bookmark("Facebook Reels", NavigationRules.FACEBOOK_REELS)});
    private static final String STREAMING_SITES_INITIALIZED = "streaming_sites_initialized";
    private final SharedPreferences prefs;

    public static final class Bookmark extends RecordTag {
        private final String title;
        private final String url;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Bookmark)) {
                return false;
            }
            Bookmark bookmark = (Bookmark) obj;
            return Objects.equals(this.title, bookmark.title) && Objects.equals(this.url, bookmark.url);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.title, this.url};
        }

        public Bookmark(String title, String url) {
            this.title = title;
            this.url = url;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m((Object) this.title, (Object) this.url);
        }

        public String title() {
            return this.title;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Bookmark.class, "title;url");
        }

        public String url() {
            return this.url;
        }
    }

    public BookmarkStore(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("bookmarks", 0);
        this.prefs = sharedPreferences;
        if (!sharedPreferences.getBoolean(DEFAULTS_INITIALIZED, false)) {
            if (read().isEmpty()) {
                restoreDefaults();
            } else {
                sharedPreferences.edit().putBoolean(DEFAULTS_INITIALIZED, true).apply();
            }
        }
        if (!sharedPreferences.getBoolean(STREAMING_SITES_INITIALIZED, false)) {
            List<Bookmark> list = read();
            appendStreamingSites(list);
            write(list);
            sharedPreferences.edit().putBoolean(STREAMING_SITES_INITIALIZED, true).apply();
        }
        if (!sharedPreferences.getBoolean(INSTAGRAM_INITIALIZED, false)) {
            List<Bookmark> list2 = read();
            if (list2.size() < 100 && list2.stream().noneMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda2
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((BookmarkStore.Bookmark) obj).url().equals(NavigationRules.INSTAGRAM_REELS);
                }
            })) {
                list2.add(new Bookmark("Instagram Reels", NavigationRules.INSTAGRAM_REELS));
                write(list2);
            }
            sharedPreferences.edit().putBoolean(INSTAGRAM_INITIALIZED, true).apply();
        }
        if (sharedPreferences.getBoolean(FACEBOOK_INITIALIZED, false)) {
            return;
        }
        List<Bookmark> list3 = read();
        if (list3.size() < 100 && list3.stream().noneMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((BookmarkStore.Bookmark) obj).url().equals(NavigationRules.FACEBOOK_REELS);
            }
        })) {
            list3.add(new Bookmark("Facebook Reels", NavigationRules.FACEBOOK_REELS));
            write(list3);
        }
        sharedPreferences.edit().putBoolean(FACEBOOK_INITIALIZED, true).apply();
    }

    public List<Bookmark> read() {
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray jSONArray = new JSONArray(this.prefs.getString("entries", "[]"));
            for (int i = 0; i < jSONArray.length() && arrayList.size() < 100; i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString(ImagesContract.URL);
                    if (NavigationRules.isHttps(strOptString)) {
                        arrayList.add(new Bookmark(jSONObjectOptJSONObject.optString("title", strOptString), strOptString));
                    } else {
                        continue;
                    }
                }
            }
        } catch (JSONException unused) {
        }
        return arrayList;
    }

    public boolean save(String str, final String str2) {
        if (str2 == null || !NavigationRules.isHttps(str2)) {
            return false;
        }
        List<Bookmark> list = read();
        list.removeIf(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((BookmarkStore.Bookmark) obj).url().equals(str2);
            }
        });
        if (list.size() >= 100) {
            return false;
        }
        String strTrim = (str == null || VoiceCommand$$ExternalSyntheticRecord0.m(str)) ? str2 : str.trim();
        list.add(0, new Bookmark(strTrim.substring(0, Math.min(300, strTrim.length())), str2));
        write(list);
        return true;
    }

    public void remove(final String str) {
        List<Bookmark> list = read();
        list.removeIf(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda8
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((BookmarkStore.Bookmark) obj).url().equals(str);
            }
        });
        write(list);
    }

    public boolean update(String str, String str2, String str3) {
        if (!NavigationRules.isHttps(str3)) {
            return false;
        }
        List<Bookmark> list = read();
        int i = -1;
        for (int i2 = 0; i2 < list.size(); i2++) {
            if (list.get(i2).url().equals(str)) {
                i = i2;
            } else if (list.get(i2).url().equals(str3)) {
                return false;
            }
        }
        if (i < 0) {
            return false;
        }
        String strTrim = (str2 == null || VoiceCommand$$ExternalSyntheticRecord0.m(str2)) ? str3 : str2.trim();
        list.set(i, new Bookmark(strTrim.substring(0, Math.min(300, strTrim.length())), str3));
        write(list);
        return true;
    }

    public boolean move(String str, final String str2, boolean z) {
        int i = 0;
        if (str != null && str2 != null && !str.equals(str2)) {
            List<Bookmark> list = read();
            Bookmark bookmark = null;
            for (Bookmark bookmark2 : list) {
                if (bookmark2.url().equals(str)) {
                    bookmark = bookmark2;
                }
            }
            if (bookmark != null && !list.stream().noneMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda10
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((BookmarkStore.Bookmark) obj).url().equals(str2);
                }
            })) {
                list.remove(bookmark);
                while (!list.get(i).url().equals(str2)) {
                    i++;
                }
                list.add(i + (z ? 1 : 0), bookmark);
                write(list);
                return true;
            }
        }
        return false;
    }

    public void restoreDefaults() {
        List<Bookmark> arrayList = read();
        arrayList.removeIf(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda9
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return BookmarkStore.lambda$restoreDefaults$0((BookmarkStore.Bookmark) obj);
            }
        });
        arrayList.add(0, new Bookmark("TV360 — VTV1 HD", "https://tv360.vn/tv/vtv1-hd?ch=2"));
        arrayList.add(0, new Bookmark("VTVgo — VTV1", "https://www.vtvgo.vn/channel/1"));
        if (arrayList.size() > 100) {
            arrayList = new ArrayList(arrayList.subList(0, 100));
        }
        appendStreamingSites(arrayList);
        write(arrayList);
        this.prefs.edit().putBoolean(DEFAULTS_INITIALIZED, true).putBoolean(STREAMING_SITES_INITIALIZED, true).putBoolean(INSTAGRAM_INITIALIZED, true).putBoolean(FACEBOOK_INITIALIZED, true).apply();
    }

    static /* synthetic */ boolean lambda$restoreDefaults$0(Bookmark bookmark) {
        return bookmark.url().equals("https://www.vtvgo.vn/channel/1") || bookmark.url().equals("https://tv360.vn/tv/vtv1-hd?ch=2");
    }

    private static void appendStreamingSites(List<Bookmark> list) {
        for (final Bookmark bookmark : STREAMING_SITES) {
            if (list.size() >= 100) {
                return;
            }
            if (list.stream().noneMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda5
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return ((BookmarkStore.Bookmark) obj).url().equals(bookmark.url());
                }
            })) {
                list.add(bookmark);
            }
        }
    }

    public boolean hasDefaultBookmarks() {
        boolean z = false;
        boolean z2 = false;
        for (Bookmark bookmark : read()) {
            if (bookmark.url().equals("https://www.vtvgo.vn/channel/1")) {
                z = true;
            }
            if (bookmark.url().equals("https://tv360.vn/tv/vtv1-hd?ch=2")) {
                z2 = true;
            }
        }
        final List<Bookmark> list = read();
        return z && z2 && STREAMING_SITES.stream().allMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return list.stream().anyMatch(new Predicate() { // from class: com.otonoj1301.ytcar.ui.BookmarkStore$$ExternalSyntheticLambda6
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj2) {
                        return ((BookmarkStore.Bookmark) obj2).url().equals(bookmark.url());
                    }
                });
            }
        });
    }

    private void write(List<Bookmark> list) {
        JSONArray jSONArray = new JSONArray();
        try {
            for (Bookmark bookmark : list) {
                jSONArray.put(new JSONObject().put("title", bookmark.title()).put(ImagesContract.URL, bookmark.url()));
            }
            this.prefs.edit().putString("entries", jSONArray.toString()).apply();
        } catch (JSONException e) {
            throw new IllegalStateException(e);
        }
    }
}
