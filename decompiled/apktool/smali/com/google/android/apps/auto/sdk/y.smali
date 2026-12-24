.class final synthetic Lcom/google/android/apps/auto/sdk/y;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/google/android/apps/auto/sdk/MenuController$c;

.field private final b:Lcom/google/android/apps/auto/sdk/MenuAdapter;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/MenuController$c;Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/y;->a:Lcom/google/android/apps/auto/sdk/MenuController$c;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/y;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/y;->a:Lcom/google/android/apps/auto/sdk/MenuController$c;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/y;->b:Lcom/google/android/apps/auto/sdk/MenuAdapter;

    invoke-virtual {v0, p0}, Lcom/google/android/apps/auto/sdk/MenuController$c;->a(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V

    return-void
.end method
