.class public final Lcom/unity3d/player/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/F;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/F;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 6

    .line 59
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/16 v2, 0x8dd

    if-eq v0, v2, :cond_0

    return v1

    .line 62
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/unity3d/player/E;

    .line 63
    sget-object v0, Lcom/unity3d/player/E;->h:Lcom/unity3d/player/E;

    const/4 v3, 0x1

    if-ne p1, v0, :cond_6

    .line 65
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget v1, p1, Lcom/unity3d/player/F;->g:I

    sub-int/2addr v1, v3

    iput v1, p1, Lcom/unity3d/player/F;->g:I

    .line 66
    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->executeMainThreadJobs()V

    .line 68
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-boolean v1, p1, Lcom/unity3d/player/F;->d:Z

    if-nez v1, :cond_1

    return v3

    .line 73
    :cond_1
    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-boolean p1, p1, Lcom/unity3d/player/F;->e:Z

    if-nez p1, :cond_2

    return v3

    .line 76
    :cond_2
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget v1, p1, Lcom/unity3d/player/F;->j:I

    if-ltz v1, :cond_5

    if-nez v1, :cond_4

    .line 80
    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getSplashEnabled()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 82
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->disableStaticSplashScreen()V

    .line 85
    :cond_3
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->shouldReportFullyDrawn()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 87
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->reportFullyDrawn()V

    .line 91
    :cond_4
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget v1, p1, Lcom/unity3d/player/F;->j:I

    sub-int/2addr v1, v3

    iput v1, p1, Lcom/unity3d/player/F;->j:I

    .line 94
    :cond_5
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeRender()Z

    move-result p1

    if-nez p1, :cond_10

    .line 95
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->finish()V

    goto/16 :goto_1

    .line 97
    :cond_6
    sget-object v4, Lcom/unity3d/player/E;->c:Lcom/unity3d/player/E;

    if-ne p1, v4, :cond_7

    .line 99
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    goto/16 :goto_1

    .line 101
    :cond_7
    sget-object v4, Lcom/unity3d/player/E;->b:Lcom/unity3d/player/E;

    if-ne p1, v4, :cond_8

    .line 103
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput-boolean v3, p1, Lcom/unity3d/player/F;->d:Z

    goto/16 :goto_1

    .line 105
    :cond_8
    sget-object v4, Lcom/unity3d/player/E;->a:Lcom/unity3d/player/E;

    if-ne p1, v4, :cond_9

    .line 107
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput-boolean v1, p1, Lcom/unity3d/player/F;->d:Z

    goto/16 :goto_1

    .line 109
    :cond_9
    sget-object v4, Lcom/unity3d/player/E;->d:Lcom/unity3d/player/E;

    if-ne p1, v4, :cond_a

    .line 111
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput-boolean v1, p1, Lcom/unity3d/player/F;->e:Z

    goto :goto_1

    .line 113
    :cond_a
    sget-object v4, Lcom/unity3d/player/E;->e:Lcom/unity3d/player/E;

    const/4 v5, 0x3

    if-ne p1, v4, :cond_c

    .line 115
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput-boolean v3, p1, Lcom/unity3d/player/F;->e:Z

    .line 50
    iget v1, p1, Lcom/unity3d/player/F;->f:I

    if-ne v1, v5, :cond_10

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-boolean p1, p1, Lcom/unity3d/player/F;->e:Z

    if-eqz p1, :cond_10

    .line 52
    :cond_b
    :goto_0
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, v3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeFocusChanged(Z)V

    .line 53
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput v3, p1, Lcom/unity3d/player/F;->f:I

    goto :goto_1

    .line 118
    :cond_c
    sget-object v4, Lcom/unity3d/player/E;->f:Lcom/unity3d/player/E;

    if-ne p1, v4, :cond_e

    .line 120
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget v4, p1, Lcom/unity3d/player/F;->f:I

    if-ne v4, v3, :cond_d

    .line 121
    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeFocusChanged(Z)V

    .line 123
    :cond_d
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    const/4 v1, 0x2

    iput v1, p1, Lcom/unity3d/player/F;->f:I

    goto :goto_1

    .line 125
    :cond_e
    sget-object v1, Lcom/unity3d/player/E;->g:Lcom/unity3d/player/E;

    if-ne p1, v1, :cond_f

    .line 127
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iput v5, p1, Lcom/unity3d/player/F;->f:I

    .line 50
    iget-object p1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-boolean p1, p1, Lcom/unity3d/player/F;->e:Z

    if-eqz p1, :cond_10

    goto :goto_0

    .line 130
    :cond_f
    sget-object v1, Lcom/unity3d/player/E;->i:Lcom/unity3d/player/E;

    if-ne p1, v1, :cond_10

    .line 132
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-object v1, p1, Lcom/unity3d/player/F;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iget v4, p1, Lcom/unity3d/player/F;->h:I

    iget p1, p1, Lcom/unity3d/player/F;->i:I

    invoke-virtual {v1, v4, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeOrientationChanged(II)V

    .line 137
    :cond_10
    :goto_1
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget-boolean v1, p1, Lcom/unity3d/player/F;->d:Z

    if-eqz v1, :cond_11

    iget v1, p1, Lcom/unity3d/player/F;->g:I

    if-gtz v1, :cond_11

    .line 139
    iget-object p1, p1, Lcom/unity3d/player/F;->c:Landroid/os/Handler;

    invoke-static {p1, v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 140
    iget-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/F;

    iget v0, p1, Lcom/unity3d/player/F;->g:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/unity3d/player/F;->g:I

    :cond_11
    return v3
.end method
