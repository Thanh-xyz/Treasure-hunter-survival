.class public Lcom/unity3d/player/UnityPlayerForActivityOrService;
.super Lcom/unity3d/player/UnityPlayer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;,
        Lcom/unity3d/player/UnityPlayerForActivityOrService$MemoryUsage;
    }
.end annotation


# instance fields
.field private mMainDisplayOverride:Z

.field private mOnHandleFocusListener:Lcom/unity3d/player/a/v;

.field private mProcessKillRequested:Z

.field private mSoftInput:Lcom/unity3d/player/a/o;

.field private mSoftInputTimeoutMilliSeconds:J

.field private m_IsNoWindowMode:I

.field private m_MainThread:Lcom/unity3d/player/F;


# direct methods
.method public static synthetic $r8$lambda$0UKY2QtERNYHwKEPP774qziVnVU(Lcom/unity3d/player/UnityPlayerForActivityOrService;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$setHideInputField$11(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$EQ3ZsvgZoKl_CBQoKH67XaevU2I(Lcom/unity3d/player/UnityPlayerForActivityOrService;Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;IZZZZLjava/lang/String;IZZLjava/util/concurrent/Semaphore;)V
    .locals 0

    invoke-direct/range {p0 .. p12}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$showSoftInput$8(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;IZZZZLjava/lang/String;IZZLjava/util/concurrent/Semaphore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FFgAxEXMcxlmIl-GahXzA7R_RdY(Lcom/unity3d/player/UnityPlayerForActivityOrService;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$setMainSurfaceViewAspectRatio$6(F)V

    return-void
.end method

.method public static synthetic $r8$lambda$FfTOm9rb9_Nlh2kTYol7j1M413Q(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$showSoftInput$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$GHlSZWsOimyg3u4Qd9yYof1NszA(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$sendSurfaceChangedEvent$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Gza7vEtfgQfbNhGp9O4G0qjtQMo(Lcom/unity3d/player/UnityPlayerForActivityOrService;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$reportSoftInputIsVisible$16(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$JnYq6eL9uNHiC6myzp3WJRIk-CU(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$setSoftInputStr$9(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N28N7AyjJ-T2o_txawCZeLAGyeY(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$hidePreservedContent$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$NK7VBOKntLpZqsbinezlzoLwXY8(Lcom/unity3d/player/UnityPlayerForActivityOrService;ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$updateDisplayInternal$2(ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TwW-VQPxsgmgyjuhA6BamYReC9o(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$displayChanged$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$WtiYII_B2cUm8KjX4AUZPvQKFXo(Lcom/unity3d/player/UnityPlayerForActivityOrService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$setCharacterLimit$10(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$XdSv0qjmNVHqXO025hScnOiyrv8(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$pauseUnity$18(Ljava/util/concurrent/Semaphore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y6rsWXpWQT3_HJLaFp0BT4YEnhE(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$resumeUnity$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$YiVr2a36WZuVKJkJ6gWHzG2ztIs(Lcom/unity3d/player/UnityPlayerForActivityOrService;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$setSelection$12(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$_RlZ7jdRa1bJhpSkaVAUglMuKyY(Lcom/unity3d/player/UnityPlayerForActivityOrService;Landroid/content/res/Configuration;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$configurationChanged$0(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$afjy9U8HzBhi47RZrlHsAvewSH0(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$queueDestroy$17()V

    return-void
.end method

.method public static synthetic $r8$lambda$byhMEf4dfsBVTvteOkXthGCOZkI(Lcom/unity3d/player/UnityPlayerForActivityOrService;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$reportSoftInputSelection$14(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$fGc9OpYrEpHHj3DQQhWr8m2y3VY(Lcom/unity3d/player/UnityPlayerForActivityOrService;ZLjava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$reportSoftInputStr$13(ZLjava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sNy8BSZcg1QkIkKPCZyiT9fT_0w(Lcom/unity3d/player/UnityPlayerForActivityOrService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$reportSoftInputFieldHeight$15(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$vG1tk1EK8UpQUuiPZjAje_MqLH4(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->lambda$pauseUnity$19(Ljava/util/concurrent/Semaphore;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/o;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdismissSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->dismissSoftInput()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 112
    new-instance v0, Lcom/unity3d/player/a/b;

    invoke-direct {v0}, Lcom/unity3d/player/a/b;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v2, Lkotlinx/coroutines/sync/OlB/VXWt;->plnFxYn:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;Lcom/unity3d/player/a/b;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .locals 2

    .line 117
    new-instance v0, Lcom/unity3d/player/a/b;

    invoke-direct {v0}, Lcom/unity3d/player/a/b;-><init>()V

    const-string v1, ""

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;Lcom/unity3d/player/a/b;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V
    .locals 1

    .line 122
    new-instance v0, Lcom/unity3d/player/a/b;

    invoke-direct {v0}, Lcom/unity3d/player/a/b;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;Lcom/unity3d/player/a/b;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;Lcom/unity3d/player/a/b;)V
    .locals 3

    .line 127
    sget-object v0, Lcom/unity3d/player/a/l;->b:Lcom/unity3d/player/a/l;

    invoke-direct {p0, p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/a/l;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V

    .line 102
    new-instance p2, Lcom/unity3d/player/F;

    invoke-direct {p2, p0}, Lcom/unity3d/player/F;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mMainDisplayOverride:Z

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    const/4 v1, -0x1

    .line 105
    iput v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_IsNoWindowMode:I

    const/4 v1, 0x1

    .line 106
    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mProcessKillRequested:Z

    const-wide/16 v1, 0x3e8

    .line 107
    iput-wide v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInputTimeoutMilliSeconds:J

    .line 128
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 131
    iget-boolean p2, p4, Lcom/unity3d/player/a/b;->a:Z

    if-eqz p2, :cond_0

    .line 132
    new-instance v0, Lcom/unity3d/player/a/m;

    invoke-direct {v0, p1, p0}, Lcom/unity3d/player/a/m;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    .line 135
    :cond_0
    invoke-virtual {p0, v0, p3}, Lcom/unity3d/player/UnityPlayer;->initialize(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    .line 137
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 153
    :try_start_0
    iget-object p1, p1, Lcom/unity3d/player/F;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "UnityMainThread was interrupted:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x6

    invoke-static {p2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method private dismissSoftInput()V
    .locals 1

    .line 377
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    .line 379
    invoke-interface {v0}, Lcom/unity3d/player/a/o;->hide()V

    .line 380
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeReportKeyboardConfigChanged()V

    :cond_0
    return-void
.end method

.method private getSoftInputTimeout()J
    .locals 4

    .line 369
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "animator_duration_scale"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    .line 370
    iget-wide v2, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInputTimeoutMilliSeconds:J

    long-to-double v2, v2

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    return-wide v0
.end method

.method private isMainWindow(I)Z
    .locals 1

    .line 220
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->nativeGetMainWindowIndex()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$configurationChanged$0(Landroid/content/res/Configuration;)V
    .locals 0

    .line 154
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private synthetic lambda$displayChanged$3()V
    .locals 2

    .line 229
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mMainDisplayOverride:Z

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    .line 236
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    .line 237
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    const/4 v0, 0x5

    .line 239
    const-string v1, "Couldn\'t add view, because it\'s already assigned to another parent"

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method private lambda$hidePreservedContent$5()V
    .locals 4

    .line 290
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 135
    iget-object v1, v0, Lcom/unity3d/player/C;->c:Lcom/unity3d/player/a/z;

    iget-object v2, v0, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v2}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v2

    .line 121
    iget-object v3, v1, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    if-eqz v3, :cond_0

    .line 123
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 125
    iget-object v1, v1, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 136
    :cond_0
    iget-object v0, v0, Lcom/unity3d/player/C;->c:Lcom/unity3d/player/a/z;

    const/4 v1, 0x0

    .line 104
    iput-object v1, v0, Lcom/unity3d/player/a/z;->b:Lcom/unity3d/player/a/y;

    :cond_1
    return-void
.end method

.method private synthetic lambda$pauseUnity$18(Ljava/util/concurrent/Semaphore;)V
    .locals 0

    .line 570
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->shutdown()V

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void
.end method

.method private synthetic lambda$pauseUnity$19(Ljava/util/concurrent/Semaphore;)V
    .locals 1

    .line 573
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativePause()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 575
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    .line 576
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->shutdown()V

    .line 577
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->queueDestroy()V

    .line 579
    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void
.end method

.method private synthetic lambda$queueDestroy$17()V
    .locals 0

    .line 551
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->destroy()V

    return-void
.end method

.method private synthetic lambda$reportSoftInputFieldHeight$15(I)V
    .locals 0

    .line 507
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSetInputFieldHeight(I)V

    return-void
.end method

.method private synthetic lambda$reportSoftInputIsVisible$16(Z)V
    .locals 0

    .line 512
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSetKeyboardIsVisible(Z)V

    return-void
.end method

.method private synthetic lambda$reportSoftInputSelection$14(II)V
    .locals 0

    .line 502
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSetInputSelection(II)V

    return-void
.end method

.method private synthetic lambda$reportSoftInputStr$13(ZLjava/lang/String;I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 488
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSoftInputCanceled()V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 492
    invoke-direct {p0, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSetInputString(Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 p1, 0x1

    if-ne p3, p1, :cond_2

    .line 496
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSoftInputClosed()V

    :cond_2
    return-void
.end method

.method private synthetic lambda$resumeUnity$4()V
    .locals 0

    .line 276
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeResume()V

    return-void
.end method

.method private synthetic lambda$sendSurfaceChangedEvent$1()V
    .locals 0

    .line 162
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSendSurfaceChangedEvent()V

    return-void
.end method

.method private synthetic lambda$setCharacterLimit$10(I)V
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    .line 460
    invoke-interface {v0, p1}, Lcom/unity3d/player/a/o;->setCharacterLimit(I)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$setHideInputField$11(Z)V
    .locals 1

    .line 467
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    .line 468
    invoke-interface {v0, p1}, Lcom/unity3d/player/a/o;->setHideInputField(Z)V

    :cond_0
    return-void
.end method

.method private lambda$setMainSurfaceViewAspectRatio$6(F)V
    .locals 3

    .line 305
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 125
    iget-object v0, v0, Lcom/unity3d/player/C;->a:Lcom/unity3d/player/a/d;

    .line 23
    iput p1, v0, Lcom/unity3d/player/a/d;->a:F

    .line 24
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_0

    const/4 p1, -0x1

    .line 27
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 28
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0

    :cond_0
    const/4 p1, -0x2

    .line 32
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 33
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 35
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method private synthetic lambda$setSelection$12(II)V
    .locals 1

    .line 475
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    .line 476
    invoke-interface {v0, p1, p2}, Lcom/unity3d/player/a/o;->setSelection(II)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$setSoftInputStr$9(Ljava/lang/String;)V
    .locals 1

    .line 451
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 452
    invoke-interface {v0, p1}, Lcom/unity3d/player/a/o;->setText(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$showSoftInput$7()V
    .locals 3

    .line 339
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeSoftInputLostFocus()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 340
    invoke-virtual {p0, v2, v0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    return-void
.end method

.method private lambda$showSoftInput$8(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;IZZZZLjava/lang/String;IZZLjava/util/concurrent/Semaphore;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 332
    const-string v2, "Exception when opening Softinput "

    const/4 v3, 0x6

    :try_start_0
    iget-object v4, v1, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v4, :cond_0

    .line 334
    invoke-direct {v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->dismissSoftInput()V

    .line 336
    :cond_0
    invoke-static {}, Lcom/unity3d/player/SoftInputProvider;->a()I

    move-result v4

    iget-object v5, v1, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    .line 42
    invoke-static {v4}, Lcom/unity3d/player/a/h;->a(I)I

    move-result v4

    const/4 v6, 0x2

    if-eq v4, v6, :cond_2

    const/4 v6, 0x3

    if-eq v4, v6, :cond_1

    .line 51
    new-instance v4, Lcom/unity3d/player/z;

    invoke-direct {v4, v5, v0}, Lcom/unity3d/player/z;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    goto :goto_0

    .line 48
    :cond_1
    const-string v0, "When using URS, all soft input events are forwarded to the client. This code path should not be used."

    invoke-static {v3, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 v4, 0x0

    goto :goto_0

    .line 45
    :cond_2
    new-instance v4, Lcom/unity3d/player/x;

    invoke-direct {v4, v5, v0}, Lcom/unity3d/player/x;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    :goto_0
    move-object v6, v4

    .line 336
    iput-object v6, v1, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    move-object/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    move/from16 v14, p9

    move/from16 v15, p10

    move/from16 v16, p11

    .line 337
    invoke-interface/range {v6 .. v16}, Lcom/unity3d/player/a/o;->a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V

    .line 338
    iget-object v0, v1, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    new-instance v4, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda7;

    invoke-direct {v4, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda7;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-interface {v0, v4}, Lcom/unity3d/player/a/o;->a(Lcom/unity3d/player/a/w;)V

    .line 342
    iget-object v0, v1, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    invoke-interface {v0}, Lcom/unity3d/player/a/o;->a()V

    .line 343
    invoke-direct {v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeReportKeyboardConfigChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 351
    invoke-virtual/range {p12 .. p12}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 347
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 351
    invoke-virtual/range {p12 .. p12}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :goto_1
    invoke-virtual/range {p12 .. p12}, Ljava/util/concurrent/Semaphore;->release()V

    .line 352
    throw v0
.end method

.method private synthetic lambda$updateDisplayInternal$2(ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    .line 182
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeRecreateGfxState(ILandroid/view/Surface;)V

    .line 183
    invoke-virtual {p3}, Ljava/util/concurrent/Semaphore;->release()V

    return-void
.end method

.method private final native nativeDone()Z
.end method

.method private final native nativeGetNoWindowMode()Z
.end method

.method private final native nativeMemoryUsageChanged(I)V
.end method

.method private final native nativePause()Z
.end method

.method private final native nativeRecreateGfxState(ILandroid/view/Surface;)V
.end method

.method private final native nativeReportKeyboardConfigChanged()V
.end method

.method private final native nativeResume()V
.end method

.method private final native nativeSendSurfaceChangedEvent()V
.end method

.method private final native nativeSetInputFieldHeight(I)V
.end method

.method private final native nativeSetInputSelection(II)V
.end method

.method private final native nativeSetInputString(Ljava/lang/String;)V
.end method

.method private final native nativeSetKeyboardIsVisible(Z)V
.end method

.method private final native nativeSoftInputCanceled()V
.end method

.method private final native nativeSoftInputClosed()V
.end method

.method private final native nativeSoftInputLostFocus()V
.end method

.method private queueDestroy()V
    .locals 2

    const/4 v0, 0x4

    .line 549
    const-string v1, "Queue Destroy"

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 551
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda19;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private raiseFocusListener(Z)V
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mOnHandleFocusListener:Lcom/unity3d/player/a/v;

    if-eqz v0, :cond_0

    .line 249
    invoke-interface {v0, p1}, Lcom/unity3d/player/a/v;->a(Z)V

    :cond_0
    return-void
.end method

.method private updateDisplayInternal(ILandroid/view/Surface;)Z
    .locals 7

    .line 176
    const-string v0, "Timeout ("

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isNativeInitialized()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 179
    :cond_0
    new-instance v1, Ljava/util/concurrent/Semaphore;

    invoke-direct {v1, v2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 181
    new-instance v2, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, p2, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V

    .line 188
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->isMainWindow(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 193
    iget-object v3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    const/16 v4, 0x8dd

    if-nez p2, :cond_1

    .line 188
    sget-object v5, Lcom/unity3d/player/E;->d:Lcom/unity3d/player/E;

    .line 205
    iget-object v6, v3, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v6, v4, v5}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 189
    iget-object v3, v3, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v3, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 194
    :cond_1
    iget-object v5, v3, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v5, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 195
    sget-object v2, Lcom/unity3d/player/E;->e:Lcom/unity3d/player/E;

    .line 205
    iget-object v3, v3, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v3, v4, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 197
    :cond_2
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :goto_0
    if-eqz p1, :cond_3

    if-nez p2, :cond_3

    const/4 p1, 0x5

    .line 205
    :try_start_0
    sget-object p2, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->SurfaceDetach:Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;

    invoke-virtual {p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->getTimeout()I

    move-result v2

    int-to-long v2, v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->getTimeout()I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " ms) while trying detaching primary window."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 212
    :catch_0
    const-string p2, "UI thread got interrupted while trying to detach the primary window from the Unity Engine."

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method cleanupResourcesForDestroy()V
    .locals 3

    .line 526
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    .line 161
    sget-object v1, Lcom/unity3d/player/E;->c:Lcom/unity3d/player/E;

    .line 205
    iget-object v0, v0, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    const/16 v2, 0x8dd

    invoke-static {v0, v2, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 530
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    sget-object v1, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->Destroy:Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->getTimeout()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 534
    :catch_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 19
    :goto_0
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v0, :cond_0

    .line 537
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 538
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 540
    :cond_0
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mProcessKillRequested:Z

    if-eqz v0, :cond_1

    .line 542
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    invoke-interface {v0}, Lcom/unity3d/player/IUnityPlayerLifecycleEvents;->onUnityPlayerQuitted()V

    .line 543
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->kill()V

    :cond_1
    return-void
.end method

.method public configurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 148
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayer;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 150
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isNativeInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 153
    :cond_0
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 154
    new-instance p1, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Landroid/content/res/Configuration;)V

    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public displayChanged(ILandroid/view/Surface;)Z
    .locals 1

    .line 225
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->isMainWindow(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 227
    :goto_0
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mMainDisplayOverride:Z

    .line 228
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda6;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 243
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->updateDisplayInternal(ILandroid/view/Surface;)Z

    move-result p1

    return p1
.end method

.method getHaveAndroidWindowSupport()Z
    .locals 2

    .line 517
    iget v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_IsNoWindowMode:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 518
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeGetNoWindowMode()Z

    move-result v0

    iput v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_IsNoWindowMode:I

    .line 520
    :cond_0
    iget v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_IsNoWindowMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic getSurfaceView()Landroid/view/SurfaceView;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getSurfaceView()Lcom/unity3d/player/a/d;

    move-result-object v0

    return-object v0
.end method

.method public getSurfaceView()Lcom/unity3d/player/a/d;
    .locals 1

    .line 632
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 141
    :cond_0
    iget-object v0, v0, Lcom/unity3d/player/C;->a:Lcom/unity3d/player/a/d;

    return-object v0
.end method

.method public bridge synthetic getView()Landroid/view/View;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    return-object v0
.end method

.method public getView()Lcom/unity3d/player/C;
    .locals 1

    .line 624
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 627
    :cond_0
    check-cast v0, Lcom/unity3d/player/a/m;

    .line 23
    iget-object v0, v0, Lcom/unity3d/player/a/m;->b:Lcom/unity3d/player/C;

    return-object v0
.end method

.method getViewForPadding()Landroid/view/View;
    .locals 3

    .line 640
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/C;

    move-result-object v0

    .line 130
    iget-object v1, v0, Lcom/unity3d/player/C;->a:Lcom/unity3d/player/a/d;

    if-eqz v1, :cond_0

    .line 67
    iget v1, v1, Lcom/unity3d/player/a/d;->a:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    return-object v0

    .line 641
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method handleFocus(Z)Z
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 57
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->d:Z

    if-eqz v0, :cond_2

    .line 256
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/unity3d/player/a/o;->isConsumeOutsideTouchesEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 265
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    const/16 v1, 0x8dd

    if-eqz p1, :cond_1

    .line 177
    sget-object v2, Lcom/unity3d/player/E;->g:Lcom/unity3d/player/E;

    goto :goto_0

    .line 182
    :cond_1
    sget-object v2, Lcom/unity3d/player/E;->f:Lcom/unity3d/player/E;

    .line 205
    :goto_0
    iget-object v0, v0, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v0, v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 267
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->raiseFocusListener(Z)V

    const/4 p1, 0x1

    return p1

    .line 258
    :cond_2
    :goto_1
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->raiseFocusListener(Z)V

    const/4 p1, 0x0

    return p1
.end method

.method hidePreservedContent()V
    .locals 1

    .line 286
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 288
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda11;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected hideSoftInput()V
    .locals 7

    .line 391
    const-string v0, "Timeout ("

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 393
    invoke-virtual {p0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputIsVisible(Z)V

    .line 395
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 397
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->dismissSoftInput()V

    .line 398
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->resetSoftInput()V

    return-void

    .line 401
    :cond_1
    new-instance v2, Ljava/util/concurrent/Semaphore;

    invoke-direct {v2, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 403
    new-instance v1, Lcom/unity3d/player/J;

    invoke-direct {v1, p0, v2, p0}, Lcom/unity3d/player/J;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-virtual {p0, v1}, Lcom/unity3d/player/UnityPlayer;->postOnUiThread(Ljava/lang/Runnable;)V

    const/4 v1, 0x6

    const/4 v3, 0x0

    .line 433
    :try_start_0
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getSoftInputTimeout()J

    move-result-wide v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v4, v5, v6}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 435
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getSoftInputTimeout()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms) while waiting softinput hiding operation."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 444
    :cond_2
    iput-object v3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 440
    :catch_0
    :try_start_1
    const-string v0, "UI thread got interrupted while waiting softinput hiding operation."

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 444
    iput-object v3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    return-void

    :goto_0
    iput-object v3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    .line 445
    throw v0
.end method

.method final native nativeConfigurationChanged(Landroid/content/res/Configuration;)V
.end method

.method final native nativeFocusChanged(Z)V
.end method

.method final native nativeOrientationChanged(II)V
.end method

.method final native nativeRender()Z
.end method

.method onOrientationChanged(II)V
    .locals 1

    .line 618
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    iget v0, p0, Lcom/unity3d/player/UnityPlayer;->mNaturalOrientation:I

    .line 210
    iput v0, p1, Lcom/unity3d/player/F;->h:I

    .line 211
    iput p2, p1, Lcom/unity3d/player/F;->i:I

    .line 212
    sget-object p2, Lcom/unity3d/player/E;->i:Lcom/unity3d/player/E;

    .line 205
    iget-object p1, p1, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    const/16 v0, 0x8dd

    invoke-static {p1, v0, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public onTrimMemory(Lcom/unity3d/player/UnityPlayerForActivityOrService$MemoryUsage;)V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_0

    return-void

    .line 605
    :cond_0
    iget p1, p1, Lcom/unity3d/player/UnityPlayerForActivityOrService$MemoryUsage;->value:I

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeMemoryUsageChanged(I)V

    return-void
.end method

.method pauseUnity()V
    .locals 8

    .line 557
    const-string v0, "Timeout ("

    invoke-super {p0}, Lcom/unity3d/player/UnityPlayer;->pauseUnity()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 559
    invoke-virtual {p0, v1, v2, v2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    .line 561
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v3, 0x0

    .line 62
    iput-boolean v3, v1, Lcom/unity3d/player/a/I;->b:Z

    .line 42
    iput-boolean v2, v1, Lcom/unity3d/player/a/I;->c:Z

    .line 19
    sget-boolean v1, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v1, :cond_1

    .line 566
    new-instance v1, Ljava/util/concurrent/Semaphore;

    invoke-direct {v1, v3}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 569
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 570
    new-instance v2, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda15;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V

    goto :goto_0

    .line 572
    :cond_0
    new-instance v2, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V

    .line 582
    :goto_0
    iget-object v4, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    .line 171
    sget-object v5, Lcom/unity3d/player/E;->a:Lcom/unity3d/player/E;

    .line 205
    iget-object v6, v4, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    const/16 v7, 0x8dd

    invoke-static {v6, v7, v5}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    .line 172
    iget-object v4, v4, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v4, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    const/4 v2, 0x5

    .line 586
    :try_start_0
    sget-object v4, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->Pause:Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;

    invoke-virtual {v4}, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->getTimeout()I

    move-result v5

    int-to-long v5, v5

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v5, v6, v7}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 588
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/unity3d/player/UnityPlayerForActivityOrService$SynchronizationTimeout;->getTimeout()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms) while trying to pause the Unity Engine."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 593
    :catch_0
    const-string v0, "UI thread got interrupted while trying to pause the Unity Engine."

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 597
    :cond_1
    :goto_1
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AddPhoneCallListener:Z

    if-eqz v0, :cond_2

    .line 598
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_TelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_PhoneCallListener:Lcom/unity3d/player/UnityPlayer$a;

    invoke-virtual {v0, v1, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :cond_2
    return-void
.end method

.method protected reportSoftInputFieldHeight(I)V
    .locals 1

    .line 507
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda10;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected reportSoftInputIsVisible(Z)V
    .locals 1

    .line 512
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda4;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Z)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected reportSoftInputSelection(II)V
    .locals 1

    .line 502
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda3;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;II)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected reportSoftInputStr(Ljava/lang/String;IZ)V
    .locals 1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 483
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->hideSoftInput()V

    .line 485
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda8;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;ZLjava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected resetSoftInput()V
    .locals 1

    const/4 v0, 0x0

    .line 386
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mSoftInput:Lcom/unity3d/player/a/o;

    return-void
.end method

.method resumeUnity()V
    .locals 3

    .line 274
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayer;->resumeUnity()V

    .line 276
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda18;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    .line 278
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    .line 166
    sget-object v1, Lcom/unity3d/player/E;->b:Lcom/unity3d/player/E;

    .line 205
    iget-object v0, v0, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    const/16 v2, 0x8dd

    invoke-static {v0, v2, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public runningOnMainThread()Z
    .locals 2

    .line 316
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method sendSurfaceChangedEvent()V
    .locals 2

    .line 159
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isNativeInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    .line 164
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->m_MainThread:Lcom/unity3d/player/F;

    .line 200
    iget-object v1, v1, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method protected setCharacterLimit(I)V
    .locals 1

    .line 458
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected setHideInputField(Z)V
    .locals 1

    .line 466
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda14;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Z)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setMainSurfaceViewAspectRatio(F)V
    .locals 1

    .line 301
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 303
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda12;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;F)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setOnHandleFocusListener(Lcom/unity3d/player/a/v;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mOnHandleFocusListener:Lcom/unity3d/player/a/v;

    return-void
.end method

.method protected setSelection(II)V
    .locals 1

    .line 474
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda17;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;II)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected setSoftInputStr(Ljava/lang/String;)V
    .locals 1

    .line 450
    new-instance v0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda9;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected showSoftInput(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 15

    .line 328
    const-string v0, "Timeout ("

    new-instance v14, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x0

    invoke-direct {v14, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 329
    new-instance v1, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda13;

    move-object v3, p0

    move-object v2, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-direct/range {v1 .. v14}, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda13;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;IZZZZLjava/lang/String;IZZLjava/util/concurrent/Semaphore;)V

    invoke-virtual {p0, v1}, Lcom/unity3d/player/UnityPlayer;->postOnUiThread(Ljava/lang/Runnable;)V

    const/4 v1, 0x6

    .line 356
    :try_start_0
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getSoftInputTimeout()J

    move-result-wide v3

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v14, v3, v4, v5}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 358
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getSoftInputTimeout()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ms) while waiting softinput showing operation."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    .line 363
    :catch_0
    const-string v0, "UI thread got interrupted while waiting softinput showing operation."

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method shutdown()V
    .locals 1

    .line 611
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeDone()Z

    move-result v0

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mProcessKillRequested:Z

    .line 612
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayer;->shutdown()V

    return-void
.end method

.method updateGLDisplay(ILandroid/view/Surface;)V
    .locals 1

    .line 169
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService;->mMainDisplayOverride:Z

    if-eqz v0, :cond_0

    return-void

    .line 171
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->updateDisplayInternal(ILandroid/view/Surface;)Z

    return-void
.end method
