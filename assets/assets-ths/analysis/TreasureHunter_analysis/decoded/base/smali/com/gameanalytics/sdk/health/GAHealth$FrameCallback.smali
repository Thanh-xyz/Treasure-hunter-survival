.class Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;
.super Ljava/lang/Object;
.source "GAHealth.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gameanalytics/sdk/health/GAHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FrameCallback"
.end annotation


# instance fields
.field private _parent:Lcom/gameanalytics/sdk/health/GAHealth;

.field private elapsedTime:J

.field private lastFrameTime:J

.field private numFrames:J

.field final synthetic this$0:Lcom/gameanalytics/sdk/health/GAHealth;


# direct methods
.method public constructor <init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V
    .locals 2

    .line 178
    iput-object p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->this$0:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 174
    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    .line 175
    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->elapsedTime:J

    .line 176
    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->numFrames:J

    .line 179
    iput-object p2, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 9

    .line 185
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInForeground()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    .line 188
    iget-wide v3, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_0

    .line 190
    iput-wide p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    goto :goto_0

    .line 195
    :cond_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-wide v3, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    sub-long v3, p1, v3

    sget-object v5, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 196
    iput-wide p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    .line 198
    iget-wide p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->numFrames:J

    const-wide/16 v5, 0x1

    add-long/2addr p1, v5

    iput-wide p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->numFrames:J

    .line 199
    iget-wide v7, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->elapsedTime:J

    add-long/2addr v7, v3

    iput-wide v7, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->elapsedTime:J

    const-wide/16 v3, 0x3e8

    cmp-long v0, v7, v3

    if-ltz v0, :cond_2

    .line 204
    div-long/2addr v7, p1

    const-wide p1, 0x408f400000000000L    # 1000.0

    long-to-double v3, v7

    div-double/2addr p1, v3

    const-wide/high16 v3, 0x405e000000000000L    # 120.0

    .line 205
    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-int p1, p1

    .line 206
    iget-object p2, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-static {p2}, Lcom/gameanalytics/sdk/health/GAHealth;->-$$Nest$fgetfpsTable(Lcom/gameanalytics/sdk/health/GAHealth;)[J

    move-result-object p2

    aget-wide v3, p2, p1

    add-long/2addr v3, v5

    aput-wide v3, p2, p1

    .line 208
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->elapsedTime:J

    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->numFrames:J

    goto :goto_0

    .line 215
    :cond_1
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;->lastFrameTime:J

    .line 219
    :cond_2
    :goto_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
