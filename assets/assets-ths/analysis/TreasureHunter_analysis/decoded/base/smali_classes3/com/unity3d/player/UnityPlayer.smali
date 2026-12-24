.class public abstract Lcom/unity3d/player/UnityPlayer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/player/UnityPlayer$a;
    }
.end annotation


# static fields
.field private static final ARCORE_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.arcore-enable"

.field private static final AUTO_REPORT_FULLY_DRAWN_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.auto-report-fully-drawn"

.field private static final AUTO_SET_GAME_STATE_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.auto-set-game-state"

.field private static final RUN_WITHOUT_FOCUS:Ljava/lang/String; = "unity.run-without-focus"

.field private static final SPLASH_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.splash-enable"

.field private static final SPLASH_MODE_METADATA_NAME:Ljava/lang/String; = "unity.splash-mode"

.field public static currentActivity:Landroid/app/Activity;

.field public static currentContext:Landroid/content/Context;


# instance fields
.field mActivity:Landroid/app/Activity;

.field mContext:Landroid/content/Context;

.field private mContextType:Lcom/unity3d/player/a/l;

.field mHandler:Landroid/os/Handler;

.field private mInitialScreenOrientation:I

.field private mIsFullscreen:Z

.field mNaturalOrientation:I

.field private mOrientationListener:Landroid/view/OrientationEventListener;

.field mQuitting:Z

.field mState:Lcom/unity3d/player/a/I;

.field private mVideoPlayerProxy:Lcom/unity3d/player/O;

.field private m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

.field private m_AccessibilityDelegate:Lcom/unity3d/player/UnityAccessibilityDelegateBase;

.field m_AddPhoneCallListener:Z

.field private m_AudioDeviceObserver:Lcom/unity3d/player/AudioDeviceObserver;

.field private m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

.field private m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

.field private m_ClipboardManager:Landroid/content/ClipboardManager;

.field private m_Cursor:Lcom/unity3d/player/A;

.field private m_DeferredPauseForRunWithoutFocus:Z

.field private m_FakeListener:Lcom/unity3d/player/H;

.field private m_FmodAndroidAudioManager:Lorg/fmod/FmodAndroidAudioManager;

.field private m_FrameLayout:Landroid/widget/FrameLayout;

.field private m_HFPStatus:Lcom/unity3d/player/HFPStatus;

.field private m_LastScreenBrightness:F

.field private final m_MainThreadJobs:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field private m_NetworkConnectivity:Lcom/unity3d/player/a/s;

.field private m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

.field private m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

.field private m_PermissionRequests:Ljava/util/HashMap;

.field m_PhoneCallListener:Lcom/unity3d/player/UnityPlayer$a;

.field volatile m_RunWithoutFocus:Z

.field private m_SplashScreen:Lcom/unity3d/player/a/E;

.field m_TelephonyManager:Landroid/telephony/TelephonyManager;

.field private m_UIThread:Ljava/lang/Thread;

.field protected m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

.field m_Window:Landroid/view/Window;

.field private m_WindowSupport:Lcom/unity3d/player/Q;

.field private prevConfig:Landroid/content/res/Configuration;


# direct methods
.method public static synthetic $r8$lambda$4OYD2E1GzKFcIaX4rPyHSOvVf3Y(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$restoreInsetsIfNeeded$15()V

    return-void
.end method

.method public static synthetic $r8$lambda$4TwNpGsT-gdawdb6GVDf-Jpj-JI(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$onMultiWindowModeChanged$4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$DYbk02x2m2DOpvaIOR-IHuBU3Ws(Lcom/unity3d/player/UnityPlayer;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$hideInsets$14(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$JOVmZ9B98tqyCGpxlYVlFevYVxw(Lcom/unity3d/player/UnityPlayer;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$setScreenBrightness$10(F)V

    return-void
.end method

.method public static synthetic $r8$lambda$OqdB31406TkGxZSIR4faBWAOfyY(Lcom/unity3d/player/UnityPlayer;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$startActivityIndicator$17(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$R5yoCyVFg-FaJ954WMxVvvBcuBE(Lcom/unity3d/player/UnityPlayer;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$invokeOnMainThreadIfRunning$9(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TZpFv3hJZECw3i4WwkFwWsiMHfA(Lcom/unity3d/player/UnityPlayer;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->lambda$initialize$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Wbvb1WQPWd0oeiD808rTch91YCQ(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$disableStaticSplashScreen$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$X3CQe5Umm2RNxrYZxuFv4jNMs9Q(Lcom/unity3d/player/UnityPlayer;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$showInsets$13(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZPnqIUJjual7mf694CohAHOOiPc(Lcom/unity3d/player/UnityPlayer;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$setSystemBarsBehavior$16(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$f5qZUSGehWLxA2jEjT_-ZSn8VKM(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$pauseJavaAndCallUnloadCallback$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$gMbTjrEKS2Xa6_ZRBOGbXy0q7G8(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$setRunWithoutFocus$5(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$iwR7vBiQ-QoVDNssTRGEUqzc47Q(Lcom/unity3d/player/UnityPlayer;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->lambda$dispatchOnApplyWindowInsets$12(Landroid/view/WindowInsets;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kA2j2UpxJkR_8qsFB-nezpzthAI(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$initialize$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$oPvAdEjbTS1qBzDkhBGLHq_Go9o(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$showVideoPlayer$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$z8ub_Hg3y0f56A1WPuTJYqZoUDo(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->lambda$showVideoPlayer$7()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 962
    new-instance v0, Lcom/unity3d/player/a/H;

    invoke-direct {v0}, Lcom/unity3d/player/a/H;-><init>()V

    monitor-enter v0

    .line 19
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v0, :cond_0

    .line 20
    monitor-exit v0

    return-void

    .line 23
    :cond_0
    :try_start_1
    iput-object v1, v0, Lcom/unity3d/player/a/H;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 24
    const-string v1, "Unknown"

    iput-object v1, v0, Lcom/unity3d/player/a/H;->b:Ljava/lang/String;

    .line 26
    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 963
    monitor-exit v0

    throw v1
.end method

.method protected constructor <init>(Landroid/content/Context;Lcom/unity3d/player/a/l;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .locals 6

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mHandler:Landroid/os/Handler;

    const/4 v0, -0x1

    .line 75
    iput v0, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    const/4 v1, 0x1

    .line 76
    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayer;->mIsFullscreen:Z

    .line 77
    new-instance v2, Lcom/unity3d/player/a/I;

    invoke-direct {v2}, Lcom/unity3d/player/a/I;-><init>()V

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v2, 0x0

    .line 78
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    .line 79
    iput v0, p0, Lcom/unity3d/player/UnityPlayer;->mNaturalOrientation:I

    const/4 v3, 0x0

    .line 98
    iput-boolean v3, p0, Lcom/unity3d/player/UnityPlayer;->m_AddPhoneCallListener:Z

    .line 99
    new-instance v4, Lcom/unity3d/player/UnityPlayer$a;

    invoke-direct {v4, p0}, Lcom/unity3d/player/UnityPlayer$a;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    iput-object v4, p0, Lcom/unity3d/player/UnityPlayer;->m_PhoneCallListener:Lcom/unity3d/player/UnityPlayer$a;

    .line 105
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    .line 106
    new-instance v4, Lcom/unity3d/player/H;

    invoke-direct {v4}, Lcom/unity3d/player/H;-><init>()V

    iput-object v4, p0, Lcom/unity3d/player/UnityPlayer;->m_FakeListener:Lcom/unity3d/player/H;

    .line 108
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    .line 109
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    .line 110
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    .line 111
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    .line 112
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_FmodAndroidAudioManager:Lorg/fmod/FmodAndroidAudioManager;

    .line 113
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioDeviceObserver:Lcom/unity3d/player/AudioDeviceObserver;

    .line 115
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/a/s;

    .line 116
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    .line 119
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_Cursor:Lcom/unity3d/player/A;

    .line 122
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    const/high16 v4, 0x7fc00000    # Float.NaN

    .line 125
    iput v4, p0, Lcom/unity3d/player/UnityPlayer;->m_LastScreenBrightness:F

    .line 127
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_AccessibilityDelegate:Lcom/unity3d/player/UnityAccessibilityDelegateBase;

    .line 129
    iput-boolean v3, p0, Lcom/unity3d/player/UnityPlayer;->m_DeferredPauseForRunWithoutFocus:Z

    .line 132
    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_MainThreadJobs:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 154
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_UIThread:Ljava/lang/Thread;

    .line 155
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    .line 156
    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mContextType:Lcom/unity3d/player/a/l;

    .line 157
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "unity.run-without-focus"

    invoke-virtual {p0, v2, p2}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p0, Lcom/unity3d/player/UnityPlayer;->m_RunWithoutFocus:Z

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p0

    .line 158
    :goto_0
    iput-object p3, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    .line 159
    invoke-static {p1}, Lcom/unity3d/player/UnityPlayer;->getUnityNativeLibraryPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 84
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p3

    .line 85
    instance-of v2, p3, Lcom/unity3d/player/a/H;

    if-eqz v2, :cond_3

    .line 87
    check-cast p3, Lcom/unity3d/player/a/H;

    move v2, v0

    move v3, v2

    :goto_1
    add-int/lit8 v4, v2, 0x1

    const/16 v5, 0x2f

    .line 102
    invoke-virtual {p2, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ne v4, v0, :cond_2

    if-gez v3, :cond_1

    .line 106
    const-string p2, "Unknown"

    goto :goto_2

    :cond_1
    add-int/2addr v3, v1

    .line 107
    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 87
    :goto_2
    iput-object p2, p3, Lcom/unity3d/player/a/H;->b:Ljava/lang/String;

    goto :goto_3

    :cond_2
    move v3, v2

    move v2, v4

    goto :goto_1

    .line 161
    :cond_3
    :goto_3
    sput-object p1, Lcom/unity3d/player/UnityPlayer;->currentContext:Landroid/content/Context;

    .line 162
    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_5

    .line 164
    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz p1, :cond_4

    .line 166
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    .line 167
    :cond_4
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    sput-object p1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 168
    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    :cond_5
    return-void
.end method

.method private GetGlViewContentDescription(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 320
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "game_view_content_description"

    const-string v3, "string"

    invoke-virtual {v1, v2, v3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_0

    .line 363
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Native libraries not loaded - dropping message for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "."

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x5

    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void

    :cond_0
    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    .line 369
    :cond_1
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    :goto_0
    invoke-static {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->nativeUnitySendMessage(Ljava/lang/String;Ljava/lang/String;[B)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static clamp(FFF)F
    .locals 0

    .line 1566
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static native clearMicrophonePermissionCache()V
.end method

.method private developmentPlayerInitialize()V
    .locals 0

    return-void
.end method

.method private getARCoreEnabled()Z
    .locals 3

    .line 1225
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "unity.arcore-enable"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private getActivityInfo()Landroid/content/pm/ActivityInfo;
    .locals 3

    .line 1177
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    return-object v0
.end method

.method private getNaturalOrientation(I)I
    .locals 3

    .line 275
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    if-ne v0, v1, :cond_1

    :cond_0
    if-eq p1, v1, :cond_4

    :cond_1
    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    :cond_2
    if-ne p1, v1, :cond_3

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private getProcessName()Ljava/lang/String;
    .locals 5

    .line 1150
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 1151
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 1152
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 1159
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 1161
    iget v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v4, v0, :cond_1

    .line 1163
    iget-object v0, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    return-object v0

    :cond_2
    return-object v2
.end method

.method private getScreenBrightness()F
    .locals 4

    .line 1594
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 1596
    :cond_0
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_2

    .line 1602
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1601
    const-string v1, "screen_brightness"

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1606
    sget-boolean v1, Lcom/unity3d/player/PlatformSupport;->PIE_SUPPORT:Z

    if-eqz v1, :cond_1

    int-to-double v0, v0

    .line 1610
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x4033cf9db22d0e56L    # 19.811

    mul-double/2addr v0, v2

    const-wide v2, 0x4022d26e978d4fdfL    # 9.411

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 1611
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0

    :cond_1
    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    :cond_2
    return v0
.end method

.method private getSystemBarsBehavior()I
    .locals 1

    .line 1696
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 1698
    :cond_0
    invoke-virtual {v0}, Lcom/unity3d/player/Q;->b()I

    move-result v0

    return v0
.end method

.method private static getUnityNativeLibraryPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 1053
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    return-object p0
.end method

.method private hideInsets(I)V
    .locals 1

    if-eqz p1, :cond_1

    .line 1667
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1669
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda18;-><init>(Lcom/unity3d/player/UnityPlayer;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private final native initJni(Landroid/content/Context;ILjava/lang/String;)V
.end method

.method private isWindowTranslucent()Z
    .locals 3

    .line 338
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 340
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v2, 0x1010058

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 341
    invoke-virtual {v0, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    .line 342
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return v1
.end method

.method private synthetic lambda$disableStaticSplashScreen$2()V
    .locals 2

    .line 331
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/E;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 332
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/E;

    return-void
.end method

.method private synthetic lambda$dispatchOnApplyWindowInsets$12(Landroid/view/WindowInsets;)V
    .locals 0

    .line 1652
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeOnApplyWindowInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method private synthetic lambda$hideInsets$14(I)V
    .locals 1

    .line 1669
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/Q;->a(I)V

    return-void
.end method

.method private synthetic lambda$initialize$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 205
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->finish()V

    return-void
.end method

.method private synthetic lambda$initialize$1()V
    .locals 14

    .line 238
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 239
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v11, 0x0

    const/16 v12, 0x101

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x0

    move-wide v3, v1

    invoke-direct/range {v0 .. v12}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    move-object v13, v0

    .line 240
    new-instance v0, Landroid/view/KeyEvent;

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v12}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 242
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 243
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    return-void
.end method

.method private synthetic lambda$invokeOnMainThreadIfRunning$9(Ljava/lang/Runnable;)V
    .locals 1

    .line 1488
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1489
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$onMultiWindowModeChanged$4(Z)V
    .locals 0

    .line 881
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeOnMultiWindowModeChanged(Z)V

    return-void
.end method

.method private synthetic lambda$pauseJavaAndCallUnloadCallback$11()V
    .locals 1

    .line 1623
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    const/4 v0, 0x0

    .line 1624
    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->windowFocusChanged(Z)V

    .line 1625
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    invoke-interface {v0}, Lcom/unity3d/player/IUnityPlayerLifecycleEvents;->onUnityPlayerUnloaded()V

    return-void
.end method

.method static synthetic lambda$permissionResponse$3(Lcom/unity3d/player/PermissionRequest;[Ljava/lang/String;[I)V
    .locals 0

    .line 840
    invoke-virtual {p0, p1, p2}, Lcom/unity3d/player/PermissionRequest;->permissionResponse([Ljava/lang/String;[I)V

    return-void
.end method

.method private lambda$restoreInsetsIfNeeded$15()V
    .locals 3

    .line 1680
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    .line 185
    iget v1, v0, Lcom/unity3d/player/Q;->c:I

    .line 186
    invoke-virtual {v0, v1}, Lcom/unity3d/player/Q;->c(I)V

    .line 35
    invoke-virtual {v0}, Lcom/unity3d/player/Q;->f()I

    move-result v1

    invoke-virtual {v0}, Lcom/unity3d/player/Q;->e()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v0}, Lcom/unity3d/player/Q;->a()I

    move-result v2

    or-int/2addr v1, v2

    .line 187
    iget v2, v0, Lcom/unity3d/player/Q;->c:I

    not-int v2, v2

    and-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/unity3d/player/Q;->a(I)V

    return-void
.end method

.method static synthetic lambda$setLaunchURL$6(Ljava/lang/String;)V
    .locals 0

    .line 1081
    invoke-static {p0}, Lcom/unity3d/player/UnityPlayer;->nativeSetLaunchURL(Ljava/lang/String;)V

    return-void
.end method

.method private lambda$setRunWithoutFocus$5(Z)V
    .locals 1

    .line 910
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_RunWithoutFocus:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 912
    :cond_0
    iput-boolean p1, p0, Lcom/unity3d/player/UnityPlayer;->m_RunWithoutFocus:Z

    .line 914
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shouldRunWithoutFocus()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 37
    iget-boolean v0, p1, Lcom/unity3d/player/a/I;->a:Z

    if-nez v0, :cond_1

    .line 47
    iget-boolean p1, p1, Lcom/unity3d/player/a/I;->c:Z

    if-nez p1, :cond_1

    .line 915
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic lambda$setScreenBrightness$10(F)V
    .locals 1

    .line 1585
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1586
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 1587
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private synthetic lambda$setSystemBarsBehavior$16(I)V
    .locals 1

    .line 1690
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/Q;->b(I)V

    return-void
.end method

.method private synthetic lambda$showInsets$13(I)V
    .locals 1

    .line 1661
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/Q;->c(I)V

    return-void
.end method

.method private synthetic lambda$showVideoPlayer$7()V
    .locals 1

    const/4 v0, 0x0

    .line 1111
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    return-void
.end method

.method private synthetic lambda$showVideoPlayer$8()V
    .locals 2

    .line 1116
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeIsAutorotationOn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 1118
    iget v1, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$startActivityIndicator$17(I)V
    .locals 2

    .line 1706
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/a/a;->a(Landroid/app/Activity;Landroid/widget/FrameLayout;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1709
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception when opening Activity Indicator "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method static lambda$stopActivityIndicator$18()V
    .locals 3

    .line 27
    :try_start_0
    sget-object v0, Lcom/unity3d/player/a/a;->b:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_2

    .line 35
    sget-object v1, Lcom/unity3d/player/a/a;->c:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 36
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 38
    sget-object v1, Lcom/unity3d/player/a/a;->b:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 39
    sget-object v1, Lcom/unity3d/player/a/a;->c:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 41
    sput-object v0, Lcom/unity3d/player/a/a;->b:Landroid/widget/ProgressBar;

    .line 42
    sput-object v0, Lcom/unity3d/player/a/a;->c:Landroid/view/View;

    :cond_1
    const/4 v0, -0x1

    .line 44
    sput v0, Lcom/unity3d/player/a/a;->d:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 1721
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception when hiding Activity Indicator "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method private static loadNative(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 995
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/libmain.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1001
    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->load(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_1

    .line 1007
    :catch_1
    :try_start_1
    const-string v1, "main"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1019
    :goto_0
    invoke-static {p0}, Lcom/unity3d/player/NativeLoader;->load(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    .line 9
    sput-boolean p0, Lcom/unity3d/player/a/I;->f:Z

    .line 1028
    const-string p0, ""

    return-object p0

    :cond_0
    const/4 p0, 0x6

    .line 1025
    const-string v0, "NativeLoader.load failure, Unity libraries were not loaded."

    invoke-static {p0, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-object v0

    .line 1016
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/unity3d/player/UnityPlayer;->logLoadLibMainError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_2
    move-exception p0

    .line 1012
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/unity3d/player/UnityPlayer;->logLoadLibMainError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static logLoadLibMainError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 967
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to load \'libmain.so\'\n\n"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    .line 969
    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-object p0
.end method

.method private final native nativeApplicationUnload()V
.end method

.method private final native nativeHidePreservedContent()V
.end method

.method private final native nativeInjectEvent(Landroid/view/InputEvent;I)Z
.end method

.method private final native nativeIsAutorotationOn()Z
.end method

.method private final native nativeOnApplyWindowInsets(Landroid/view/WindowInsets;)V
.end method

.method private static native nativeSetLaunchURL(Ljava/lang/String;)V
.end method

.method private static native nativeUnitySendMessage(Ljava/lang/String;Ljava/lang/String;[B)V
.end method

.method private final native nativeViewPaddingChanged(IIIII)V
.end method

.method private pauseJavaAndCallUnloadCallback()V
    .locals 1

    .line 1621
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda17;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static native permissionResponseToNative(JZ)V
.end method

.method private static preloadJavaPlugins()V
    .locals 3

    .line 977
    :try_start_0
    const-string v0, "com.unity3d.JavaPluginPreloader"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 985
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Java class preloading failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :catch_1
    return-void
.end method

.method private releasePointerCapture()V
    .locals 1

    .line 1555
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Cursor:Lcom/unity3d/player/A;

    invoke-virtual {v0}, Lcom/unity3d/player/A;->c()V

    return-void
.end method

.method private requestPointerCapture()V
    .locals 1

    .line 1549
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Cursor:Lcom/unity3d/player/A;

    invoke-virtual {v0}, Lcom/unity3d/player/A;->d()V

    return-void
.end method

.method private requestUserAuthorization(Ljava/lang/String;J)V
    .locals 3

    if-eqz p1, :cond_1

    .line 696
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-eqz v1, :cond_0

    .line 700
    new-instance v1, Lcom/unity3d/player/I;

    invoke-direct {v1, p2, p3, p0}, Lcom/unity3d/player/I;-><init>(JLcom/unity3d/player/UnityPlayer;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 p2, 0x1

    .line 701
    new-array p2, p2, [Ljava/lang/String;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    invoke-static {v0, p2, v1}, Lcom/unity3d/player/UnityPermissions;->requestUserPermissions(Landroid/content/Context;[Ljava/lang/String;Lcom/unity3d/player/IPermissionRequestCallbacks;)V

    :cond_1
    return-void
.end method

.method private restoreInsetsIfNeeded()V
    .locals 1

    .line 1678
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-eqz v0, :cond_1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->RED_VELVET_CAKE_SUPPORT:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1680
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private runningOnUIThread()Z
    .locals 2

    .line 1524
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_UIThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private setBackButtonLeavesApp(Z)V
    .locals 1

    .line 1561
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    .line 41
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->registerOnBackPressedCallback()V

    return-void

    .line 43
    :cond_0
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->unregisterOnBackPressedCallback()V

    :cond_1
    return-void
.end method

.method private setScreenBrightness(F)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const v0, 0x3d23d70a    # 0.04f

    .line 1577
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/unity3d/player/UnityPlayer;->clamp(FFF)F

    move-result p1

    .line 1580
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/unity3d/player/UnityPlayer;->m_LastScreenBrightness:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_1

    goto :goto_0

    .line 1582
    :cond_1
    iput p1, p0, Lcom/unity3d/player/UnityPlayer;->m_LastScreenBrightness:F

    .line 1583
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;-><init>(Lcom/unity3d/player/UnityPlayer;F)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setSystemBarsBehavior(I)V
    .locals 1

    .line 1687
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-nez v0, :cond_0

    return-void

    .line 1690
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda9;-><init>(Lcom/unity3d/player/UnityPlayer;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private shouldRunWithoutFocus()Z
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/unity3d/player/MultiWindowSupport;->isInMultiWindowMode(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_RunWithoutFocus:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private showInsets(I)V
    .locals 1

    if-eqz p1, :cond_1

    .line 1658
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1661
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/UnityPlayer;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private startActivityIndicator(I)V
    .locals 1

    .line 1704
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda8;-><init>(Lcom/unity3d/player/UnityPlayer;I)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->postOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private stopActivityIndicator()V
    .locals 1

    .line 1716
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda13;-><init>()V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->postOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private supportsWindowInsetController()Z
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->RED_VELVET_CAKE_SUPPORT:Z

    return v0
.end method

.method private swapViews(Landroid/view/View;Landroid/view/View;)V
    .locals 5

    .line 1298
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 47
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->c:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1300
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1304
    :goto_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v2

    if-eqz v2, :cond_3

    if-eqz p1, :cond_2

    .line 1307
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v2, :cond_2

    .line 1309
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 1310
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1311
    :cond_1
    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1312
    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 1313
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    if-eqz p2, :cond_3

    .line 1318
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-ne p1, v2, :cond_3

    const/16 p1, 0x8

    .line 1320
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1321
    invoke-virtual {v2, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    if-eqz v0, :cond_4

    .line 1328
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBeResumed()V

    :cond_4
    return-void
.end method

.method private static unloadNative()V
    .locals 2

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_0

    return-void

    .line 1034
    :cond_0
    invoke-static {}, Lcom/unity3d/player/NativeLoader;->unload()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 14
    sput-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    return-void

    .line 1035
    :cond_1
    new-instance v0, Ljava/lang/UnsatisfiedLinkError;

    const-string v1, "Unable to unload libraries from libmain.so"

    invoke-direct {v0, v1}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized addPermissionRequest(Lcom/unity3d/player/PermissionRequest;)V
    .locals 4

    monitor-enter p0

    .line 751
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 752
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    :cond_0
    const/4 v0, 0x1

    move v1, v0

    .line 756
    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 757
    iget-object v3, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 759
    iget-object v3, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    invoke-virtual {v3, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 761
    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    if-ne v2, v0, :cond_1

    .line 762
    invoke-virtual {p1}, Lcom/unity3d/player/PermissionRequest;->getPermissionNames()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/unity3d/player/UnityPlayer;->requestPermissionsFromActivity([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected addPhoneCallListener()V
    .locals 3

    const/4 v0, 0x1

    .line 944
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AddPhoneCallListener:Z

    .line 945
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_TelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_PhoneCallListener:Lcom/unity3d/player/UnityPlayer$a;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    return-void
.end method

.method public addViewToPlayer(Landroid/view/View;Z)Z
    .locals 4

    .line 1336
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1340
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz p2, :cond_1

    move-object v3, v2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 1341
    :goto_0
    invoke-direct {p0, p1, v3}, Lcom/unity3d/player/UnityPlayer;->swapViews(Landroid/view/View;Landroid/view/View;)V

    .line 1343
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v3, 0x1

    if-ne p1, v0, :cond_2

    move p1, v3

    goto :goto_1

    :cond_2
    move p1, v1

    :goto_1
    if-eqz p2, :cond_3

    .line 1344
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-nez p2, :cond_3

    move p2, v3

    goto :goto_2

    :cond_3
    move p2, v1

    .line 1345
    :goto_2
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, v0, :cond_4

    move v0, v3

    goto :goto_3

    :cond_4
    move v0, v1

    :goto_3
    if-eqz p1, :cond_6

    if-nez p2, :cond_5

    if-eqz v0, :cond_6

    :cond_5
    move v1, v3

    :cond_6
    if-nez v1, :cond_8

    const/4 v2, 0x6

    if-nez p1, :cond_7

    .line 1351
    const-string p1, "addViewToPlayer: Failure adding view to hierarchy"

    invoke-static {v2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_7
    if-nez p2, :cond_8

    if-nez v0, :cond_8

    .line 1356
    const-string p1, "addViewToPlayer: Failure removing old view from hierarchy"

    invoke-static {v2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_8
    return v1
.end method

.method protected applySurfaceViewSettings(Landroid/view/SurfaceView;)V
    .locals 2

    .line 348
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->isWindowTranslucent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 350
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, -0x3

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    const/4 v0, 0x1

    .line 351
    invoke-virtual {p1, v0}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    return-void

    .line 355
    :cond_0
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    const/4 v0, -0x1

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->setFormat(I)V

    return-void
.end method

.method protected canPauseUnity()Z
    .locals 2

    .line 596
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 84
    iget-boolean v1, v0, Lcom/unity3d/player/a/I;->b:Z

    if-nez v1, :cond_1

    .line 47
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->c:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method protected canResumeUnity()Z
    .locals 5

    .line 611
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 612
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shouldRunWithoutFocus()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 615
    :goto_0
    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 72
    iget-boolean v3, v2, Lcom/unity3d/player/a/I;->e:Z

    const/4 v4, 0x1

    if-nez v3, :cond_1

    move v0, v4

    .line 79
    :cond_1
    sget-boolean v3, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v3, :cond_3

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean v0, v2, Lcom/unity3d/player/a/I;->a:Z

    if-eqz v0, :cond_3

    :goto_1
    iget-boolean v0, v2, Lcom/unity3d/player/a/I;->c:Z

    if-nez v0, :cond_3

    iget-boolean v0, v2, Lcom/unity3d/player/a/I;->b:Z

    if-nez v0, :cond_3

    return v4

    :cond_3
    return v1
.end method

.method abstract cleanupResourcesForDestroy()V
.end method

.method public configurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 862
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->prevConfig:Landroid/content/res/Configuration;

    invoke-virtual {v0, p1}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v0

    and-int/lit16 v1, v0, 0x100

    if-nez v1, :cond_0

    and-int/lit16 v1, v0, 0x400

    if-nez v1, :cond_0

    and-int/lit16 v1, v0, 0x800

    if-nez v1, :cond_0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_1

    .line 867
    :cond_0
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeHidePreservedContent()V

    .line 869
    :cond_1
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->prevConfig:Landroid/content/res/Configuration;

    .line 872
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    if-eqz v0, :cond_3

    .line 168
    iget-object v1, v0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 169
    iget-object v1, v0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_2

    .line 170
    invoke-virtual {v1}, Lcom/unity3d/player/VideoPlayer;->updateVideoLayout()V

    .line 171
    :cond_2
    iget-object v0, v0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 875
    :cond_3
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AccessibilityDelegate:Lcom/unity3d/player/UnityAccessibilityDelegateBase;

    if-eqz v0, :cond_4

    .line 876
    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityAccessibilityDelegateBase;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_4
    return-void
.end method

.method public destroy()V
    .locals 2

    .line 441
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 443
    invoke-virtual {v0}, Lcom/unity3d/player/Camera2Wrapper;->b()V

    .line 444
    iput-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    .line 447
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    if-eqz v0, :cond_1

    .line 449
    invoke-virtual {v0}, Lcom/unity3d/player/HFPStatus;->b()V

    .line 450
    iput-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    .line 453
    :cond_1
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_FmodAndroidAudioManager:Lorg/fmod/FmodAndroidAudioManager;

    if-eqz v0, :cond_2

    .line 454
    invoke-virtual {v0, v1}, Lorg/fmod/FmodAndroidAudioManager;->setActivity(Landroid/app/Activity;)V

    .line 456
    :cond_2
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioDeviceObserver:Lcom/unity3d/player/AudioDeviceObserver;

    if-eqz v0, :cond_3

    .line 457
    invoke-virtual {v0}, Lcom/unity3d/player/AudioDeviceObserver;->b()V

    .line 459
    :cond_3
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/a/s;

    if-eqz v0, :cond_4

    .line 461
    invoke-virtual {v0}, Lcom/unity3d/player/a/s;->a()V

    .line 462
    iput-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/a/s;

    .line 465
    :cond_4
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    if-eqz v0, :cond_5

    .line 65
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->unregisterOnBackPressedCallback()V

    .line 468
    iput-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    :cond_5
    const/4 v0, 0x1

    .line 471
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    .line 472
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 47
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->c:Z

    if-nez v0, :cond_6

    .line 473
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    .line 475
    :cond_6
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->cleanupResourcesForDestroy()V

    .line 477
    invoke-static {}, Lcom/unity3d/player/UnityPlayer;->unloadNative()V

    return-void
.end method

.method protected disableLogger()V
    .locals 1

    const/4 v0, 0x1

    .line 1267
    sput-boolean v0, Lcom/unity3d/player/a/q;->a:Z

    return-void
.end method

.method disableStaticSplashScreen()V
    .locals 1

    .line 325
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 329
    :cond_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda16;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method dispatchFrameLayoutPadding()V
    .locals 8

    .line 1637
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getViewForPadding()Landroid/view/View;

    move-result-object v0

    .line 19
    sget-boolean v1, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 1640
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    const/4 v3, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/unity3d/player/UnityPlayer;->nativeViewPaddingChanged(IIIII)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected dispatchOnApplyWindowInsets(Landroid/view/WindowInsets;)V
    .locals 2

    .line 1647
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getContextType()Lcom/unity3d/player/a/l;

    move-result-object v0

    sget-object v1, Lcom/unity3d/player/a/l;->b:Lcom/unity3d/player/a/l;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 19
    :cond_0
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 1652
    :cond_1
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda5;-><init>(Lcom/unity3d/player/UnityPlayer;Landroid/view/WindowInsets;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected executeMainThreadJobs()V
    .locals 1

    .line 1496
    :goto_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_MainThreadJobs:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1497
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method finish()V
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 385
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method getActivity()Landroid/app/Activity;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .locals 3

    .line 1172
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    return-object v0
.end method

.method getAutoReportFullyDrawnEnabled()Z
    .locals 3

    .line 1248
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "unity.auto-report-fully-drawn"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method getAutoSetGameStateEnabled()Z
    .locals 3

    .line 1234
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "unity.auto-set-game-state"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method protected getClipboardText()Ljava/lang/String;
    .locals 2

    .line 1064
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ClipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1066
    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method getContextType()Lcom/unity3d/player/a/l;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContextType:Lcom/unity3d/player/a/l;

    return-object v0
.end method

.method public getFrameLayout()Landroid/widget/FrameLayout;
    .locals 1

    .line 1533
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_FrameLayout:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method protected getKeyboardLayout()Ljava/lang/String;
    .locals 3

    .line 1502
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1503
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getCurrentInputMethodSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1507
    :cond_0
    invoke-static {v0}, Lcom/unity3d/player/a/p;->a(Landroid/view/inputmethod/InputMethodSubtype;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1508
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 1512
    :cond_1
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getMode()Ljava/lang/String;

    move-result-object v1

    .line 1513
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getExtraValue()Ljava/lang/String;

    move-result-object v0

    .line 1514
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getLaunchURL()Ljava/lang/String;
    .locals 2

    .line 1072
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1074
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1075
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1
.end method

.method getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    .line 1181
    invoke-virtual {p0, p1, p2, v0}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 4

    .line 1197
    const-string v0, "Mismatched type for metadata key \'"

    :try_start_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v1, :cond_0

    .line 1198
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    if-eqz p2, :cond_1

    .line 1201
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    .line 1203
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'. Expected "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", got "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logWarning(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :cond_1
    return-object v1

    :catch_0
    move-exception v0

    .line 1210
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logWarning(Ljava/lang/String;)V

    :cond_2
    if-eqz p3, :cond_4

    if-eqz p2, :cond_3

    .line 1216
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_3
    const-string p3, "<null>"

    .line 1214
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Metadata with key \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' could not be retrieved, returning default value \'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unity3d/player/a/q;->logWarning(Ljava/lang/String;)V

    :cond_4
    return-object p2
.end method

.method protected getNetworkConnectivity()I
    .locals 2

    .line 847
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/a/s;

    if-eqz v0, :cond_0

    .line 84
    iget v0, v0, Lcom/unity3d/player/a/s;->b:I

    return v0

    .line 851
    :cond_0
    new-instance v0, Lcom/unity3d/player/a/s;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/unity3d/player/a/s;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/a/s;

    .line 84
    iget v0, v0, Lcom/unity3d/player/a/s;->b:I

    return v0
.end method

.method public getNetworkProxySettings(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1405
    const-string v0, "http:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1408
    const-string p1, "http.proxyHost"

    const-string v0, "http.proxyPort"

    goto :goto_0

    .line 1411
    :cond_0
    const-string v0, "https:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1414
    const/4 p1, 0x0

    sget-object p1, Lcom/google/android/gms/ads/wr/GjjyrYjvBZO;->ZLWDcTS:Ljava/lang/String;

    const-string v0, "https.proxyPort"

    .line 1419
    :goto_0
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1420
    const-string v2, ""

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1422
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1423
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1424
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1425
    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1426
    :cond_2
    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object p1

    const-string v0, "http.nonProxyHosts"

    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1427
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0xa

    .line 1428
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1429
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    return-object v1
.end method

.method getSplashEnabled()Z
    .locals 2

    .line 1221
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "unity.splash-enable"

    invoke-virtual {p0, v1, v0}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method protected getSplashMode()I
    .locals 2

    const/4 v0, 0x0

    .line 1230
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "unity.splash-mode"

    invoke-virtual {p0, v1, v0}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method getState()Ljava/lang/String;
    .locals 4

    .line 1539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1540
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1541
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "m_AudioVolumeHandler = %b"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1542
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "m_OrientationLockListener = %b"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1543
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract getSurfaceView()Landroid/view/SurfaceView;
.end method

.method protected getUaaLLaunchProcessType()I
    .locals 2

    .line 1137
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->getProcessName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1138
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract getView()Landroid/view/View;
.end method

.method abstract getViewForPadding()Landroid/view/View;
.end method

.method getWindow()Landroid/view/Window;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    return-object v0
.end method

.method getWindowSupport()Lcom/unity3d/player/Q;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    return-object v0
.end method

.method handleDeferredPauseOnSurfaceDestroyed()V
    .locals 1

    .line 541
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_DeferredPauseForRunWithoutFocus:Z

    if-nez v0, :cond_0

    return-void

    .line 545
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    return-void
.end method

.method abstract handleFocus(Z)Z
.end method

.method abstract hidePreservedContent()V
.end method

.method protected initialize(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 174
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/unity3d/player/UnityPlayer;->initialize(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method protected initialize(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 3

    .line 179
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_FrameLayout:Landroid/widget/FrameLayout;

    .line 219
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 19
    :cond_0
    sget-boolean p1, Lcom/unity3d/player/PlatformSupport;->RED_VELVET_CAKE_SUPPORT:Z

    if-eqz p1, :cond_1

    .line 222
    new-instance p1, Lcom/unity3d/player/P;

    invoke-direct {p1, p0}, Lcom/unity3d/player/P;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    goto :goto_0

    .line 223
    :cond_1
    new-instance p1, Lcom/unity3d/player/a/J;

    invoke-direct {p1, p0}, Lcom/unity3d/player/a/J;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    .line 224
    :goto_0
    invoke-virtual {p1}, Lcom/unity3d/player/Q;->d()V

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p1, 0x0

    .line 180
    :goto_2
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    .line 181
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->prevConfig:Landroid/content/res/Configuration;

    .line 182
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->getNaturalOrientation(I)I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/UnityPlayer;->mNaturalOrientation:I

    .line 184
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getSplashEnabled()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 186
    new-instance p1, Lcom/unity3d/player/a/E;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const/4 v1, 0x3

    .line 16
    invoke-static {v1}, Lcom/unity3d/player/a/h;->b(I)[I

    move-result-object v1

    .line 186
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getSplashMode()I

    move-result v2

    aget v1, v1, v2

    invoke-direct {p1, v0, v1}, Lcom/unity3d/player/a/E;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/E;

    .line 187
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_FrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 188
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_FrameLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/E;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 191
    :cond_3
    invoke-static {p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->init(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    .line 193
    invoke-static {}, Lcom/unity3d/player/UnityPlayer;->preloadJavaPlugins()V

    .line 194
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/unity3d/player/UnityPlayer;->getUnityNativeLibraryPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unity3d/player/UnityPlayer;->loadNative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4

    const/4 p2, 0x6

    .line 201
    const-string v0, "Your hardware does not support this application."

    invoke-static {p2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 203
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 204
    const-string v0, "Failure to initialize!"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda3;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    .line 205
    const-string v2, "OK"

    invoke-virtual {p2, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Your hardware does not support this application.\n\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n Press OK to quit."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 207
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 208
    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 209
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    .line 213
    :cond_4
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContextType:Lcom/unity3d/player/a/l;

    iget v0, v0, Lcom/unity3d/player/a/l;->a:I

    invoke-direct {p0, p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;->initJni(Landroid/content/Context;ILjava/lang/String;)V

    .line 214
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 p2, 0x1

    .line 52
    iput-boolean p2, p1, Lcom/unity3d/player/a/I;->d:Z

    .line 216
    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    .line 217
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->developmentPlayerInitialize()V

    .line 219
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_TelephonyManager:Landroid/telephony/TelephonyManager;

    .line 221
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_ClipboardManager:Landroid/content/ClipboardManager;

    .line 223
    new-instance p1, Lcom/unity3d/player/Camera2Wrapper;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/unity3d/player/Camera2Wrapper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    .line 225
    new-instance p1, Lcom/unity3d/player/HFPStatus;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/unity3d/player/HFPStatus;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    .line 227
    new-instance p1, Lcom/unity3d/player/A;

    invoke-direct {p1, p0}, Lcom/unity3d/player/A;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Cursor:Lcom/unity3d/player/A;

    .line 229
    invoke-static {}, Lorg/fmod/FmodAndroidAudioManager;->getInstance()Lorg/fmod/FmodAndroidAudioManager;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_FmodAndroidAudioManager:Lorg/fmod/FmodAndroidAudioManager;

    .line 230
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lorg/fmod/FmodAndroidAudioManager;->setActivity(Landroid/app/Activity;)V

    .line 232
    new-instance p1, Lcom/unity3d/player/AudioDeviceObserver;

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/unity3d/player/AudioDeviceObserver;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioDeviceObserver:Lcom/unity3d/player/AudioDeviceObserver;

    .line 233
    invoke-virtual {p1}, Lcom/unity3d/player/AudioDeviceObserver;->a()V

    .line 235
    new-instance p1, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda4;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    .line 247
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 246
    invoke-static {v0, p2, p1}, Lcom/unity3d/player/p;->a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/a/u;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    return-void
.end method

.method protected initializeGoogleAr()Z
    .locals 2

    .line 1089
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->getARCoreEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1091
    new-instance v0, Lcom/unity3d/player/GoogleARCoreApi;

    invoke-direct {v0}, Lcom/unity3d/player/GoogleARCoreApi;-><init>()V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    .line 1093
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/GoogleARCoreApi;->initializeARCore(Landroid/app/Activity;)V

    .line 1095
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 47
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->c:Z

    if-nez v0, :cond_0

    .line 1097
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    invoke-virtual {v0}, Lcom/unity3d/player/GoogleARCoreApi;->resumeARCore()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public injectEvent(Landroid/view/InputEvent;)Z
    .locals 1

    const/4 v0, 0x0

    .line 1283
    invoke-virtual {p0, p1, v0}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;I)Z

    move-result p1

    return p1
.end method

.method public injectEvent(Landroid/view/InputEvent;I)Z
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1290
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->nativeInjectEvent(Landroid/view/InputEvent;I)Z

    move-result p1

    return p1
.end method

.method public invokeOnMainThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-nez v0, :cond_0

    return-void

    .line 1478
    :cond_0
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->runningOnUIThread()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->runningOnMainThread()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1481
    :cond_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1479
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_MainThreadJobs:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V
    .locals 1

    .line 1487
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda10;-><init>(Lcom/unity3d/player/UnityPlayer;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected isFinishing()Z
    .locals 1

    .line 1272
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 1275
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 1276
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    .line 1278
    :cond_1
    iget-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    return v0
.end method

.method isNativeInitialized()Z
    .locals 1

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 57
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected isUaaLUseCase()Z
    .locals 3

    .line 1127
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1129
    invoke-virtual {v0}, Landroid/app/Activity;->getCallingPackage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1130
    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method protected kill()V
    .locals 2

    const/4 v0, 0x4

    .line 483
    const-string v1, "Quitting process"

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 484
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method protected loadLibrary(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 928
    :try_start_0
    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method

.method public final native nativeCrashNow()V
.end method

.method protected final native nativeGetMainWindowIndex()I
.end method

.method protected final native nativeMuteMasterAudio(Z)V
.end method

.method protected final native nativeOnMultiWindowModeChanged(Z)V
.end method

.method public newIntent(Landroid/content/Intent;)V
    .locals 0

    .line 434
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->setLaunchURL(Landroid/net/Uri;)V

    return-void
.end method

.method public onMultiWindowModeChanged(ZLandroid/content/res/Configuration;)V
    .locals 0

    .line 881
    new-instance p2, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/UnityPlayer;Z)V

    invoke-virtual {p0, p2}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method abstract onOrientationChanged(II)V
.end method

.method public onPause()V
    .locals 1

    .line 517
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/unity3d/player/MultiWindowSupport;->saveMultiWindowMode(Landroid/app/Activity;)V

    .line 518
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shouldRunWithoutFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 520
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_DeferredPauseForRunWithoutFocus:Z

    return-void

    .line 524
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    return-void
.end method

.method public onResume()V
    .locals 2

    const/4 v0, 0x0

    .line 531
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_DeferredPauseForRunWithoutFocus:Z

    .line 533
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 84
    iget-boolean v1, v0, Lcom/unity3d/player/a/I;->b:Z

    if-eqz v1, :cond_0

    .line 47
    iget-boolean v0, v0, Lcom/unity3d/player/a/I;->c:Z

    if-nez v0, :cond_0

    return-void

    .line 536
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBeResumed()V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 505
    invoke-static {}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->getInstance()Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->onStart(Landroid/app/Activity;)V

    .line 507
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shouldRunWithoutFocus()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 510
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBeResumed()V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 495
    invoke-static {}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->getInstance()Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->onStop()V

    .line 497
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shouldRunWithoutFocus()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 500
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    return-void
.end method

.method public onUnityPlayerQuitted()V
    .locals 0

    return-void
.end method

.method public onUnityPlayerUnloaded()V
    .locals 0

    return-void
.end method

.method public pause()V
    .locals 0

    .line 555
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBePaused()V

    return-void
.end method

.method pauseUnity()V
    .locals 2

    .line 602
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v1, 0x0

    .line 62
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->b:Z

    const/4 v1, 0x1

    .line 42
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->c:Z

    return-void
.end method

.method public declared-synchronized permissionResponse(Landroid/app/Activity;I[Ljava/lang/String;[I)V
    .locals 8

    monitor-enter p0

    .line 789
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    if-nez v0, :cond_0

    goto :goto_0

    .line 791
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 792
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/unity3d/player/PermissionRequest;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    :goto_0
    monitor-exit p0

    return-void

    .line 795
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 798
    invoke-virtual {v0}, Lcom/unity3d/player/PermissionRequest;->getPermissionNames()[Ljava/lang/String;

    move-result-object p2

    .line 799
    array-length v1, p2

    new-array v1, v1, [I

    const/4 v2, 0x0

    move v3, v2

    .line 800
    :goto_1
    array-length v4, p3

    if-ge v3, v4, :cond_8

    .line 802
    aget-object v4, p3, v3

    move v5, v2

    .line 804
    :goto_2
    array-length v6, p2

    if-ge v5, v6, :cond_3

    .line 805
    aget-object v6, p2, v5

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    const/4 v5, -0x1

    :goto_3
    if-gez v5, :cond_4

    .line 813
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Permission not found in request: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v5, v4}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    goto :goto_6

    .line 818
    :cond_4
    aget v6, p4, v3

    if-nez v6, :cond_5

    const/4 v4, 0x1

    goto :goto_5

    .line 820
    :cond_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_6

    goto :goto_4

    .line 822
    :cond_6
    invoke-static {p1, v4}, Lcom/unity3d/player/UnityPermissions;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    :goto_4
    const/4 v4, 0x2

    goto :goto_5

    :cond_7
    const/4 v4, 0x3

    .line 827
    :goto_5
    aput v4, v1, v5

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 831
    :cond_8
    array-length p1, p2

    :goto_7
    if-ge v2, p1, :cond_a

    aget-object p3, p2, v2

    .line 833
    const-string p4, "android.permission.RECORD_AUDIO"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 835
    invoke-static {}, Lcom/unity3d/player/UnityPlayer;->clearMicrophonePermissionCache()V

    goto :goto_8

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 840
    :cond_a
    :goto_8
    new-instance p1, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda15;

    invoke-direct {p1, v0, p2, v1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda15;-><init>(Lcom/unity3d/player/PermissionRequest;[Ljava/lang/String;[I)V

    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    .line 842
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->triggerNextPermissionRequest()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method postOnUiThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 419
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public removeViewFromPlayer(Landroid/view/View;)V
    .locals 4

    .line 1365
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1369
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getView()Landroid/view/View;

    move-result-object v1

    .line 1370
    invoke-direct {p0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->swapViews(Landroid/view/View;Landroid/view/View;)V

    .line 1371
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v3

    .line 1372
    :goto_0
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    if-eqz p1, :cond_3

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x6

    if-nez p1, :cond_4

    .line 1378
    const-string p1, "removeViewFromPlayer: Failure removing view from hierarchy"

    invoke-static {v0, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_4
    if-nez v2, :cond_5

    .line 1383
    const-string p1, "removeViewFromPlayer: Failure adding old view to hierarchy"

    invoke-static {v0, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public reportError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1392
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1393
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1394
    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1396
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x6

    invoke-static {p2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method reportFullyDrawn()V
    .locals 1

    .line 1262
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->reportFullyDrawn()V

    return-void
.end method

.method public requestPermissionsFromActivity([Ljava/lang/String;I)V
    .locals 1

    .line 771
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, p1, p2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method public resume()V
    .locals 0

    .line 637
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->setupUnityToBeResumed()V

    return-void
.end method

.method resumeUnity()V
    .locals 2

    .line 626
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v1, 0x1

    .line 67
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->e:Z

    .line 62
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->b:Z

    return-void
.end method

.method runOnAnonymousThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 395
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method runOnUiThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 400
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 402
    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 406
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 408
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 412
    :cond_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public abstract runningOnMainThread()Z
.end method

.method protected saveFocusState(Z)V
    .locals 1

    .line 903
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    .line 32
    iput-boolean p1, v0, Lcom/unity3d/player/a/I;->a:Z

    return-void
.end method

.method protected setAccessibilityDelegate(Lcom/unity3d/player/UnityAccessibilityDelegateBase;)V
    .locals 0

    .line 857
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_AccessibilityDelegate:Lcom/unity3d/player/UnityAccessibilityDelegateBase;

    return-void
.end method

.method protected setClipboardText(Ljava/lang/String;)V
    .locals 1

    .line 1058
    const-string v0, "Text"

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 1059
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ClipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method setLaunchURL(Landroid/net/Uri;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1080
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1081
    :goto_0
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda12;

    invoke-direct {v0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda12;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract setMainSurfaceViewAspectRatio(F)V
.end method

.method public setRunWithoutFocus(Z)V
    .locals 1

    .line 909
    new-instance v0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;-><init>(Lcom/unity3d/player/UnityPlayer;Z)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected setupUnityToBePaused()V
    .locals 6

    const/4 v0, 0x0

    .line 560
    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_DeferredPauseForRunWithoutFocus:Z

    .line 562
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    if-eqz v1, :cond_0

    .line 564
    invoke-virtual {v1}, Lcom/unity3d/player/GoogleARCoreApi;->pauseARCore()V

    .line 567
    :cond_0
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    if-eqz v1, :cond_3

    .line 136
    iget-object v2, v1, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 137
    iget-object v2, v1, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v2, :cond_2

    .line 140
    iget v3, v1, Lcom/unity3d/player/O;->g:I

    if-nez v3, :cond_1

    .line 142
    invoke-virtual {v2}, Lcom/unity3d/player/VideoPlayer;->cancelOnPrepare()V

    goto :goto_0

    .line 145
    :cond_1
    iget-boolean v3, v1, Lcom/unity3d/player/O;->i:Z

    if-eqz v3, :cond_2

    .line 147
    invoke-virtual {v2}, Lcom/unity3d/player/VideoPlayer;->isPaused()Z

    move-result v2

    iput-boolean v2, v1, Lcom/unity3d/player/O;->h:Z

    if-nez v2, :cond_2

    .line 149
    iget-object v2, v1, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v2}, Lcom/unity3d/player/VideoPlayer;->pause()V

    .line 152
    :cond_2
    :goto_0
    iget-object v1, v1, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 570
    :cond_3
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 20
    iget-object v3, v1, Lcom/unity3d/player/AudioVolumeHandler;->a:Lcom/unity3d/player/a/g;

    .line 73
    iget-object v4, v3, Lcom/unity3d/player/a/g;->c:Lcom/unity3d/player/a/e;

    if-eqz v4, :cond_4

    .line 75
    iget-object v4, v3, Lcom/unity3d/player/a/g;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, v3, Lcom/unity3d/player/a/g;->c:Lcom/unity3d/player/a/e;

    invoke-virtual {v4, v5}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 76
    iput-object v2, v3, Lcom/unity3d/player/a/g;->c:Lcom/unity3d/player/a/e;

    .line 21
    :cond_4
    iput-object v2, v1, Lcom/unity3d/player/AudioVolumeHandler;->a:Lcom/unity3d/player/a/g;

    .line 573
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    .line 576
    :cond_5
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    if-eqz v1, :cond_7

    .line 25
    iget-object v3, v1, Lcom/unity3d/player/OrientationLockListener;->a:Lcom/unity3d/player/a/G;

    .line 56
    iget-object v4, v3, Lcom/unity3d/player/a/G;->b:Lcom/unity3d/player/a/F;

    if-eqz v4, :cond_6

    .line 58
    iget-object v4, v3, Lcom/unity3d/player/a/G;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, v3, Lcom/unity3d/player/a/G;->b:Lcom/unity3d/player/a/F;

    invoke-virtual {v4, v5}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 59
    iput-object v2, v3, Lcom/unity3d/player/a/G;->b:Lcom/unity3d/player/a/F;

    .line 26
    :cond_6
    iput-object v2, v1, Lcom/unity3d/player/OrientationLockListener;->a:Lcom/unity3d/player/a/G;

    .line 579
    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    .line 582
    :cond_7
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    if-eqz v1, :cond_9

    .line 48
    iget-object v2, v1, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    if-eqz v2, :cond_8

    const/4 v0, 0x1

    .line 53
    :cond_8
    iput-boolean v0, v1, Lcom/unity3d/player/a/u;->c:Z

    .line 54
    invoke-virtual {v1}, Lcom/unity3d/player/a/u;->unregisterOnBackPressedCallback()V

    .line 587
    :cond_9
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->canPauseUnity()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 589
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->pauseUnity()V

    :cond_a
    return-void
.end method

.method protected setupUnityToBeResumed()V
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    if-eqz v0, :cond_0

    .line 644
    invoke-virtual {v0}, Lcom/unity3d/player/GoogleARCoreApi;->resumeARCore()V

    .line 647
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v1, 0x0

    .line 42
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->c:Z

    .line 649
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    if-eqz v0, :cond_2

    .line 157
    iget-object v1, v0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 158
    iget-object v1, v0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_1

    iget-boolean v2, v0, Lcom/unity3d/player/O;->i:Z

    if-eqz v2, :cond_1

    .line 160
    iget-boolean v2, v0, Lcom/unity3d/player/O;->h:Z

    if-nez v2, :cond_1

    .line 161
    invoke-virtual {v1}, Lcom/unity3d/player/VideoPlayer;->start()V

    .line 163
    :cond_1
    iget-object v0, v0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 652
    :cond_2
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->canResumeUnity()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 653
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->resumeUnity()V

    .line 655
    :cond_3
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    if-nez v0, :cond_4

    .line 657
    new-instance v0, Lcom/unity3d/player/AudioVolumeHandler;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/unity3d/player/AudioVolumeHandler;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    .line 660
    :cond_4
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    if-nez v0, :cond_5

    .line 19
    sget-boolean v0, Lcom/unity3d/player/a/I;->f:Z

    if-eqz v0, :cond_5

    .line 663
    new-instance v0, Lcom/unity3d/player/OrientationLockListener;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/unity3d/player/OrientationLockListener;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    .line 666
    :cond_5
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/a/u;

    if-eqz v0, :cond_6

    .line 59
    iget-boolean v1, v0, Lcom/unity3d/player/a/u;->c:Z

    if-eqz v1, :cond_6

    .line 60
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->registerOnBackPressedCallback()V

    :cond_6
    return-void
.end method

.method shouldReportFullyDrawn()Z
    .locals 1

    .line 1254
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1256
    :cond_0
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getAutoReportFullyDrawnEnabled()Z

    move-result v0

    return v0
.end method

.method shouldSetGameState()Z
    .locals 2

    .line 1240
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1242
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_1

    return v1

    .line 1244
    :cond_1
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->isUaaLUseCase()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getAutoSetGameStateEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/unity3d/player/UnityGameManager;->getGameManager(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method protected showVideoPlayer(Ljava/lang/String;IIIZII)Z
    .locals 13

    .line 1108
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    if-nez v0, :cond_0

    .line 1109
    new-instance v0, Lcom/unity3d/player/O;

    invoke-direct {v0, p0}, Lcom/unity3d/player/O;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    .line 1110
    :cond_0
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/O;

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    move/from16 v0, p6

    int-to-long v8, v0

    move/from16 v0, p7

    int-to-long v10, v0

    new-instance v12, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v12, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda6;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    move-object v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-virtual/range {v1 .. v12}, Lcom/unity3d/player/O;->a(Landroid/content/Context;Ljava/lang/String;IIIZJJLcom/unity3d/player/N;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1114
    new-instance p2, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda7;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    invoke-virtual {p0, p2}, Lcom/unity3d/player/UnityPlayer;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return p1
.end method

.method shutdown()V
    .locals 2

    .line 674
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v1, 0x0

    .line 52
    iput-boolean v1, v0, Lcom/unity3d/player/a/I;->d:Z

    return-void
.end method

.method protected skipPermissionsDialog()Z
    .locals 1

    .line 685
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 687
    invoke-static {v0}, Lcom/unity3d/player/UnityPermissions;->skipPermissionsDialog(Landroid/app/Activity;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public startOrientationListener(I)Z
    .locals 4

    .line 1434
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eqz v0, :cond_0

    .line 1436
    const-string p1, "Orientation Listener already started."

    invoke-static {v2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return v1

    .line 1439
    :cond_0
    new-instance v0, Lcom/unity3d/player/G;

    iget-object v3, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v3, p1}, Lcom/unity3d/player/G;-><init>(Lcom/unity3d/player/UnityPlayer;Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    .line 1448
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->canDetectOrientation()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1450
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    invoke-virtual {p1}, Landroid/view/OrientationEventListener;->enable()V

    const/4 p1, 0x1

    return p1

    .line 1455
    :cond_1
    const-string p1, "Orientation Listener cannot detect orientation."

    invoke-static {v2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return v1
.end method

.method public stopOrientationListener()Z
    .locals 2

    .line 1462
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    if-nez v0, :cond_0

    const/4 v0, 0x5

    .line 1464
    const-string v1, "Orientation Listener was not started."

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 1468
    :cond_0
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    const/4 v0, 0x0

    .line 1469
    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    const/4 v0, 0x1

    return v0
.end method

.method protected toggleGyroscopeSensor(Z)V
    .locals 3

    .line 309
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/ads/wr/GjjyrYjvBZO;->HSxarQc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    const/16 v1, 0xb

    .line 310
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 314
    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_FakeListener:Lcom/unity3d/player/H;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 312
    invoke-virtual {v0, v2, v1, p1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    .line 314
    :cond_0
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public declared-synchronized triggerNextPermissionRequest()V
    .locals 2

    monitor-enter p0

    .line 776
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PermissionRequests:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    .line 778
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 779
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 781
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 782
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/unity3d/player/PermissionRequest;

    invoke-virtual {v1}, Lcom/unity3d/player/PermissionRequest;->getPermissionNames()[Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/unity3d/player/UnityPlayer;->requestPermissionsFromActivity([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public unload()V
    .locals 0

    .line 680
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeApplicationUnload()V

    return-void
.end method

.method public windowFocusChanged(Z)V
    .locals 1

    .line 888
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->saveFocusState(Z)V

    if-eqz p1, :cond_0

    .line 890
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_WindowSupport:Lcom/unity3d/player/Q;

    if-eqz v0, :cond_0

    .line 891
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->restoreInsetsIfNeeded()V

    .line 894
    :cond_0
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->handleFocus(Z)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 897
    :cond_1
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->canResumeUnity()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 898
    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->resumeUnity()V

    :cond_2
    :goto_0
    return-void
.end method
