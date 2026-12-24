.class public final synthetic Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/UnityPlayer;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;->f$0:Lcom/unity3d/player/UnityPlayer;

    iput-boolean p2, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;->f$0:Lcom/unity3d/player/UnityPlayer;

    iget-boolean v1, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda14;->f$1:Z

    invoke-static {v0, v1}, Lcom/unity3d/player/UnityPlayer;->$r8$lambda$gMbTjrEKS2Xa6_ZRBOGbXy0q7G8(Lcom/unity3d/player/UnityPlayer;Z)V

    return-void
.end method
