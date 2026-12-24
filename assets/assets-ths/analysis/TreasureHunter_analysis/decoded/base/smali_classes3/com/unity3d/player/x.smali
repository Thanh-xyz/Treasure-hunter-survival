.class public final Lcom/unity3d/player/x;
.super Lcom/unity3d/player/u;
.source "SourceFile"


# instance fields
.field public h:Z

.field public i:Landroid/os/Handler;

.field public j:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/u;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    const/4 p1, 0x0

    .line 14
    iput-boolean p1, p0, Lcom/unity3d/player/x;->h:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 26
    iget-boolean v0, p0, Lcom/unity3d/player/x;->h:Z

    if-eqz v0, :cond_0

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 29
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 30
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 31
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 32
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 33
    invoke-virtual {p0}, Lcom/unity3d/player/x;->e()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/unity3d/player/x;->h:Z

    return-void
.end method

.method public createEditText(Lcom/unity3d/player/u;)Landroid/widget/EditText;
    .locals 2

    .line 83
    new-instance v0, Lcom/unity3d/player/w;

    iget-object v1, p0, Lcom/unity3d/player/u;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/unity3d/player/w;-><init>(Landroid/content/Context;Lcom/unity3d/player/u;)V

    return-object v0
.end method

.method public final synthetic d()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 45
    invoke-virtual {p0}, Lcom/unity3d/player/u;->c()V

    return-void
.end method

.method public final e()V
    .locals 4

    .line 43
    new-instance v0, Lcom/unity3d/player/x$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/unity3d/player/x$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/x;)V

    iput-object v0, p0, Lcom/unity3d/player/x;->j:Ljava/lang/Runnable;

    .line 47
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/unity3d/player/x;->i:Landroid/os/Handler;

    .line 48
    iget-object v1, p0, Lcom/unity3d/player/x;->j:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final hide()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/unity3d/player/x;->i:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/unity3d/player/x;->j:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 54
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/unity3d/player/x;->h:Z

    .line 64
    invoke-virtual {p0}, Lcom/unity3d/player/u;->invokeOnClose()V

    return-void
.end method

.method public final isConsumeOutsideTouchesEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final setHideInputField(Z)V
    .locals 1

    .line 328
    iput-boolean p1, p0, Lcom/unity3d/player/u;->d:Z

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 76
    :goto_0
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 77
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method
