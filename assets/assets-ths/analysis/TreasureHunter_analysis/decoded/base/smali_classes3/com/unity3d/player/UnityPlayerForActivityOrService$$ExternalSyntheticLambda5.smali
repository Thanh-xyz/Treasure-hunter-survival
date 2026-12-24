.class public final synthetic Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/view/Surface;

.field public final synthetic f$3:Ljava/util/concurrent/Semaphore;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput p2, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$2:Landroid/view/Surface;

    iput-object p4, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$3:Ljava/util/concurrent/Semaphore;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$0:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iget v1, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$2:Landroid/view/Surface;

    iget-object v3, p0, Lcom/unity3d/player/UnityPlayerForActivityOrService$$ExternalSyntheticLambda5;->f$3:Ljava/util/concurrent/Semaphore;

    invoke-static {v0, v1, v2, v3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->$r8$lambda$NK7VBOKntLpZqsbinezlzoLwXY8(Lcom/unity3d/player/UnityPlayerForActivityOrService;ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V

    return-void
.end method
