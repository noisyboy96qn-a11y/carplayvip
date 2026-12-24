package com.otonoj1301.ytcar.media;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;

/* JADX INFO: loaded from: classes.dex */
public final class ArtworkProvider extends ContentProvider {
    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    public static Uri uri(Context context, String str) {
        return new Uri.Builder().scheme("content").authority(context.getPackageName() + ".artwork").appendPath(str).build();
    }

    public static File directory(Context context) {
        return new File(context.getCacheDir(), "media-artwork");
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        if (!"r".equals(str) || uri.getPathSegments().size() != 1 || !uri.getLastPathSegment().matches("[a-f0-9]{64}\\.png")) {
            throw new FileNotFoundException("Invalid artwork request");
        }
        return ParcelFileDescriptor.open(new File(directory(getContext()), uri.getLastPathSegment()), 268435456);
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return "image/png";
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        throw new UnsupportedOperationException("Read-only");
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException("Read-only");
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        throw new UnsupportedOperationException("Read-only");
    }
}
