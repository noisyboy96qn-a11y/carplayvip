.class final Lcom/google/android/apps/auto/sdk/nav/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

.field private synthetic b:Lcom/google/android/apps/auto/sdk/nav/i;


# direct methods
.method constructor <init>(Lcom/google/android/apps/auto/sdk/nav/i;Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/apps/auto/sdk/nav/j;->b:Lcom/google/android/apps/auto/sdk/nav/i;

    iput-object p2, p0, Lcom/google/android/apps/auto/sdk/nav/j;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/apps/auto/sdk/nav/j;->b:Lcom/google/android/apps/auto/sdk/nav/i;

    iget-object v0, v0, Lcom/google/android/apps/auto/sdk/nav/i;->a:Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;

    iget-object p0, p0, Lcom/google/android/apps/auto/sdk/nav/j;->a:Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;

    invoke-virtual {v0, p0}, Lcom/google/android/apps/auto/sdk/nav/NavigationSuggestionManager;->onSuggestionDismissed(Lcom/google/android/apps/auto/sdk/nav/suggestion/NavigationSuggestion;)V

    return-void
.end method
