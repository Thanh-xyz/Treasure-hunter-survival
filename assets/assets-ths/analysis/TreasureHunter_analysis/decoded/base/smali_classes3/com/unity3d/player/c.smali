.class public final Lcom/unity3d/player/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Ljava/util/Set;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:J

.field public final e:J

.field public final f:I

.field public final g:I


# direct methods
.method public constructor <init>(Ljava/util/Set;Ljava/lang/String;IJJII)V
    .locals 0

    .line 359
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 360
    iput-object p1, p0, Lcom/unity3d/player/c;->a:Ljava/util/Set;

    .line 361
    iput-object p2, p0, Lcom/unity3d/player/c;->b:Ljava/lang/String;

    .line 362
    iput p3, p0, Lcom/unity3d/player/c;->c:I

    .line 363
    iput-wide p4, p0, Lcom/unity3d/player/c;->d:J

    .line 364
    iput-wide p6, p0, Lcom/unity3d/player/c;->e:J

    .line 365
    iput p8, p0, Lcom/unity3d/player/c;->f:I

    .line 366
    iput p9, p0, Lcom/unity3d/player/c;->g:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 372
    iget-object v0, p0, Lcom/unity3d/player/c;->a:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;

    .line 374
    iget-object v3, p0, Lcom/unity3d/player/c;->b:Ljava/lang/String;

    iget v4, p0, Lcom/unity3d/player/c;->c:I

    iget-wide v5, p0, Lcom/unity3d/player/c;->d:J

    iget-wide v7, p0, Lcom/unity3d/player/c;->e:J

    iget v9, p0, Lcom/unity3d/player/c;->f:I

    iget v10, p0, Lcom/unity3d/player/c;->g:I

    invoke-interface/range {v2 .. v10}, Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;->onStatusUpdate(Ljava/lang/String;IJJII)V

    goto :goto_0

    :cond_0
    return-void
.end method
