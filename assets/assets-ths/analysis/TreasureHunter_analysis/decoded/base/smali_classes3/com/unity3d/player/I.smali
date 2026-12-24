.class public final Lcom/unity3d/player/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IPermissionRequestCallbacks;


# instance fields
.field public final a:J

.field public final synthetic b:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public constructor <init>(JLcom/unity3d/player/UnityPlayer;)V
    .locals 0

    .line 710
    iput-object p3, p0, Lcom/unity3d/player/I;->b:Lcom/unity3d/player/UnityPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 711
    iput-wide p1, p0, Lcom/unity3d/player/I;->a:J

    return-void
.end method


# virtual methods
.method public final synthetic a(Z)V
    .locals 2

    .line 742
    iget-wide v0, p0, Lcom/unity3d/player/I;->a:J

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->permissionResponseToNative(JZ)V

    return-void
.end method

.method public final b(Z)V
    .locals 4

    .line 740
    iget-wide v0, p0, Lcom/unity3d/player/I;->a:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    .line 742
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/I;->b:Lcom/unity3d/player/UnityPlayer;

    new-instance v1, Lcom/unity3d/player/I$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/unity3d/player/I$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/I;Z)V

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThreadIfRunning(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onPermissionResult([Ljava/lang/String;[I)V
    .locals 2

    .line 717
    array-length p1, p2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/4 p1, 0x6

    .line 726
    const-string p2, "Only a single permission request is supported"

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void

    .line 723
    :cond_0
    aget p1, p2, v0

    if-ne p1, v1, :cond_1

    move v0, v1

    .line 730
    :cond_1
    invoke-virtual {p0, v0}, Lcom/unity3d/player/I;->b(Z)V

    return-void
.end method
