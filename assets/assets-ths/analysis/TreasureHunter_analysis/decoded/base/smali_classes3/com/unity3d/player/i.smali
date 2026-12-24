.class public final Lcom/unity3d/player/i;
.super Landroid/media/AudioDeviceCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/AudioDeviceObserver;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/AudioDeviceObserver;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/unity3d/player/i;->a:Lcom/unity3d/player/AudioDeviceObserver;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 21
    iget-object p1, p0, Lcom/unity3d/player/i;->a:Lcom/unity3d/player/AudioDeviceObserver;

    invoke-static {p1}, Lcom/unity3d/player/AudioDeviceObserver;->-$$Nest$fgetb(Lcom/unity3d/player/AudioDeviceObserver;)Z

    .line 26
    invoke-virtual {p1}, Lcom/unity3d/player/AudioDeviceObserver;->AndroidAudioDeviceListChanged()V

    return-void
.end method

.method public final onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 32
    iget-object p1, p0, Lcom/unity3d/player/i;->a:Lcom/unity3d/player/AudioDeviceObserver;

    invoke-static {p1}, Lcom/unity3d/player/AudioDeviceObserver;->-$$Nest$fgetb(Lcom/unity3d/player/AudioDeviceObserver;)Z

    .line 37
    invoke-virtual {p1}, Lcom/unity3d/player/AudioDeviceObserver;->AndroidAudioDeviceListChanged()V

    return-void
.end method
