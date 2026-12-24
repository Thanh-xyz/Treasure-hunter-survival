.class Lcom/unity3d/player/AudioDeviceObserver;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Landroid/media/AudioManager;

.field private final b:Z

.field private final c:Lcom/unity3d/player/i;


# direct methods
.method static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/AudioDeviceObserver;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/unity3d/player/AudioDeviceObserver;->b:Z

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-virtual {p0}, Lcom/unity3d/player/AudioDeviceObserver;->AndroidAudioLoggingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/unity3d/player/AudioDeviceObserver;->b:Z

    .line 16
    new-instance v0, Lcom/unity3d/player/i;

    invoke-direct {v0, p0}, Lcom/unity3d/player/i;-><init>(Lcom/unity3d/player/AudioDeviceObserver;)V

    iput-object v0, p0, Lcom/unity3d/player/AudioDeviceObserver;->c:Lcom/unity3d/player/i;

    .line 43
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/unity3d/player/AudioDeviceObserver;->a:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final native AndroidAudioDeviceListChanged()V
.end method

.method public final native AndroidAudioLoggingEnabled()Z
.end method

.method public final a()V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/unity3d/player/AudioDeviceObserver;->a:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/unity3d/player/AudioDeviceObserver;->c:Lcom/unity3d/player/i;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/unity3d/player/AudioDeviceObserver;->a:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/unity3d/player/AudioDeviceObserver;->c:Lcom/unity3d/player/i;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    return-void
.end method
