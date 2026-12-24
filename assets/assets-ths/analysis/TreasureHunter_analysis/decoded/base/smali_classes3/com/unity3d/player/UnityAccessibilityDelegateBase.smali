.class public abstract Lcom/unity3d/player/UnityAccessibilityDelegateBase;
.super Landroid/view/View$AccessibilityDelegate;
.source "SourceFile"


# instance fields
.field protected final m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static synthetic $r8$lambda$nFiGIdtYG7MaGNdz3HzhYsxfa54(Lcom/unity3d/player/UnityAccessibilityDelegateBase;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->lambda$invokeOnMainThread$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    return-void
.end method

.method private synthetic lambda$invokeOnMainThread$0(Ljava/lang/Runnable;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 31
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method protected cleanup()V
    .locals 2

    .line 16
    iget-object v0, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->setAccessibilityDelegate(Lcom/unity3d/player/UnityAccessibilityDelegateBase;)V

    return-void
.end method

.method protected invokeOnMainThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    new-instance v1, Lcom/unity3d/player/UnityAccessibilityDelegateBase$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/unity3d/player/UnityAccessibilityDelegateBase$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/UnityAccessibilityDelegateBase;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected invokeOnUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected abstract onConfigurationChanged(Landroid/content/res/Configuration;)V
.end method

.method protected setup()V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->m_UnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, p0}, Lcom/unity3d/player/UnityPlayer;->setAccessibilityDelegate(Lcom/unity3d/player/UnityAccessibilityDelegateBase;)V

    return-void
.end method
