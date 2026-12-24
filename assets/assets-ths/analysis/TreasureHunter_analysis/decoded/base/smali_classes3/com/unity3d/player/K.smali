.class public final Lcom/unity3d/player/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayerForGameActivity;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForGameActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/unity3d/player/K;->a:Lcom/unity3d/player/UnityPlayerForGameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 68
    iget-object p1, p0, Lcom/unity3d/player/K;->a:Lcom/unity3d/player/UnityPlayerForGameActivity;

    invoke-static {p1}, Lcom/unity3d/player/UnityPlayerForGameActivity;->-$$Nest$fgetm_PersistentUnitySurface(Lcom/unity3d/player/UnityPlayerForGameActivity;)Lcom/unity3d/player/a/z;

    move-result-object v0

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p1

    .line 109
    iget-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    if-eqz v1, :cond_0

    .line 111
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_0

    .line 113
    iget-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 114
    iget-object v0, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 3

    .line 78
    iget-object p1, p0, Lcom/unity3d/player/K;->a:Lcom/unity3d/player/UnityPlayerForGameActivity;

    invoke-static {p1}, Lcom/unity3d/player/UnityPlayerForGameActivity;->-$$Nest$fgetm_PersistentUnitySurface(Lcom/unity3d/player/UnityPlayerForGameActivity;)Lcom/unity3d/player/a/z;

    move-result-object v0

    iget-object p1, p1, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_SurfaceView:Landroid/view/SurfaceView;

    .line 92
    iget-object v1, v0, Lcom/unity3d/player/a/z;->a:Landroid/content/Context;

    if-eqz v1, :cond_1

    .line 94
    iget-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    if-nez v1, :cond_0

    .line 96
    new-instance v1, Lcom/unity3d/player/a/y;

    iget-object v2, v0, Lcom/unity3d/player/a/z;->a:Landroid/content/Context;

    invoke-direct {v1, v0, v2}, Lcom/unity3d/player/a/y;-><init>(Lcom/unity3d/player/a/z;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    .line 98
    :cond_0
    iget-object v0, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/a/y;->a(Landroid/view/SurfaceView;)V

    .line 79
    :cond_1
    iget-object p1, p0, Lcom/unity3d/player/K;->a:Lcom/unity3d/player/UnityPlayerForGameActivity;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->handleDeferredPauseOnSurfaceDestroyed()V

    return-void
.end method
