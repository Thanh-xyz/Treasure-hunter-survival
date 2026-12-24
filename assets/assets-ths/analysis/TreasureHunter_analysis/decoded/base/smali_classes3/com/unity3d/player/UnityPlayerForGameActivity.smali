.class public Lcom/unity3d/player/UnityPlayerForGameActivity;
.super Lcom/unity3d/player/UnityPlayer;
.source "SourceFile"


# instance fields
.field m_MainThread:Ljava/lang/Thread;

.field private m_PersistentUnitySurface:Lcom/unity3d/player/a/z;

.field m_SurfaceView:Landroid/view/SurfaceView;


# direct methods
.method public static synthetic $r8$lambda$NEzZDmyDKFX_RUXKWUr3trrc5tM(Lcom/unity3d/player/UnityPlayerForGameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->lambda$pauseUnity$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$XPErI1NK_DLNp3Zt190CW8_4rfI(Lcom/unity3d/player/UnityPlayerForGameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->lambda$resumeUnity$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZZkTFzQBOppz1G_8sOj9NvT_Oqc(Lcom/unity3d/player/UnityPlayerForGameActivity;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForGameActivity;->lambda$onOrientationChanged$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$znpgql6LS1jLBJt7OoyZmlbK3Rw(Lcom/unity3d/player/UnityPlayerForGameActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->lambda$hidePreservedContent$3()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetm_PersistentUnitySurface(Lcom/unity3d/player/UnityPlayerForGameActivity;)Lcom/unity3d/player/a/z;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_PersistentUnitySurface:Lcom/unity3d/player/a/z;

    return-object p0
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V
    .locals 6

    const/4 v4, 0x0

    .line 39
    const/4 v5, 0x0

    sget-object v5, Lkotlin/jvm/optionals/UbBE/NRxYhOkVLSXjnx;->HSczOwkuwXFj:Ljava/lang/String;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/unity3d/player/UnityPlayerForGameActivity;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .locals 6

    .line 44
    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/unity3d/player/UnityPlayerForGameActivity;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V
    .locals 1

    .line 49
    sget-object v0, Lcom/unity3d/player/a/l;->c:Lcom/unity3d/player/a/l;

    invoke-direct {p0, p1, v0, p4}, Lcom/unity3d/player/UnityPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/a/l;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V

    .line 50
    iput-object p3, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_SurfaceView:Landroid/view/SurfaceView;

    .line 52
    invoke-virtual {p0, p2, p5}, Lcom/unity3d/player/UnityPlayer;->initialize(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 54
    iput-object p2, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_MainThread:Ljava/lang/Thread;

    .line 19
    sget-boolean p2, Lcom/unity3d/player/a/I;->f:Z

    xor-int/lit8 p2, p2, 0x1

    .line 56
    invoke-direct {p0, p2}, Lcom/unity3d/player/UnityPlayerForGameActivity;->nativeUnityPlayerForGameActivityInitialized(I)V

    .line 60
    iget-object p2, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_SurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0, p2}, Lcom/unity3d/player/UnityPlayer;->applySurfaceViewSettings(Landroid/view/SurfaceView;)V

    .line 62
    new-instance p2, Lcom/unity3d/player/a/z;

    invoke-direct {p2, p1}, Lcom/unity3d/player/a/z;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_PersistentUnitySurface:Lcom/unity3d/player/a/z;

    .line 63
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_SurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance p2, Lcom/unity3d/player/K;

    invoke-direct {p2, p0}, Lcom/unity3d/player/K;-><init>(Lcom/unity3d/player/UnityPlayerForGameActivity;)V

    invoke-interface {p1, p2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    return-void
.end method

.method public static getUnityViewIdentifier(Landroid/content/Context;)I
    .locals 3

    .line 87
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "unitySurfaceView"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private lambda$hidePreservedContent$3()V
    .locals 3

    .line 162
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_PersistentUnitySurface:Lcom/unity3d/player/a/z;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v1

    .line 121
    iget-object v2, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    if-eqz v2, :cond_0

    .line 123
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 125
    iget-object v0, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_PersistentUnitySurface:Lcom/unity3d/player/a/z;

    const/4 v1, 0x0

    .line 104
    iput-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    return-void
.end method

.method private synthetic lambda$onOrientationChanged$0(II)V
    .locals 0

    .line 122
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForGameActivity;->nativeOrientationChanged(II)V

    return-void
.end method

.method private synthetic lambda$pauseUnity$1()V
    .locals 1

    const/4 v0, 0x0

    .line 135
    invoke-direct {p0, v0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->nativeUnityPlayerSetRunning(Z)V

    return-void
.end method

.method private synthetic lambda$resumeUnity$2()V
    .locals 1

    const/4 v0, 0x1

    .line 142
    invoke-direct {p0, v0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->nativeUnityPlayerSetRunning(Z)V

    return-void
.end method

.method private final native nativeNotifyOnDestroy()V
.end method

.method private final native nativeOrientationChanged(II)V
.end method

.method private final native nativeUnityPlayerForGameActivityInitialized(I)V
.end method

.method private final native nativeUnityPlayerSetRunning(Z)V
.end method


# virtual methods
.method protected cleanupResourcesForDestroy()V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v0, :cond_0

    .line 108
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->nativeNotifyOnDestroy()V

    :cond_0
    return-void
.end method

.method public getSurfaceView()Landroid/view/SurfaceView;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_SurfaceView:Landroid/view/SurfaceView;

    return-object v0
.end method

.method public getView()Landroid/view/SurfaceView;
    .locals 1

    .line 148
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->getSurfaceView()Landroid/view/SurfaceView;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getView()Landroid/view/View;
    .locals 1

    .line 10
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForGameActivity;->getView()Landroid/view/SurfaceView;

    move-result-object v0

    return-object v0
.end method

.method getViewForPadding()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method handleFocus(Z)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method hidePreservedContent()V
    .locals 1

    .line 160
    new-instance v0, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/UnityPlayerForGameActivity;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method onOrientationChanged(II)V
    .locals 1

    .line 122
    new-instance v0, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/UnityPlayerForGameActivity;II)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method pauseUnity()V
    .locals 1

    .line 134
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayer;->pauseUnity()V

    .line 135
    new-instance v0, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/player/UnityPlayerForGameActivity;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method resumeUnity()V
    .locals 1

    .line 141
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayer;->resumeUnity()V

    .line 142
    new-instance v0, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForGameActivity$$ExternalSyntheticLambda3;-><init>(Lcom/unity3d/player/UnityPlayerForGameActivity;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method public runningOnMainThread()Z
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_MainThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 102
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_MainThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0

    .line 101
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Main Thread was not yet set."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMainSurfaceViewAspectRatio(F)V
    .locals 1

    const/4 p1, 0x6

    .line 116
    const-string v0, "setMainSurfaceViewAspectRatio is not supported for GameActivity"

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method protected setMainThread()V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_MainThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 94
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayerForGameActivity;->m_MainThread:Ljava/lang/Thread;

    return-void

    .line 93
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Main Thread was already set."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
