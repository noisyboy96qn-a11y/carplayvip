.class public interface abstract Lcom/google/android/apps/auto/sdk/MenuAdapterCallback;
.super Ljava/lang/Object;


# virtual methods
.method public abstract activateAlphaJumpKeyboard(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/apps/auto/sdk/AlphaJumpKeyItem;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract disableAlphaJump()V
.end method

.method public abstract enableAlphaJump()V
.end method

.method public abstract hideLoadingIndicator()V
.end method

.method public abstract notifyDataSetChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;)V
.end method

.method public abstract notifyItemChanged(Lcom/google/android/apps/auto/sdk/MenuAdapter;I)V
.end method

.method public abstract showLoadingIndicator()V
.end method
