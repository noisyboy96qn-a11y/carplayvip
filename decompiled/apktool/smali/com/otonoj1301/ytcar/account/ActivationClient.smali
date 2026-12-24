.class public final Lcom/otonoj1301/ytcar/account/ActivationClient;
.super Ljava/lang/Object;
.source "ActivationClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otonoj1301/ytcar/account/ActivationClient$Result;,
        Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;,
        Lcom/otonoj1301/ytcar/account/ActivationClient$Status;
    }
.end annotation


# static fields
.field public static final DEBUG_ACTIVE_EMAIL:Ljava/lang/String; = "active@ytcar.test"

.field public static final DEBUG_LIMIT_REACHED_EMAIL:Ljava/lang/String; = "hetluot@ytcar.test"

.field private static final TIMEOUT_MILLIS:I = 0x2710


# instance fields
.field private final context:Landroid/content/Context;

.field private final executor:Ljava/util/concurrent/ExecutorService;

.field private final main:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$Myg91ZYItKw4eTTLlqy9y6gR-IE(Lcom/otonoj1301/ytcar/account/ActivationClient;Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/otonoj1301/ytcar/account/ActivationClient;->lambda$verify$1(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->executor:Ljava/util/concurrent/ExecutorService;

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->main:Landroid/os/Handler;

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->context:Landroid/content/Context;

    return-void
.end method

.method private debugResult(Ljava/lang/String;)Lcom/otonoj1301/ytcar/account/ActivationClient$Result;
    .locals 1

    .line 55
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p0, p0, 0x2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 56
    :cond_0
    invoke-static {p1}, Lcom/otonoj1301/ytcar/account/AccountStore;->normalizeEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 57
    const-string p1, "active@ytcar.test"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 58
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->AUTHORIZED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, v0}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 59
    :cond_1
    const-string p1, "hetluot@ytcar.test"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 60
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->LIMIT_REACHED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    :cond_2
    return-object v0
.end method

.method static synthetic lambda$verify$0(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 0

    .line 38
    invoke-interface {p0, p1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;->onResult(Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    return-void
.end method

.method private synthetic lambda$verify$1(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V
    .locals 2

    .line 44
    :try_start_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/otonoj1301/ytcar/account/DeviceIdentity;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->request(Ljava/lang/String;Ljava/lang/String;)Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 46
    :catch_0
    new-instance p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object v0, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->NETWORK_ERROR:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    .line 49
    :goto_0
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->main:Landroid/os/Handler;

    new-instance v0, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p1}, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda0;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$verify$2(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V
    .locals 0

    .line 49
    invoke-interface {p0, p1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;->onResult(Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    return-void
.end method

.method private static readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 100
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 101
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 104
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 105
    :cond_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    :cond_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    :catchall_0
    move-exception p0

    .line 102
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method request(Ljava/lang/String;Ljava/lang/String;)Lcom/otonoj1301/ytcar/account/ActivationClient$Result;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->context:Landroid/content/Context;

    sget v0, Lcom/otonoj1301/ytcar/R$string;->activation_api_base_url:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->NOT_CONFIGURED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-direct {p0, p1, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 67
    :cond_0
    new-instance v0, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/+$"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/api/v1/activations/verify"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 69
    const-string v0, "POST"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0x2710

    .line 70
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 71
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 72
    const-string v0, "Content-Type"

    const-string v2, "application/json; charset=utf-8"

    invoke-virtual {p0, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string v0, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p0, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 74
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 75
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "email"

    .line 76
    invoke-static {p1}, Lcom/otonoj1301/ytcar/account/AccountStore;->normalizeEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "deviceId"

    .line 77
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 78
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 79
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_1

    .line 80
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 81
    :cond_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0x190

    if-lt p1, p2, :cond_2

    .line 83
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 82
    :goto_0
    invoke-static {v0}, Lcom/otonoj1301/ytcar/account/ActivationClient;->readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 p0, 0xc8

    if-ne p1, p0, :cond_3

    .line 85
    const-string p0, "authorized"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 86
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->AUTHORIZED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    const-string p2, "remainingActivations"

    .line 87
    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const-string v2, "existingDevice"

    .line 88
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 90
    :cond_3
    const-string p0, "reason"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x199

    if-eq p1, v0, :cond_8

    .line 91
    const-string v0, "activation_limit_reached"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const/16 v0, 0x194

    if-eq p1, v0, :cond_7

    .line 93
    const-string v0, "account_not_found"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    if-lt p1, p2, :cond_6

    const/16 p0, 0x1f4

    if-ge p1, p0, :cond_6

    .line 95
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->REJECTED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-direct {p0, p1, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 96
    :cond_6
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->NETWORK_ERROR:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-direct {p0, p1, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 94
    :cond_7
    :goto_1
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->ACCOUNT_NOT_FOUND:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-direct {p0, p1, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    .line 92
    :cond_8
    :goto_2
    new-instance p0, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    sget-object p1, Lcom/otonoj1301/ytcar/account/ActivationClient$Status;->LIMIT_REACHED:Lcom/otonoj1301/ytcar/account/ActivationClient$Status;

    invoke-direct {p0, p1, v1, v1}, Lcom/otonoj1301/ytcar/account/ActivationClient$Result;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Status;IZ)V

    return-object p0

    :catchall_0
    move-exception p0

    if-eqz p2, :cond_9

    .line 78
    :try_start_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_3
    throw p0
.end method

.method public verify(Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V
    .locals 2

    .line 36
    invoke-direct {p0, p1}, Lcom/otonoj1301/ytcar/account/ActivationClient;->debugResult(Ljava/lang/String;)Lcom/otonoj1301/ytcar/account/ActivationClient$Result;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 38
    iget-object p0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->main:Landroid/os/Handler;

    new-instance p1, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2, v0}, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda1;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;Lcom/otonoj1301/ytcar/account/ActivationClient$Result;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/otonoj1301/ytcar/account/ActivationClient;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/otonoj1301/ytcar/account/ActivationClient$$ExternalSyntheticLambda2;-><init>(Lcom/otonoj1301/ytcar/account/ActivationClient;Ljava/lang/String;Lcom/otonoj1301/ytcar/account/ActivationClient$Callback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
