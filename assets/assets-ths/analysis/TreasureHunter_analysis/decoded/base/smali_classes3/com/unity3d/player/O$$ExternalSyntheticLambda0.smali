.class public final synthetic Lcom/unity3d/player/O$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/O;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Z

.field public final synthetic f$6:J

.field public final synthetic f$7:J


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/O;Ljava/lang/String;IIIZJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/O;

    iput-object p2, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$3:I

    iput p5, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$4:I

    iput-boolean p6, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$5:Z

    iput-wide p7, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$6:J

    iput-wide p9, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$7:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/O;

    iget-object v1, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$3:I

    iget v4, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$4:I

    iget-boolean v5, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$5:Z

    iget-wide v6, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$6:J

    iget-wide v8, p0, Lcom/unity3d/player/O$$ExternalSyntheticLambda0;->f$7:J

    invoke-virtual/range {v0 .. v9}, Lcom/unity3d/player/O;->a(Ljava/lang/String;IIIZJJ)V

    return-void
.end method
