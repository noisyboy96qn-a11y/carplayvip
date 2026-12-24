.class public final Lcom/otonoj1301/ytcar/media/ArtworkLoader;
.super Ljava/lang/Object;
.source "ArtworkLoader.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private generation:I

.field private final main:Landroid/os/Handler;

.field private pending:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$F2yo9vqppOrFg7CrhzVJTbBDOVc(Lcom/otonoj1301/ytcar/media/ArtworkLoader;ILjava/util/function/Consumer;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->lambda$load$1(ILjava/util/function/Consumer;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uZR6-ZzWLuHsUTgTvtADiN2opEU(Lcom/otonoj1301/ytcar/media/ArtworkLoader;Ljava/lang/String;ILjava/util/function/Consumer;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->lambda$load$0(Ljava/lang/String;ILjava/util/function/Consumer;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->main:Landroid/os/Handler;

    .line 31
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->worker:Ljava/util/concurrent/ExecutorService;

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->context:Landroid/content/Context;

    return-void
.end method

.method private static download(Ljava/lang/String;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_9

    .line 101
    invoke-static {p0}, Lcom/otonoj1301/ytcar/core/NavigationRules;->isHttps(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 102
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0xfa0

    .line 103
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 104
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 105
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 107
    :try_start_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_1

    const/16 v4, 0x190

    if-ge v3, v4, :cond_1

    .line 109
    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 111
    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    :cond_0
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid artwork redirect"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/16 p0, 0xc8

    if-ne v3, p0, :cond_7

    .line 114
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v3

    const-wide/32 v5, 0x200000

    cmp-long p0, v3, v5

    if-gtz p0, :cond_7

    .line 115
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v3, 0x2000

    .line 116
    :try_start_3
    new-array v3, v3, [B

    .line 117
    :goto_1
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_4

    .line 118
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_3

    .line 119
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    add-int/2addr v5, v4

    const/high16 v6, 0x200000

    if-gt v5, v6, :cond_2

    .line 120
    invoke-virtual {v1, v3, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 119
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Artwork too large"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Cancelled"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 123
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz p0, :cond_5

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 124
    :cond_5
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_0
    move-exception v0

    .line 115
    :try_start_6
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_7
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_6

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_9
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v0

    .line 114
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Artwork unavailable"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception p0

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0

    .line 101
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string v0, "HTTPS artwork required"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 126
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Too many artwork redirects"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private fetch(Ljava/lang/String;)Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 56
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-byte v5, v1, v4

    .line 57
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "%02x"

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    :cond_0
    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/otonoj1301/ytcar/media/ArtworkProvider;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 60
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Artwork cache unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 61
    :cond_2
    :goto_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_3

    .line 65
    :cond_3
    invoke-static {p1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->download(Ljava/lang/String;)[B

    move-result-object p1

    .line 66
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x1

    .line 67
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 68
    array-length v6, p1

    invoke-static {p1, v3, v6, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 69
    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v6, :cond_c

    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v6, :cond_c

    .line 70
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 71
    iput v5, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 72
    :goto_2
    iget v5, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v5, v7

    const/16 v7, 0x400

    if-gt v5, v7, :cond_b

    iget v5, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v5, v8

    if-le v5, v7, :cond_4

    goto/16 :goto_6

    .line 74
    :cond_4
    array-length v4, p1

    invoke-static {p1, v3, v4, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_a

    const/16 v4, 0x200

    .line 76
    invoke-static {p1, v4}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 77
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 79
    :try_start_0
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x64

    invoke-virtual {p1, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_9

    .line 80
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 81
    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_8

    :goto_3
    if-eqz p1, :cond_7

    .line 84
    new-instance v4, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v4}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 85
    array-length v4, v1

    const/16 v5, 0x20

    if-le v4, v5, :cond_6

    .line 86
    new-instance v4, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v4}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v4

    invoke-static {v1, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 87
    :goto_4
    array-length v4, v1

    sub-int/2addr v4, v5

    if-ge v3, v4, :cond_6

    aget-object v4, v1, v3

    invoke-virtual {v4, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 89
    :cond_6
    new-instance v1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->context:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/otonoj1301/ytcar/media/ArtworkProvider;->uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    const/16 v0, 0x100

    invoke-static {p1, v0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;-><init>(Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    return-object v1

    .line 83
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid cached artwork"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 81
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot cache artwork"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 79
    :cond_9
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot encode artwork"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    .line 78
    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0

    .line 75
    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot decode artwork"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 73
    :cond_b
    :goto_6
    iget v5, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v5, v5, 0x2

    iput v5, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto/16 :goto_2

    .line 69
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not an image"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$fetch$0(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 84
    const-string p0, ".png"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$load$0(Ljava/lang/String;ILjava/util/function/Consumer;)V
    .locals 2

    .line 47
    :try_start_0
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->fetch(Ljava/lang/String;)Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not load media thumbnail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "YTCarArtwork"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 50
    :goto_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->main:Landroid/os/Handler;

    new-instance v1, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/media/ArtworkLoader;ILjava/util/function/Consumer;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$load$1(ILjava/util/function/Consumer;Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;)V
    .locals 0

    .line 50
    iget p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->generation:I

    if-ne p1, p0, :cond_0

    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private static scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 4

    .line 93
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-gt v0, p1, :cond_0

    return-object p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/2addr v1, v0

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 96
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v3, p1

    div-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 95
    invoke-static {p0, v1, p1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 38
    iget v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->generation:I

    .line 39
    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->pending:Ljava/util/concurrent/Future;

    if-eqz p0, :cond_0

    invoke-interface {p0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_0
    return-void
.end method

.method public close()V
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->cancel()V

    iget-object p0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public load(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Lcom/otonoj1301/ytcar/media/ArtworkLoader$Image;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->cancel()V

    .line 44
    iget v0, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->generation:I

    .line 45
    iget-object v1, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/otonoj1301/ytcar/media/ArtworkLoader$$ExternalSyntheticLambda3;-><init>(Lcom/otonoj1301/ytcar/media/ArtworkLoader;Ljava/lang/String;ILjava/util/function/Consumer;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/media/ArtworkLoader;->pending:Ljava/util/concurrent/Future;

    return-void
.end method
