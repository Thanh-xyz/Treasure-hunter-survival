.class public Lcom/unity3d/player/Camera2Wrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/a/n;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lcom/unity3d/player/n;

.field public c:Landroid/hardware/camera2/CameraManager;

.field public d:Lcom/unity3d/player/o;


# direct methods
.method static bridge synthetic -$$Nest$mnativeCameraAvailable(Lcom/unity3d/player/Camera2Wrapper;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/Camera2Wrapper;->nativeCameraAvailable()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    .line 15
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->c:Landroid/hardware/camera2/CameraManager;

    .line 16
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->d:Lcom/unity3d/player/o;

    .line 20
    iput-object p1, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    .line 21
    invoke-direct {p0}, Lcom/unity3d/player/Camera2Wrapper;->initCamera2Jni()V

    return-void
.end method

.method private final native initCamera2Jni()V
.end method

.method private final native nativeCameraAvailable()V
.end method

.method private final native nativeCameraDisconnected()V
.end method

.method private final native nativeFrameReady(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V
.end method

.method private final native nativeSurfaceTextureReady(Ljava/lang/Object;)V
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 168
    invoke-direct {p0}, Lcom/unity3d/player/Camera2Wrapper;->nativeCameraDisconnected()V

    return-void
.end method

.method public final a(Ljava/lang/Object;)V
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/unity3d/player/Camera2Wrapper;->nativeSurfaceTextureReady(Ljava/lang/Object;)V

    return-void
.end method

.method public final a(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;III)V
    .locals 0

    .line 158
    invoke-direct/range {p0 .. p6}, Lcom/unity3d/player/Camera2Wrapper;->nativeFrameReady(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->c:Landroid/hardware/camera2/CameraManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/unity3d/player/Camera2Wrapper;->d:Lcom/unity3d/player/o;

    if-eqz v1, :cond_0

    .line 57
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraManager;->unregisterAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    :cond_0
    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->d:Lcom/unity3d/player/o;

    .line 59
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->c:Landroid/hardware/camera2/CameraManager;

    .line 27
    invoke-virtual {p0}, Lcom/unity3d/player/Camera2Wrapper;->closeCamera2()V

    return-void
.end method

.method public closeCamera2()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {v0}, Lcom/unity3d/player/n;->a()V

    :cond_0
    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    return-void
.end method

.method public getCamera2Count()I
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    .line 126
    invoke-static {v0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method public getCamera2FocalLengthEquivalent(I)I
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/unity3d/player/n;->a(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method public getCamera2Resolutions(I)[I
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/unity3d/player/n;->b(Landroid/content/Context;I)[I

    move-result-object p1

    return-object p1
.end method

.method public getCamera2SensorOrientation(I)I
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/unity3d/player/n;->c(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method public getFrameSizeCamera2()Landroid/graphics/Rect;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, v0, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    return-object v0

    .line 120
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0
.end method

.method public initializeCamera2(IIIIILandroid/view/Surface;)Z
    .locals 9

    .line 95
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    if-eqz v0, :cond_3

    .line 35
    iget-object v1, p0, Lcom/unity3d/player/Camera2Wrapper;->d:Lcom/unity3d/player/o;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    invoke-static {v0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->c:Landroid/hardware/camera2/CameraManager;

    if-nez v0, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    new-instance v0, Lcom/unity3d/player/o;

    invoke-direct {v0, p0}, Lcom/unity3d/player/o;-><init>(Lcom/unity3d/player/Camera2Wrapper;)V

    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->d:Lcom/unity3d/player/o;

    .line 51
    iget-object v1, p0, Lcom/unity3d/player/Camera2Wrapper;->c:Landroid/hardware/camera2/CameraManager;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0, v2}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 98
    :goto_0
    sget-object v0, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    .line 74
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->QUINCE_TART_SUPPORT:Z

    if-eqz v0, :cond_2

    .line 77
    new-instance v0, Lcom/unity3d/player/a/k;

    invoke-direct {v0, p0}, Lcom/unity3d/player/a/k;-><init>(Lcom/unity3d/player/a/n;)V

    goto :goto_1

    .line 81
    :cond_2
    new-instance v0, Lcom/unity3d/player/n;

    invoke-direct {v0, p0}, Lcom/unity3d/player/n;-><init>(Lcom/unity3d/player/a/n;)V

    :goto_1
    move-object v1, v0

    .line 98
    iput-object v1, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    .line 99
    iget-object v2, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move-object v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/unity3d/player/n;->a(Landroid/content/Context;IIIIILandroid/view/Surface;)Z

    move-result p1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public isCamera2AutoFocusPointSupported(I)Z
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/unity3d/player/n;->d(Landroid/content/Context;I)Z

    move-result p1

    return p1
.end method

.method public isCamera2FrontFacing(I)Z
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/unity3d/player/n;->e(Landroid/content/Context;I)Z

    move-result p1

    return p1
.end method

.method public pauseCamera2()V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-eqz v0, :cond_0

    .line 144
    invoke-virtual {v0}, Lcom/unity3d/player/n;->c()V

    :cond_0
    return-void
.end method

.method public setAutoFocusPoint(FF)Z
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 389
    iget v2, v0, Lcom/unity3d/player/n;->h:I

    if-lez v2, :cond_2

    .line 391
    iget-boolean v2, v0, Lcom/unity3d/player/n;->m:Z

    if-nez v2, :cond_1

    .line 393
    iput p1, v0, Lcom/unity3d/player/n;->i:F

    .line 394
    iput p2, v0, Lcom/unity3d/player/n;->j:F

    .line 395
    iget-object p1, v0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter p1

    .line 397
    :try_start_0
    iget-object p2, v0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p2, :cond_0

    iget p2, v0, Lcom/unity3d/player/n;->A:I

    const/4 v1, 0x2

    if-eq p2, v1, :cond_0

    .line 399
    invoke-virtual {v0}, Lcom/unity3d/player/n;->e()V

    .line 401
    :cond_0
    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_1
    const/4 p1, 0x5

    .line 406
    const-string p2, "Camera2: Setting manual focus point already started."

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_2
    return v1
.end method

.method public startCamera2()V
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0}, Lcom/unity3d/player/n;->g()V

    :cond_0
    return-void
.end method

.method public stopCamera2()V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/n;

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {v0}, Lcom/unity3d/player/n;->h()V

    :cond_0
    return-void
.end method
