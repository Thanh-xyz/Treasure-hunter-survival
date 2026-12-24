.class public final synthetic Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final synthetic f$1:Ljava/util/concurrent/Semaphore;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;->f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;->f$1:Ljava/util/concurrent/Semaphore;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;->f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda16;->f$1:Ljava/util/concurrent/Semaphore;

    invoke-static {v0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->$r8$lambda$vG1tk1EK8UpQUuiPZjAje_MqLH4(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;)V

    return-void
.end method
