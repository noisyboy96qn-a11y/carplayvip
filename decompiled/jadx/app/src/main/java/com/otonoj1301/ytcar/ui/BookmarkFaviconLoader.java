package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.widget.ImageView;
import androidx.webkit.ProxyConfig;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.net.ssl.HttpsURLConnection;
import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public final class BookmarkFaviconLoader {
    private static final int MAX_HTML_BYTES = 131072;
    private static final int MAX_ICON_BYTES = 262144;
    private final File cacheDir;
    private static final Pattern LINK = Pattern.compile("(?is)<link\\b[^>]*>");
    private static final Pattern ATTRIBUTE = Pattern.compile("(?is)([a-z][a-z0-9_-]*)\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s>]+))");
    private final ExecutorService executor = Executors.newFixedThreadPool(2);
    private final Map<String, Bitmap> memory = new HashMap();
    private final Set<String> failed = new HashSet();

    public BookmarkFaviconLoader(Context context) {
        this.cacheDir = new File(context.getCacheDir(), "bookmark_favicons");
    }

    public void load(final String str, final ImageView imageView) {
        imageView.setTag(str);
        Bitmap bitmap = this.memory.get(str);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            if (this.failed.contains(str)) {
                return;
            }
            this.executor.execute(new Runnable() { // from class: com.otonoj1301.ytcar.ui.BookmarkFaviconLoader$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.lambda$load$0(str, imageView);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$0(final String str, final ImageView imageView) throws Throwable {
        final Bitmap bitmapLoadOrFetch = loadOrFetch(str);
        imageView.post(new Runnable() { // from class: com.otonoj1301.ytcar.ui.BookmarkFaviconLoader$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$load$1(str, imageView, bitmapLoadOrFetch);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$1(String str, ImageView imageView, Bitmap bitmap) {
        if (str.equals(imageView.getTag())) {
            if (bitmap == null) {
                this.failed.add(str);
            } else {
                this.memory.put(str, bitmap);
                imageView.setImageBitmap(bitmap);
            }
        }
    }

    private Bitmap loadOrFetch(String str) throws Throwable {
        Bitmap bitmapDecodeFile;
        if (!NavigationRules.isHttps(str)) {
            return null;
        }
        File file = new File(this.cacheDir, key(str) + ".png");
        if (file.isFile() && (bitmapDecodeFile = BitmapFactory.decodeFile(file.getAbsolutePath())) != null) {
            return bitmapDecodeFile;
        }
        try {
            URI uriCreate = URI.create(str);
            String string = new URI(ProxyConfig.MATCH_HTTPS, null, uriCreate.getHost(), uriCreate.getPort(), "/", null, null).toString();
            String strIconHref = iconHref(read(str, 131072));
            Bitmap bitmapFetchIcon = strIconHref == null ? null : fetchIcon(uriCreate.resolve(strIconHref).toString());
            if (bitmapFetchIcon == null) {
                bitmapFetchIcon = fetchIcon(string + "favicon.ico");
            }
            if (bitmapFetchIcon == null) {
                return null;
            }
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapFetchIcon, 64, 64, true);
            if (!this.cacheDir.exists() && !this.cacheDir.mkdirs()) {
                return bitmapCreateScaledBitmap;
            }
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                bitmapCreateScaledBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                fileOutputStream.close();
                return bitmapCreateScaledBitmap;
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                    throw th;
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                    throw th;
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }

    private static Bitmap fetchIcon(String str) throws Throwable {
        if (!NavigationRules.isHttps(str)) {
            return null;
        }
        try {
            byte[] bArr = read(str, 262144);
            if (bArr == null) {
                return null;
            }
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
            if (options.outWidth >= 1 && options.outHeight >= 1 && options.outWidth <= 1024 && options.outHeight <= 1024) {
                return BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
            }
        } catch (Exception unused) {
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:80:0x00b4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private static byte[] read(String str, int i) throws Throwable {
        HttpsURLConnection httpsURLConnection;
        int i2 = 0;
        while (true) {
            HttpsURLConnection httpsURLConnection2 = null;
            if (i2 >= 4 || !NavigationRules.isHttps(str)) {
                return null;
            }
            try {
                httpsURLConnection = (HttpsURLConnection) new URL(str).openConnection();
                try {
                    httpsURLConnection.setInstanceFollowRedirects(false);
                    httpsURLConnection.setConnectTimeout(3500);
                    httpsURLConnection.setReadTimeout(3500);
                    httpsURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (compatible; YTCar/1.0)");
                    int responseCode = httpsURLConnection.getResponseCode();
                    if (responseCode < 300 || responseCode >= 400) {
                        if (responseCode == 200 && httpsURLConnection.getContentLengthLong() <= i) {
                            InputStream inputStream = httpsURLConnection.getInputStream();
                            try {
                                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                try {
                                    byte[] bArr = new byte[4096];
                                    while (true) {
                                        int i3 = inputStream.read(bArr);
                                        if (i3 == -1) {
                                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                                            byteArrayOutputStream.close();
                                            if (inputStream != null) {
                                                inputStream.close();
                                            }
                                            if (httpsURLConnection != null) {
                                                httpsURLConnection.disconnect();
                                            }
                                            return byteArray;
                                        }
                                        if (byteArrayOutputStream.size() + i3 > i) {
                                            byteArrayOutputStream.close();
                                            if (inputStream != null) {
                                                inputStream.close();
                                            }
                                            if (httpsURLConnection != null) {
                                                httpsURLConnection.disconnect();
                                            }
                                            return null;
                                        }
                                        byteArrayOutputStream.write(bArr, 0, i3);
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Throwable th) {
                                                th.addSuppressed(th);
                                            }
                                        }
                                        throw th;
                                    }
                                } catch (Throwable th2) {
                                    try {
                                        byteArrayOutputStream.close();
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                    }
                                    throw th2;
                                }
                            } catch (Throwable th4) {
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                                throw th4;
                            }
                        }
                        if (httpsURLConnection != null) {
                            httpsURLConnection.disconnect();
                        }
                        return null;
                    }
                    String headerField = httpsURLConnection.getHeaderField("Location");
                    if (headerField == null) {
                        if (httpsURLConnection != null) {
                            httpsURLConnection.disconnect();
                        }
                        return null;
                    }
                    str = new URL(new URL(str), headerField).toString();
                    if (httpsURLConnection != null) {
                        httpsURLConnection.disconnect();
                    }
                    i2++;
                } catch (Exception unused) {
                    if (httpsURLConnection != null) {
                        httpsURLConnection.disconnect();
                    }
                    return null;
                } catch (Throwable th5) {
                    th = th5;
                    httpsURLConnection2 = httpsURLConnection;
                    if (httpsURLConnection2 != null) {
                        httpsURLConnection2.disconnect();
                    }
                    throw th;
                }
            } catch (Exception unused2) {
                httpsURLConnection = null;
            } catch (Throwable th6) {
                th = th6;
            }
        }
        return null;
    }

    static String iconHref(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        Matcher matcher = LINK.matcher(new String(bArr, StandardCharsets.UTF_8));
        while (matcher.find()) {
            String strAttribute = attribute(matcher.group(), "rel");
            String strAttribute2 = attribute(matcher.group(), "href");
            if (strAttribute != null && strAttribute.toLowerCase(Locale.ROOT).contains("icon") && strAttribute2 != null && !VoiceCommand$$ExternalSyntheticRecord0.m(strAttribute2)) {
                return strAttribute2.replace("&amp;", "&");
            }
        }
        return null;
    }

    private static String attribute(String str, String str2) {
        Matcher matcher = ATTRIBUTE.matcher(str);
        while (matcher.find()) {
            if (str2.equalsIgnoreCase(matcher.group(1))) {
                for (int i = 2; i <= 4; i++) {
                    if (matcher.group(i) != null) {
                        return matcher.group(i);
                    }
                }
            }
        }
        return null;
    }

    private static String key(String str) {
        try {
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrDigest) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }
}
