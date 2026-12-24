.class public final Lcom/unity3d/player/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/C;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/C;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 99
    iget-object p2, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object p2, p2, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->updateGLDisplay(ILandroid/view/Surface;)V

    .line 100
    iget-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object p1, p1, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->sendSurfaceChangedEvent()V

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object v0, v0, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->updateGLDisplay(ILandroid/view/Surface;)V

    .line 94
    iget-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object v0, p1, Lcom/unity3d/player/C;->c:Lcom/unity3d/player/a/z;

    iget-object p1, p1, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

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

    .line 105
    iget-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object v0, p1, Lcom/unity3d/player/C;->c:Lcom/unity3d/player/a/z;

    iget-object p1, p1, Lcom/unity3d/player/C;->a:Lcom/unity3d/player/a/d;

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

    .line 106
    :cond_1
    iget-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object p1, p1, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->handleDeferredPauseOnSurfaceDestroyed()V

    .line 107
    iget-object p1, p0, Lcom/unity3d/player/B;->a:Lcom/unity3d/player/C;

    iget-object p1, p1, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->updateGLDisplay(ILandroid/view/Surface;)V

    return-void
.end method
