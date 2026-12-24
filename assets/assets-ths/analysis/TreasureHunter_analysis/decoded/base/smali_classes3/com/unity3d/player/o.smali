.class public final Lcom/unity3d/player/o;
.super Landroid/hardware/camera2/CameraManager$AvailabilityCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/Camera2Wrapper;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/Camera2Wrapper;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/unity3d/player/o;->a:Lcom/unity3d/player/Camera2Wrapper;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$AvailabilityCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCameraAvailable(Ljava/lang/String;)V
    .locals 0

    .line 48
    iget-object p1, p0, Lcom/unity3d/player/o;->a:Lcom/unity3d/player/Camera2Wrapper;

    invoke-static {p1}, Lcom/unity3d/player/Camera2Wrapper;->-$$Nest$mnativeCameraAvailable(Lcom/unity3d/player/Camera2Wrapper;)V

    return-void
.end method
