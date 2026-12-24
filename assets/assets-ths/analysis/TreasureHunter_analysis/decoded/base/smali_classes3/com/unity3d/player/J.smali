.class public final Lcom/unity3d/player/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Z

.field public b:Z

.field public final synthetic c:Ljava/util/concurrent/Semaphore;

.field public final synthetic d:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final synthetic e:Lcom/unity3d/player/UnityPlayerForActivityOrService;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/util/concurrent/Semaphore;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/unity3d/player/J;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput-object p2, p0, Lcom/unity3d/player/J;->c:Ljava/util/concurrent/Semaphore;

    iput-object p3, p0, Lcom/unity3d/player/J;->d:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 405
    iput-boolean p1, p0, Lcom/unity3d/player/J;->a:Z

    .line 406
    iput-boolean p1, p0, Lcom/unity3d/player/J;->b:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    .line 424
    iput-boolean v0, p0, Lcom/unity3d/player/J;->a:Z

    .line 410
    iget-boolean v0, p0, Lcom/unity3d/player/J;->b:Z

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lcom/unity3d/player/J;->c:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_0
    return-void
.end method

.method public final a(Z)V
    .locals 0

    const/4 p1, 0x1

    .line 420
    iput-boolean p1, p0, Lcom/unity3d/player/J;->b:Z

    .line 410
    iget-boolean p1, p0, Lcom/unity3d/player/J;->a:Z

    if-eqz p1, :cond_0

    .line 412
    iget-object p1, p0, Lcom/unity3d/player/J;->c:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_0
    return-void
.end method

.method public final run()V
    .locals 2

    .line 417
    iget-object v0, p0, Lcom/unity3d/player/J;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/o;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 419
    iget-object v0, p0, Lcom/unity3d/player/J;->d:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    new-instance v1, Lcom/unity3d/player/J$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/unity3d/player/J$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/J;)V

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->setOnHandleFocusListener(Lcom/unity3d/player/a/v;)V

    .line 423
    iget-object v0, p0, Lcom/unity3d/player/J;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/o;

    move-result-object v0

    new-instance v1, Lcom/unity3d/player/J$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/unity3d/player/J$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/J;)V

    invoke-interface {v0, v1}, Lcom/unity3d/player/a/o;->a(Lcom/unity3d/player/a/x;)V

    .line 427
    iget-object v0, p0, Lcom/unity3d/player/J;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mdismissSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    :cond_0
    return-void
.end method
