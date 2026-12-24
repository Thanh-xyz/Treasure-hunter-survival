.class public Lcom/unity3d/player/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static B:Landroid/hardware/camera2/CameraManager;

.field public static C:[Ljava/lang/String;

.field public static final D:Ljava/util/concurrent/Semaphore;


# instance fields
.field public A:I

.field public final a:Lcom/unity3d/player/a/n;

.field public b:Landroid/hardware/camera2/CameraDevice;

.field public c:Landroid/os/HandlerThread;

.field public d:Landroid/os/Handler;

.field public e:Landroid/graphics/Rect;

.field public f:Landroid/graphics/Rect;

.field public g:I

.field public h:I

.field public i:F

.field public j:F

.field public k:I

.field public l:I

.field public m:Z

.field public n:Landroid/util/Range;

.field public o:Landroid/media/ImageReader;

.field public p:Landroid/media/Image;

.field public q:Landroid/hardware/camera2/CaptureRequest$Builder;

.field public r:Landroid/hardware/camera2/CameraCaptureSession;

.field public s:Lcom/unity3d/player/m;

.field public final t:Ljava/lang/Object;

.field public u:I

.field public v:Landroid/graphics/SurfaceTexture;

.field public w:Landroid/view/Surface;

.field public final x:Lcom/unity3d/player/k;

.field public final y:Lcom/unity3d/player/l;

.field public final z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/unity3d/player/n;->D:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/a/n;)V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    const/high16 v1, -0x40800000    # -1.0f

    .line 47
    iput v1, p0, Lcom/unity3d/player/n;->i:F

    iput v1, p0, Lcom/unity3d/player/n;->j:F

    const/4 v1, 0x0

    .line 49
    iput-boolean v1, p0, Lcom/unity3d/player/n;->m:Z

    .line 51
    iput-object v0, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    .line 54
    iput-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    .line 55
    iput-object v0, p0, Lcom/unity3d/player/n;->s:Lcom/unity3d/player/m;

    .line 56
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    .line 59
    iput-object v0, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    const/4 v0, 0x3

    .line 70
    iput v0, p0, Lcom/unity3d/player/n;->A:I

    .line 769
    new-instance v0, Lcom/unity3d/player/k;

    invoke-direct {v0, p0}, Lcom/unity3d/player/k;-><init>(Lcom/unity3d/player/n;)V

    iput-object v0, p0, Lcom/unity3d/player/n;->x:Lcom/unity3d/player/k;

    .line 803
    new-instance v0, Lcom/unity3d/player/l;

    invoke-direct {v0, p0}, Lcom/unity3d/player/l;-><init>(Lcom/unity3d/player/n;)V

    iput-object v0, p0, Lcom/unity3d/player/n;->y:Lcom/unity3d/player/l;

    .line 836
    new-instance v0, Lcom/unity3d/player/n$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/unity3d/player/n$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/n;)V

    iput-object v0, p0, Lcom/unity3d/player/n;->z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    .line 87
    iput-object p1, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    .line 249
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "CameraBackground"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    .line 250
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 251
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    return-void
.end method

.method public static a(Landroid/content/Context;I)I
    .locals 2

    const/4 v0, 0x0

    .line 176
    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 177
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    if-nez p1, :cond_0

    return v0

    .line 188
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SizeF;

    .line 190
    array-length v1, p1

    if-lez v1, :cond_1

    .line 192
    aget p1, p1, v0

    const/high16 v1, 0x42100000    # 36.0f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/util/SizeF;->getWidth()F

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    div-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    :catch_0
    move-exception p0

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_1
    return v0
.end method

.method public static b(Landroid/content/Context;I)[I
    .locals 3

    const/4 v0, 0x6

    const/4 v1, 0x0

    .line 226
    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v2

    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v2, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez p0, :cond_1

    .line 209
    const-string p0, "Camera2: configuration map is not available."

    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_0
    :goto_0
    move-object p0, v1

    goto :goto_1

    :cond_1
    const/16 p1, 0x23

    .line 212
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 213
    array-length p1, p0

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p0, :cond_4

    .line 236
    array-length p1, p0

    mul-int/lit8 p1, p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x0

    .line 237
    :goto_2
    array-length v1, p0

    if-ge v0, v1, :cond_3

    mul-int/lit8 v1, v0, 0x2

    .line 239
    aget-object v2, p0, v0

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 240
    aget-object v2, p0, v0

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    return-object p1

    :cond_4
    return-object v1

    :catch_0
    move-exception p0

    .line 230
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-object v1
.end method

.method public static c(Landroid/content/Context;I)I
    .locals 1

    .line 133
    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v0, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 134
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 138
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Camera2: CameraAccessException "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static d()V
    .locals 2

    .line 481
    sget-object v0, Lcom/unity3d/player/n;->D:Ljava/util/concurrent/Semaphore;

    monitor-enter v0

    .line 483
    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->availablePermits()I

    move-result v1

    if-nez v1, :cond_0

    .line 484
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 485
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static d(Landroid/content/Context;I)Z
    .locals 2

    const/4 v0, 0x0

    .line 161
    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 162
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    :catch_0
    move-exception p0

    .line 166
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return v0
.end method

.method public static e(Landroid/content/Context;I)Z
    .locals 2

    const/4 v0, 0x0

    .line 147
    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 148
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    :catch_0
    move-exception p0

    .line 152
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return v0
.end method

.method public static getCameraIds(Landroid/content/Context;)[Ljava/lang/String;
    .locals 2

    .line 102
    sget-object v0, Lcom/unity3d/player/n;->C:[Ljava/lang/String;

    if-nez v0, :cond_1

    .line 106
    :try_start_0
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->QUINCE_TART_SUPPORT:Z

    if-eqz v0, :cond_0

    .line 108
    invoke-static {p0}, Lcom/unity3d/player/a/k;->a(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/unity3d/player/n;->C:[Ljava/lang/String;

    goto :goto_0

    .line 112
    :cond_0
    invoke-static {p0}, Lcom/unity3d/player/n;->getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/unity3d/player/n;->C:[Ljava/lang/String;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 p0, 0x0

    .line 118
    new-array p0, p0, [Ljava/lang/String;

    sput-object p0, Lcom/unity3d/player/n;->C:[Ljava/lang/String;

    .line 121
    :cond_1
    :goto_0
    sget-object p0, Lcom/unity3d/player/n;->C:[Ljava/lang/String;

    return-object p0
.end method

.method public static getCameraManager(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;
    .locals 1

    .line 93
    sget-object v0, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    if-nez v0, :cond_0

    .line 95
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    sput-object p0, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    .line 97
    :cond_0
    sget-object p0, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 420
    iget-object v0, p0, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_0

    .line 422
    invoke-virtual {p0}, Lcom/unity3d/player/n;->h()V

    .line 423
    invoke-virtual {p0}, Lcom/unity3d/player/n;->b()V

    :cond_0
    const/4 v0, 0x0

    .line 426
    iput-object v0, p0, Lcom/unity3d/player/n;->s:Lcom/unity3d/player/m;

    .line 427
    iput-object v0, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    .line 428
    iput-object v0, p0, Lcom/unity3d/player/n;->v:Landroid/graphics/SurfaceTexture;

    .line 429
    iget-object v1, p0, Lcom/unity3d/player/n;->p:Landroid/media/Image;

    if-eqz v1, :cond_1

    .line 431
    invoke-virtual {v1}, Landroid/media/Image;->close()V

    .line 432
    iput-object v0, p0, Lcom/unity3d/player/n;->p:Landroid/media/Image;

    .line 434
    :cond_1
    iget-object v1, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    if-eqz v1, :cond_2

    .line 436
    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 437
    iput-object v0, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    .line 256
    :cond_2
    iget-object v1, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 259
    :try_start_0
    iget-object v1, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V

    .line 260
    iput-object v0, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    .line 261
    iput-object v0, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 265
    iget-object v1, p0, Lcom/unity3d/player/n;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: Interrupted while waiting for the background thread to finish "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final synthetic a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 836
    iget-object v0, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    check-cast v0, Lcom/unity3d/player/Camera2Wrapper;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/Camera2Wrapper;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public final a(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    .line 759
    iget-object v0, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 761
    :try_start_0
    iput-object v1, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    .line 762
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 763
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 764
    iput-object v1, p0, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    .line 765
    invoke-static {}, Lcom/unity3d/player/n;->d()V

    .line 766
    iget-object p1, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    check-cast p1, Lcom/unity3d/player/Camera2Wrapper;

    invoke-virtual {p1}, Lcom/unity3d/player/Camera2Wrapper;->a()V

    return-void

    :catchall_0
    move-exception p1

    .line 762
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final a(Ljava/lang/Object;)V
    .locals 5

    .line 494
    const-string v0, "Camera2: CameraAccessException "

    const-string v1, "Focus"

    if-ne p1, v1, :cond_1

    const/4 p1, 0x0

    .line 497
    iput-boolean p1, p0, Lcom/unity3d/player/n;->m:Z

    .line 498
    iget-object v1, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter v1

    .line 500
    :try_start_0
    iget-object v2, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 504
    :try_start_1
    iget-object v2, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 505
    iget-object p1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v2, "Regular"

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    .line 506
    iget-object p1, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v2, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    invoke-virtual {p0}, Lcom/unity3d/player/n;->getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v3

    iget-object v4, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {p1, v2, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 510
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 513
    :cond_0
    :goto_0
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 515
    :cond_1
    const-string v0, "Cancel focus"

    if-ne p1, v0, :cond_3

    .line 518
    iget-object p1, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter p1

    .line 520
    :try_start_3
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_2

    .line 522
    invoke-virtual {p0}, Lcom/unity3d/player/n;->f()V

    .line 524
    :cond_2
    monitor-exit p1

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final a(Landroid/content/Context;IIIIILandroid/view/Surface;)Z
    .locals 21

    move-object/from16 v1, p0

    move/from16 v0, p5

    const/4 v2, 0x6

    .line 282
    :try_start_0
    sget-object v4, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    invoke-static/range {p1 .. p1}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, p2

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v4
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_5

    .line 291
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x5

    if-ne v5, v6, :cond_0

    .line 293
    const-string v5, "Camera2: only LEGACY hardware level is supported."

    invoke-static {v7, v5}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 206
    :cond_0
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/4 v6, 0x0

    if-nez v5, :cond_1

    .line 209
    const-string v5, "Camera2: configuration map is not available."

    invoke-static {v2, v5}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    goto :goto_0

    :cond_1
    const/16 v8, 0x23

    .line 212
    invoke-virtual {v5, v8}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 213
    array-length v8, v5

    if-nez v8, :cond_2

    goto :goto_0

    :cond_2
    move-object v6, v5

    :cond_3
    :goto_0
    if-eqz v6, :cond_12

    .line 297
    array-length v5, v6

    if-nez v5, :cond_4

    goto/16 :goto_a

    :cond_4
    move/from16 v5, p3

    int-to-double v8, v5

    move/from16 v5, p4

    int-to-double v10, v5

    const/4 v5, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide v16, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 844
    :goto_1
    array-length v12, v6

    if-ge v5, v12, :cond_6

    .line 846
    aget-object v12, v6, v5

    invoke-virtual {v12}, Landroid/util/Size;->getWidth()I

    move-result v12

    .line 847
    aget-object v13, v6, v5

    invoke-virtual {v13}, Landroid/util/Size;->getHeight()I

    move-result v13

    move-wide/from16 v18, v8

    int-to-double v7, v12

    div-double v8, v18, v7

    .line 848
    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    int-to-double v2, v13

    div-double v2, v10, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    add-double/2addr v2, v7

    cmpg-double v7, v2, v16

    if-gez v7, :cond_5

    move-wide/from16 v16, v2

    move v14, v12

    move v15, v13

    :cond_5
    add-int/lit8 v5, v5, 0x1

    move-wide/from16 v8, v18

    const/4 v2, 0x6

    const/4 v7, 0x5

    goto :goto_1

    .line 857
    :cond_6
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v14, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 301
    iput-object v2, v1, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    .line 303
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/util/Range;

    if-eqz v2, :cond_11

    .line 304
    array-length v3, v2

    if-nez v3, :cond_7

    goto/16 :goto_9

    :cond_7
    const/4 v3, -0x1

    const/4 v5, 0x0

    const-wide v12, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 865
    :goto_2
    array-length v6, v2

    if-ge v5, v6, :cond_a

    .line 867
    aget-object v6, v2, v5

    invoke-virtual {v6}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 868
    aget-object v7, v2, v5

    invoke-virtual {v7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-float v8, v0

    const v10, 0x3dcccccd    # 0.1f

    add-float v11, v8, v10

    int-to-float v14, v6

    cmpl-float v11, v11, v14

    if-lez v11, :cond_8

    sub-float/2addr v8, v10

    int-to-float v10, v7

    cmpg-float v8, v8, v10

    if-gez v8, :cond_8

    goto :goto_4

    :cond_8
    sub-int v6, v0, v6

    .line 876
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    sub-int v7, v0, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    float-to-double v6, v6

    cmpg-double v8, v6, v12

    if-gez v8, :cond_9

    move v3, v5

    move-wide v12, v6

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 884
    :cond_a
    aget-object v5, v2, v3

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-le v0, v5, :cond_b

    aget-object v0, v2, v3

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    goto :goto_3

    :cond_b
    aget-object v0, v2, v3

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    :goto_3
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 311
    :goto_4
    new-instance v2, Landroid/util/Range;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    iput-object v2, v1, Lcom/unity3d/player/n;->n:Landroid/util/Range;

    .line 319
    :try_start_1
    sget-object v0, Lcom/unity3d/player/n;->D:Ljava/util/concurrent/Semaphore;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x4

    invoke-virtual {v0, v5, v6, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 321
    const-string v0, "Camera2: Timeout waiting to lock camera for opening."

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4

    const/16 v20, 0x0

    return v20

    .line 333
    :cond_c
    :try_start_2
    sget-object v3, Lcom/unity3d/player/n;->B:Landroid/hardware/camera2/CameraManager;

    invoke-virtual/range {p0 .. p2}, Lcom/unity3d/player/n;->getCameraIdToOpen(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/unity3d/player/n;->x:Lcom/unity3d/player/k;

    iget-object v10, v1, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v3, v7, v8, v10}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1

    .line 345
    :try_start_3
    invoke-virtual {v0, v5, v6, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 347
    const-string v0, "Camera2: Timeout waiting to open camera."

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/16 v20, 0x0

    return v20

    .line 350
    :cond_d
    invoke-static {}, Lcom/unity3d/player/n;->d()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 354
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while waiting to open camera "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x6

    invoke-static {v9, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :goto_5
    move/from16 v2, p6

    .line 357
    iput v2, v1, Lcom/unity3d/player/n;->u:I

    move-object/from16 v2, p7

    .line 358
    iput-object v2, v1, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    .line 367
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/unity3d/player/n;->h:I

    if-lez v0, :cond_f

    .line 370
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    .line 371
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 372
    iget-object v2, v1, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v1, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    cmpl-float v0, v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    if-lez v0, :cond_e

    const/4 v4, 0x0

    .line 375
    iput v4, v1, Lcom/unity3d/player/n;->k:I

    .line 376
    iget-object v0, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget-object v4, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Lcom/unity3d/player/n;->l:I

    goto :goto_6

    :cond_e
    const/4 v4, 0x0

    .line 380
    iput v4, v1, Lcom/unity3d/player/n;->l:I

    .line 381
    iget-object v0, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v4, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Lcom/unity3d/player/n;->k:I

    .line 383
    :goto_6
    iget-object v0, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, v1, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x14

    iput v0, v1, Lcom/unity3d/player/n;->g:I

    .line 362
    :cond_f
    iget-object v0, v1, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_10

    const/4 v3, 0x1

    goto :goto_7

    :cond_10
    const/4 v3, 0x0

    :goto_7
    return v3

    :catch_1
    move-exception v0

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_8

    :catch_3
    move-exception v0

    .line 337
    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x6

    invoke-static {v9, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 338
    invoke-static {}, Lcom/unity3d/player/n;->d()V

    const/16 v20, 0x0

    return v20

    :catch_4
    move-exception v0

    .line 327
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while trying to lock camera for opening "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x6

    invoke-static {v9, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/16 v20, 0x0

    return v20

    :cond_11
    :goto_9
    const/4 v9, 0x6

    const/16 v20, 0x0

    .line 306
    const-string v0, "Camera2: target FPS ranges are not avialable."

    invoke-static {v9, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return v20

    :cond_12
    :goto_a
    const/16 v20, 0x0

    return v20

    :catch_5
    move-exception v0

    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: CameraAccessException "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x6

    invoke-static {v9, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/16 v20, 0x0

    return v20
.end method

.method public final b()V
    .locals 7

    const/4 v0, 0x6

    .line 447
    :try_start_0
    sget-object v1, Lcom/unity3d/player/n;->D:Ljava/util/concurrent/Semaphore;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x4

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v5

    const/4 v6, 0x5

    if-nez v5, :cond_0

    .line 449
    const-string v1, "Camera2: Timeout waiting to lock camera for closing."

    invoke-static {v6, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    return-void

    .line 459
    :cond_0
    iget-object v5, p0, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v5}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 463
    :try_start_1
    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 465
    const-string v1, "Camera2: Timeout waiting to close camera."

    invoke-static {v6, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 470
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while waiting to close camera "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 472
    iput-object v0, p0, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    .line 473
    invoke-static {}, Lcom/unity3d/player/n;->d()V

    return-void

    :catch_1
    move-exception v1

    .line 455
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while trying to lock camera for closing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 4

    .line 718
    const-string v0, "Camera2: "

    iget-object v1, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter v1

    .line 720
    :try_start_0
    iget-object v2, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 724
    :try_start_1
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    const/4 v2, 0x2

    .line 725
    iput v2, p0, Lcom/unity3d/player/n;->A:I
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    .line 729
    :goto_0
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 732
    :cond_0
    :goto_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public createCaptureSession(Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V
    .locals 4

    .line 627
    iget-object v0, p0, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    iget-object v1, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    const/4 v2, 0x1

    new-array v2, v2, [Landroid/view/Surface;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1, v2}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public final e()V
    .locals 4

    .line 609
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_0

    .line 611
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    .line 612
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 613
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 614
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Cancel focus"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    .line 615
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-virtual {p0}, Lcom/unity3d/player/n;->getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 620
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final f()V
    .locals 12

    .line 569
    :try_start_0
    iget v0, p0, Lcom/unity3d/player/n;->h:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/unity3d/player/n;->i:F

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-ltz v2, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/unity3d/player/n;->j:F

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 578
    iput-boolean v0, p0, Lcom/unity3d/player/n;->m:Z

    .line 579
    iget-object v1, p0, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/unity3d/player/n;->k:I

    mul-int/lit8 v3, v2, 0x2

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget v3, p0, Lcom/unity3d/player/n;->i:F

    mul-float/2addr v1, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 580
    iget-object v2, p0, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/unity3d/player/n;->l:I

    mul-int/lit8 v4, v3, 0x2

    sub-int/2addr v2, v4

    int-to-double v4, v2

    iget v2, p0, Lcom/unity3d/player/n;->j:F

    float-to-double v6, v2

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    mul-double/2addr v8, v4

    int-to-double v2, v3

    add-double/2addr v8, v2

    double-to-int v2, v8

    .line 582
    iget v3, p0, Lcom/unity3d/player/n;->g:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, p0, Lcom/unity3d/player/n;->g:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 583
    iget v3, p0, Lcom/unity3d/player/n;->g:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/unity3d/player/n;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget v5, p0, Lcom/unity3d/player/n;->g:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, v0

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 584
    iget-object v3, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    new-array v5, v0, [Landroid/hardware/camera2/params/MeteringRectangle;

    new-instance v6, Landroid/hardware/camera2/params/MeteringRectangle;

    iget v7, p0, Lcom/unity3d/player/n;->g:I

    sub-int/2addr v1, v7

    sub-int v8, v2, v7

    mul-int/lit8 v9, v7, 0x2

    const/16 v11, 0x3e7

    move v10, v9

    move v7, v1

    invoke-direct/range {v6 .. v11}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(IIIII)V

    const/4 v1, 0x0

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 593
    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 594
    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 595
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Focus"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    .line 596
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-virtual {p0}, Lcom/unity3d/player/n;->getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    return-void

    .line 571
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 572
    iget-object v0, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Regular"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    .line 573
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_2

    .line 574
    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-virtual {p0}, Lcom/unity3d/player/n;->getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 601
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    sget-object v2, Lcom/google/android/gms/ads/wr/GjjyrYjvBZO;->esBr:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final g()V
    .locals 4

    .line 634
    iget v0, p0, Lcom/unity3d/player/n;->u:I

    .line 644
    iget-object v1, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    if-nez v1, :cond_1

    .line 638
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/unity3d/player/n;->u:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/unity3d/player/n;->v:Landroid/graphics/SurfaceTexture;

    .line 639
    iget-object v1, p0, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v3, p0, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 640
    iget-object v0, p0, Lcom/unity3d/player/n;->v:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/unity3d/player/n;->z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 641
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/unity3d/player/n;->v:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 646
    iget-object v0, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    if-nez v0, :cond_1

    .line 648
    iget-object v0, p0, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/unity3d/player/n;->e:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/16 v3, 0x23

    invoke-static {v0, v1, v3, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    .line 649
    iget-object v1, p0, Lcom/unity3d/player/n;->y:Lcom/unity3d/player/l;

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v3}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 650
    iput-object v0, p0, Lcom/unity3d/player/n;->p:Landroid/media/Image;

    .line 651
    iget-object v0, p0, Lcom/unity3d/player/n;->o:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    .line 657
    :cond_1
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_2

    .line 660
    iget v1, p0, Lcom/unity3d/player/n;->A:I

    if-ne v1, v2, :cond_3

    .line 661
    iget-object v1, p0, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-virtual {p0}, Lcom/unity3d/player/n;->getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/n;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_1

    .line 665
    :cond_2
    new-instance v0, Lcom/unity3d/player/j;

    invoke-direct {v0, p0}, Lcom/unity3d/player/j;-><init>(Lcom/unity3d/player/n;)V

    .line 704
    invoke-virtual {p0, v0}, Lcom/unity3d/player/n;->createCaptureSession(Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    :cond_3
    :goto_1
    const/4 v0, 0x1

    .line 706
    iput v0, p0, Lcom/unity3d/player/n;->A:I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    .line 710
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 711
    iget-object v0, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    check-cast v0, Lcom/unity3d/player/Camera2Wrapper;

    invoke-virtual {v0}, Lcom/unity3d/player/Camera2Wrapper;->a()V

    return-void
.end method

.method public getCameraIdToOpen(Landroid/content/Context;I)Ljava/lang/String;
    .locals 0

    .line 272
    invoke-static {p1}, Lcom/unity3d/player/n;->getCameraIds(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    return-object p1
.end method

.method public getCaptureCallback()Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .locals 1

    .line 558
    iget-object v0, p0, Lcom/unity3d/player/n;->s:Lcom/unity3d/player/m;

    if-nez v0, :cond_0

    .line 560
    new-instance v0, Lcom/unity3d/player/m;

    invoke-direct {v0, p0}, Lcom/unity3d/player/m;-><init>(Lcom/unity3d/player/n;)V

    iput-object v0, p0, Lcom/unity3d/player/n;->s:Lcom/unity3d/player/m;

    .line 562
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/n;->s:Lcom/unity3d/player/m;

    return-object v0
.end method

.method public final h()V
    .locals 4

    .line 738
    const-string v0, "Camera2: "

    iget-object v1, p0, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter v1

    .line 740
    :try_start_0
    iget-object v2, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 744
    :try_start_1
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    .line 748
    :goto_0
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 750
    :goto_1
    iget-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    const/4 v0, 0x0

    .line 751
    iput-object v0, p0, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v0, 0x3

    .line 752
    iput v0, p0, Lcom/unity3d/player/n;->A:I

    .line 754
    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
