.class public final synthetic Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/UnityPlayer;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayer;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;->f$0:Lcom/unity3d/player/UnityPlayer;

    iput p2, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;->f$0:Lcom/unity3d/player/UnityPlayer;

    iget v1, p0, Lcom/unity3d/player/UnityPlayer$$ExternalSyntheticLambda11;->f$1:F

    invoke-static {v0, v1}, Lcom/unity3d/player/UnityPlayer;->$r8$lambda$JOVmZ9B98tqyCGpxlYVlFevYVxw(Lcom/unity3d/player/UnityPlayer;F)V

    return-void
.end method
