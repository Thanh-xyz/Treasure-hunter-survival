.class public final Lcom/unity3d/player/F;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final b:Ljava/util/concurrent/CountDownLatch;

.field public c:Landroid/os/Handler;

.field public d:Z

.field public e:Z

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 17
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/unity3d/player/F;->b:Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/unity3d/player/F;->d:Z

    .line 20
    iput-boolean v0, p0, Lcom/unity3d/player/F;->e:Z

    const/4 v1, 0x2

    .line 21
    iput v1, p0, Lcom/unity3d/player/F;->f:I

    .line 22
    iput v0, p0, Lcom/unity3d/player/F;->g:I

    const/4 v0, 0x5

    .line 27
    iput v0, p0, Lcom/unity3d/player/F;->j:I

    .line 31
    iput-object p1, p0, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 37
    const-string v0, "UnityMain"

    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 39
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/unity3d/player/D;

    invoke-direct {v2, p0}, Lcom/unity3d/player/D;-><init>(Lcom/unity3d/player/F;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    .line 146
    iget-object v0, p0, Lcom/unity3d/player/F;->b:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 147
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
