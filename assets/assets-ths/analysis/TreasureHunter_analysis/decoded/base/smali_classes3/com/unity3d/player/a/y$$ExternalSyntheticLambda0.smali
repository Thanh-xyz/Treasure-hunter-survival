.class public final synthetic Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/a/y;

.field public final synthetic f$1:Ljava/util/concurrent/Semaphore;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/a/y;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/a/y;

    iput-object p2, p0, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Semaphore;

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/a/y;

    iget-object v1, p0, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0, v1, p1}, Lcom/unity3d/player/a/y;->a(Ljava/util/concurrent/Semaphore;I)V

    return-void
.end method
