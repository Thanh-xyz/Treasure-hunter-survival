.class public final Lcom/unity3d/player/O;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/UnityPlayer;

.field public b:Landroid/content/Context;

.field public c:Lcom/unity3d/player/N;

.field public final d:Ljava/util/concurrent/Semaphore;

.field public final e:Ljava/util/concurrent/locks/ReentrantLock;

.field public f:Lcom/unity3d/player/VideoPlayer;

.field public g:I

.field public h:Z

.field public i:Z


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    .line 18
    iput-object v0, p0, Lcom/unity3d/player/O;->b:Landroid/content/Context;

    .line 21
    new-instance v1, Ljava/util/concurrent/Semaphore;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v1, p0, Lcom/unity3d/player/O;->d:Ljava/util/concurrent/Semaphore;

    .line 22
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    .line 24
    iput-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    const/4 v0, 0x2

    .line 25
    iput v0, p0, Lcom/unity3d/player/O;->g:I

    .line 26
    iput-boolean v2, p0, Lcom/unity3d/player/O;->h:Z

    .line 27
    iput-boolean v2, p0, Lcom/unity3d/player/O;->i:Z

    .line 31
    iput-object p1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 125
    iget-object v1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1, v0}, Lcom/unity3d/player/UnityPlayer;->removeViewFromPlayer(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/unity3d/player/O;->i:Z

    .line 127
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/VideoPlayer;->destroyPlayer()V

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    .line 129
    iget-object v0, p0, Lcom/unity3d/player/O;->c:Lcom/unity3d/player/N;

    if-eqz v0, :cond_0

    .line 130
    invoke-interface {v0}, Lcom/unity3d/player/N;->a()V

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->onResume()V

    return-void
.end method

.method public final synthetic a(I)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 61
    iput p1, p0, Lcom/unity3d/player/O;->g:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 63
    iget-boolean v0, p0, Lcom/unity3d/player/O;->i:Z

    if-eqz v0, :cond_0

    .line 65
    new-instance v0, Lcom/unity3d/player/O$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/unity3d/player/O$$ExternalSyntheticLambda5;-><init>(Lcom/unity3d/player/O;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/O;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 73
    iget-object p1, p0, Lcom/unity3d/player/O;->d:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 74
    :cond_1
    iget-object p1, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public final synthetic a(Ljava/lang/String;IIIZJJ)V
    .locals 13

    .line 45
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v0, :cond_0

    const/4 p1, 0x5

    .line 48
    const-string v0, "Video already playing"

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    const/4 p1, 0x2

    .line 49
    iput p1, p0, Lcom/unity3d/player/O;->g:I

    .line 50
    iget-object p1, p0, Lcom/unity3d/player/O;->d:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    .line 57
    :cond_0
    new-instance v0, Lcom/unity3d/player/VideoPlayer;

    iget-object v1, p0, Lcom/unity3d/player/O;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    new-instance v12, Lcom/unity3d/player/O$$ExternalSyntheticLambda4;

    invoke-direct {v12, p0}, Lcom/unity3d/player/O$$ExternalSyntheticLambda4;-><init>(Lcom/unity3d/player/O;)V

    move-object v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    move-wide/from16 v10, p8

    invoke-direct/range {v0 .. v12}, Lcom/unity3d/player/VideoPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;IIIZJJLcom/unity3d/player/L;)V

    iput-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    .line 78
    iget-object p1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p1

    .line 79
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 80
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;IIIZJJLcom/unity3d/player/N;)Z
    .locals 11

    .line 38
    iget-object v0, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    move-object/from16 v0, p11

    .line 39
    iput-object v0, p0, Lcom/unity3d/player/O;->c:Lcom/unity3d/player/N;

    .line 40
    iput-object p1, p0, Lcom/unity3d/player/O;->b:Landroid/content/Context;

    .line 41
    iget-object p1, p0, Lcom/unity3d/player/O;->d:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->drainPermits()I

    const/4 p1, 0x2

    .line 42
    iput p1, p0, Lcom/unity3d/player/O;->g:I

    .line 43
    new-instance v0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/O;Ljava/lang/String;IIIZJJ)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/O;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p2, 0x0

    .line 87
    :try_start_0
    iget-object p3, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 88
    iget-object p3, p0, Lcom/unity3d/player/O;->d:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p3}, Ljava/util/concurrent/Semaphore;->acquire()V

    .line 89
    iget-object p3, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 90
    iget p3, p0, Lcom/unity3d/player/O;->g:I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eq p3, p1, :cond_0

    const/4 p2, 0x1

    .line 95
    :catch_0
    :cond_0
    new-instance p1, Lcom/unity3d/player/O$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/unity3d/player/O$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/O;)V

    invoke-virtual {p0, p1}, Lcom/unity3d/player/O;->runOnUiThread(Ljava/lang/Runnable;)V

    if-eqz p2, :cond_1

    .line 97
    iget p1, p0, Lcom/unity3d/player/O;->g:I

    const/4 p3, 0x3

    if-eq p1, p3, :cond_1

    .line 100
    new-instance p1, Lcom/unity3d/player/O$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/unity3d/player/O$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/player/O;)V

    invoke-virtual {p0, p1}, Lcom/unity3d/player/O;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 111
    :cond_1
    new-instance p1, Lcom/unity3d/player/O$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/unity3d/player/O$$ExternalSyntheticLambda3;-><init>(Lcom/unity3d/player/O;)V

    invoke-virtual {p0, p1}, Lcom/unity3d/player/O;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 117
    :goto_0
    iget-object p1, p0, Lcom/unity3d/player/O;->e:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p2
.end method

.method public final synthetic b()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->onPause()V

    return-void
.end method

.method public final synthetic c()V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 104
    iget-object v1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/unity3d/player/UnityPlayer;->addViewToPlayer(Landroid/view/View;Z)Z

    .line 105
    iput-boolean v2, p0, Lcom/unity3d/player/O;->i:Z

    .line 106
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method public final d()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 125
    iget-object v1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1, v0}, Lcom/unity3d/player/UnityPlayer;->removeViewFromPlayer(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/unity3d/player/O;->i:Z

    .line 127
    iget-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/VideoPlayer;->destroyPlayer()V

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lcom/unity3d/player/O;->f:Lcom/unity3d/player/VideoPlayer;

    .line 129
    iget-object v0, p0, Lcom/unity3d/player/O;->c:Lcom/unity3d/player/N;

    if-eqz v0, :cond_0

    .line 130
    invoke-interface {v0}, Lcom/unity3d/player/N;->a()V

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->onResume()V

    return-void
.end method

.method public runOnUiThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/unity3d/player/O;->b:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 178
    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    const/4 p1, 0x5

    .line 182
    const-string v0, "Not running from an Activity; Ignoring execution request..."

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method
