.class public Lcom/unity3d/player/UnityPlayerForRenderService;
.super Lcom/unity3d/player/UnityPlayerForActivityOrService;
.source "SourceFile"


# instance fields
.field private final a:Lcom/unity3d/player/a/C;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 20
    const-string v1, ""

    invoke-direct {p0, p1, v0, v1}, Lcom/unity3d/player/UnityPlayerForRenderService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .locals 1

    .line 25
    const-string v0, ""

    invoke-direct {p0, p1, p2, v0}, Lcom/unity3d/player/UnityPlayerForRenderService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;)V
    .locals 1

    .line 30
    new-instance v0, Lcom/unity3d/player/a/A;

    invoke-direct {v0}, Lcom/unity3d/player/a/A;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;Ljava/lang/String;Lcom/unity3d/player/a/b;)V

    .line 31
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Creating UnityPlayerForRenderService with cmdline: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    invoke-static {p2, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 32
    new-instance p1, Lcom/unity3d/player/a/C;

    invoke-direct {p1}, Lcom/unity3d/player/a/C;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayerForRenderService;->a:Lcom/unity3d/player/a/C;

    return-void
.end method


# virtual methods
.method public forwardSoftInputArea(Landroid/graphics/Rect;)V
    .locals 0

    return-void
.end method

.method public forwardSoftInputIsVisible(Z)V
    .locals 0

    .line 122
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputIsVisible(Z)V

    return-void
.end method

.method public forwardSoftInputSelection(II)V
    .locals 0

    .line 108
    invoke-super {p0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputSelection(II)V

    return-void
.end method

.method public forwardSoftInputStr(Ljava/lang/String;IZ)V
    .locals 0

    .line 101
    invoke-super {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    return-void
.end method

.method public getSoftInputListener()Lcom/unity3d/player/ISoftInputListener;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForRenderService;->a:Lcom/unity3d/player/a/C;

    .line 15
    iget-object v0, v0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    return-object v0
.end method

.method final handleFocus(Z)Z
    .locals 0

    const/4 p1, 0x1

    .line 65
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->handleFocus(Z)Z

    move-result p1

    return p1
.end method

.method public mute(Z)V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer;->m_PhoneCallListener:Lcom/unity3d/player/UnityPlayer$a;

    .line 87
    iget v0, v0, Lcom/unity3d/player/UnityPlayer$a;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 50
    :cond_0
    invoke-virtual {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeMuteMasterAudio(Z)V

    return-void
.end method

.method protected resetSoftInput()V
    .locals 0

    return-void
.end method

.method protected saveFocusState(Z)V
    .locals 1

    .line 57
    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/a/I;

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p1, Lcom/unity3d/player/a/I;->a:Z

    return-void
.end method

.method public setSoftInputListener(Lcom/unity3d/player/ISoftInputListener;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForRenderService;->a:Lcom/unity3d/player/a/C;

    .line 20
    iput-object p1, v0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    return-void
.end method

.method protected showSoftInput(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 11

    .line 78
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForRenderService;->a:Lcom/unity3d/player/a/C;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-virtual/range {v0 .. v10}, Lcom/unity3d/player/a/C;->a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V

    return-void
.end method

.method protected showVideoPlayer(Ljava/lang/String;IIIZII)Z
    .locals 0

    const/4 p1, 0x5

    .line 87
    const-string p2, "VideoPlayer Not Supported"

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
