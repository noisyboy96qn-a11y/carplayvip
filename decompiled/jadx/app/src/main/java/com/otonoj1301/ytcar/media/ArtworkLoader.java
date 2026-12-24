package com.otonoj1301.ytcar.media;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.media.session.PlaybackStateCompat;
import android.util.Log;
import com.android.tools.r8.RecordTag;
import com.otonoj1301.ytcar.core.NavigationRules;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.function.Consumer;
import java.util.function.ToLongFunction;
import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public final class ArtworkLoader implements AutoCloseable {
    private final Context context;
    private int generation;
    private Future<?> pending;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();

    public static final class Image extends RecordTag {
        private final Bitmap icon;
        private final Uri uri;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Image)) {
                return false;
            }
            Image image = (Image) obj;
            return Objects.equals(this.uri, image.uri) && Objects.equals(this.icon, image.icon);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.uri, this.icon};
        }

        public Image(Uri uri, Bitmap icon) {
            this.uri = uri;
            this.icon = icon;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m((Object) this.uri, (Object) this.icon);
        }

        public Bitmap icon() {
            return this.icon;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Image.class, "uri;icon");
        }

        public Uri uri() {
            return this.uri;
        }
    }

    public ArtworkLoader(Context context) {
        this.context = context.getApplicationContext();
    }

    public void cancel() {
        this.generation++;
        Future<?> future = this.pending;
        if (future != null) {
            future.cancel(true);
        }
    }

    public void load(final String str, final Consumer<Image> consumer) {
        cancel();
        final int i = this.generation;
        this.pending = this.worker.submit(new Runnable() { // from class: com.otonoj1301.ytcar.media.ArtworkLoader$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$load$0(str, i, consumer);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$0(String str, final int i, final Consumer consumer) {
        final Image imageFetch;
        try {
            imageFetch = fetch(str);
        } catch (Exception e) {
            Log.w("YTCarArtwork", "Could not load media thumbnail: " + e.getClass().getSimpleName());
            imageFetch = null;
        }
        this.main.post(new Runnable() { // from class: com.otonoj1301.ytcar.media.ArtworkLoader$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$load$1(i, consumer, imageFetch);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$1(int i, Consumer consumer, Image image) {
        if (i == this.generation) {
            consumer.accept(image);
        }
    }

    private Image fetch(String str) throws Exception {
        Bitmap bitmapScaled;
        StringBuilder sb = new StringBuilder();
        for (byte b : MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8))) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
        }
        sb.append(".png");
        File fileDirectory = ArtworkProvider.directory(this.context);
        if (!fileDirectory.isDirectory() && !fileDirectory.mkdirs()) {
            throw new IOException("Artwork cache unavailable");
        }
        File file = new File(fileDirectory, sb.toString());
        if (file.isFile()) {
            bitmapScaled = BitmapFactory.decodeFile(file.getPath());
        } else {
            byte[] bArrDownload = download(str);
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bArrDownload, 0, bArrDownload.length, options);
            if (options.outWidth <= 0 || options.outHeight <= 0) {
                throw new IOException("Not an image");
            }
            BitmapFactory.Options options2 = new BitmapFactory.Options();
            options2.inSampleSize = 1;
            while (true) {
                if (options.outWidth / options2.inSampleSize <= 1024 && options.outHeight / options2.inSampleSize <= 1024) {
                    break;
                }
                options2.inSampleSize *= 2;
            }
            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDownload, 0, bArrDownload.length, options2);
            if (bitmapDecodeByteArray == null) {
                throw new IOException("Cannot decode artwork");
            }
            bitmapScaled = scaled(bitmapDecodeByteArray, 512);
            File file2 = new File(fileDirectory, ((Object) sb) + ".tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                if (!bitmapScaled.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream)) {
                    throw new IOException("Cannot encode artwork");
                }
                fileOutputStream.close();
                if (!file2.renameTo(file)) {
                    throw new IOException("Cannot cache artwork");
                }
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        if (bitmapScaled == null) {
            throw new IOException("Invalid cached artwork");
        }
        File[] fileArrListFiles = fileDirectory.listFiles(new FilenameFilter() { // from class: com.otonoj1301.ytcar.media.ArtworkLoader$$ExternalSyntheticLambda0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file3, String str2) {
                return str2.endsWith(".png");
            }
        });
        if (fileArrListFiles != null && fileArrListFiles.length > 32) {
            Arrays.sort(fileArrListFiles, Comparator.comparingLong(new ToLongFunction() { // from class: com.otonoj1301.ytcar.media.ArtworkLoader$$ExternalSyntheticLambda1
                @Override // java.util.function.ToLongFunction
                public final long applyAsLong(Object obj) {
                    return ((File) obj).lastModified();
                }
            }));
            for (int i = 0; i < fileArrListFiles.length - 32; i++) {
                if (!fileArrListFiles[i].equals(file)) {
                    fileArrListFiles[i].delete();
                }
            }
        }
        return new Image(ArtworkProvider.uri(this.context, sb.toString()), scaled(bitmapScaled, 256));
    }

    private static Bitmap scaled(Bitmap bitmap, int i) {
        int iMax = Math.max(bitmap.getWidth(), bitmap.getHeight());
        return iMax <= i ? bitmap : Bitmap.createScaledBitmap(bitmap, Math.max(1, (bitmap.getWidth() * i) / iMax), Math.max(1, (bitmap.getHeight() * i) / iMax), true);
    }

    private static byte[] download(String str) throws IOException {
        for (int i = 0; i <= 3; i++) {
            if (!NavigationRules.isHttps(str)) {
                throw new IOException("HTTPS artwork required");
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(4000);
            httpURLConnection.setReadTimeout(4000);
            httpURLConnection.setInstanceFollowRedirects(false);
            try {
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode >= 300 && responseCode < 400) {
                    String headerField = httpURLConnection.getHeaderField("Location");
                    if (headerField == null) {
                        throw new IOException("Invalid artwork redirect");
                    }
                    str = new URL(new URL(str), headerField).toString();
                    httpURLConnection.disconnect();
                } else {
                    if (responseCode != 200 || httpURLConnection.getContentLengthLong() > PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE) {
                        throw new IOException("Artwork unavailable");
                    }
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        try {
                            byte[] bArr = new byte[8192];
                            while (true) {
                                int i2 = inputStream.read(bArr);
                                if (i2 != -1) {
                                    if (Thread.currentThread().isInterrupted()) {
                                        throw new IOException("Cancelled");
                                    }
                                    if (byteArrayOutputStream.size() + i2 > 2097152) {
                                        throw new IOException("Artwork too large");
                                    }
                                    byteArrayOutputStream.write(bArr, 0, i2);
                                } else {
                                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                                    byteArrayOutputStream.close();
                                    if (inputStream != null) {
                                        inputStream.close();
                                    }
                                    httpURLConnection.disconnect();
                                    return byteArray;
                                }
                            }
                        } catch (Throwable th) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    } catch (Throwable th3) {
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable th4) {
                                th3.addSuppressed(th4);
                            }
                        }
                        throw th3;
                    }
                }
            } catch (Throwable th5) {
                httpURLConnection.disconnect();
                throw th5;
            }
        }
        throw new IOException("Too many artwork redirects");
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        cancel();
        this.worker.shutdownNow();
    }
}
