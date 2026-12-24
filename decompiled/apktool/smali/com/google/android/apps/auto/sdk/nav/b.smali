.class final synthetic Lcom/google/android/apps/auto/sdk/nav/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/google/android/apps/auto/sdk/nav/a;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/b;->a:Lcom/google/android/apps/auto/sdk/nav/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/b;->a:Lcom/google/android/apps/auto/sdk/nav/a;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/a;->b()V

    return-void
.end method
