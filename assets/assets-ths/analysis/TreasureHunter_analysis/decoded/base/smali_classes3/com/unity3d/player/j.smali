.class public final Lcom/unity3d/player/j;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/n;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/n;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    .line 698
    iget-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    const/4 v0, 0x3

    iput v0, p1, Lcom/unity3d/player/n;->A:I

    const/4 p1, 0x6

    .line 699
    const-string v0, "Camera2: CaptureSession configuration failed."

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 700
    iget-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    iget-object p1, p1, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/a/n;

    check-cast p1, Lcom/unity3d/player/Camera2Wrapper;

    invoke-virtual {p1}, Lcom/unity3d/player/Camera2Wrapper;->a()V

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 4

    .line 673
    const-string v0, "Camera2: "

    iget-object v1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    iget-object v2, v1, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    if-nez v2, :cond_0

    goto :goto_2

    .line 678
    :cond_0
    iget-object v1, v1, Lcom/unity3d/player/n;->t:Ljava/lang/Object;

    monitor-enter v1

    .line 680
    :try_start_0
    iget-object v2, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    iput-object p1, v2, Lcom/unity3d/player/n;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 683
    :try_start_1
    iget-object p1, v2, Lcom/unity3d/player/n;->b:Landroid/hardware/camera2/CameraDevice;

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    iput-object p1, v2, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 684
    iget-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    iget-object v2, p1, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object p1, p1, Lcom/unity3d/player/n;->w:Landroid/view/Surface;

    invoke-virtual {v2, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 685
    iget-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    iget-object v2, p1, Lcom/unity3d/player/n;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object p1, p1, Lcom/unity3d/player/n;->n:Landroid/util/Range;

    invoke-virtual {v2, v3, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 686
    iget-object p1, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/n;

    invoke-virtual {p1}, Lcom/unity3d/player/n;->f()V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 690
    :goto_0
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 692
    :goto_1
    monitor-exit v1

    :goto_2
    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
