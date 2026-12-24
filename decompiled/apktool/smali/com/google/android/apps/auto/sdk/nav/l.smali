.class final Lcom/google/android/apps/auto/sdk/nav/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/nav/i;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/i;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/l;->a:Lcom/google/android/apps/auto/sdk/nav/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/l;->a:Lcom/google/android/apps/auto/sdk/nav/i;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    invoke-virtual {p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->onRequestSuggestionUpdates()V

    return-void
.end method
