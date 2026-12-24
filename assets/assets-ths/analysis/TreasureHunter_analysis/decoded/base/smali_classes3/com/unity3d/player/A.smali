.class public final Lcom/unity3d/player/A;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/UnityPlayer;

    return-void
.end method


# virtual methods
.method public final synthetic a()V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->releasePointerCapture()V

    return-void
.end method

.method public final synthetic b()V
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestPointerCapture()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 23
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->OREO_SUPPORT:Z

    if-nez v0, :cond_0

    return-void

    .line 26
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/UnityPlayer;

    new-instance v1, Lcom/unity3d/player/A$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/unity3d/player/A$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/A;)V

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final d()V
    .locals 2

    .line 15
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->OREO_SUPPORT:Z

    if-nez v0, :cond_0

    return-void

    .line 18
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/UnityPlayer;

    new-instance v1, Lcom/unity3d/player/A$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/unity3d/player/A$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/A;)V

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
