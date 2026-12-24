.class Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;
.super Ljava/lang/Object;
.source "GAHealth.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gameanalytics/sdk/health/GAHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FPSSampleTask"
.end annotation


# instance fields
.field private _parent:Lcom/gameanalytics/sdk/health/GAHealth;

.field final synthetic this$0:Lcom/gameanalytics/sdk/health/GAHealth;


# direct methods
.method public constructor <init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;->this$0:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput-object p2, p0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 6

    .line 155
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->-$$Nest$fgetcustomFPSTracker(Lcom/gameanalytics/sdk/health/GAHealth;)Lcom/gameanalytics/sdk/health/IFpsTracker;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInForeground()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->-$$Nest$fgetcustomFPSTracker(Lcom/gameanalytics/sdk/health/GAHealth;)Lcom/gameanalytics/sdk/health/IFpsTracker;

    move-result-object v0

    invoke-interface {v0}, Lcom/gameanalytics/sdk/health/IFpsTracker;->getFPS()F

    move-result v0

    float-to-int v0, v0

    const/4 v1, 0x0

    .line 158
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 159
    iget-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-static {v1}, Lcom/gameanalytics/sdk/health/GAHealth;->-$$Nest$fgetfpsTable(Lcom/gameanalytics/sdk/health/GAHealth;)[J

    move-result-object v1

    aget-wide v2, v1, v0

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    aput-wide v2, v1, v0

    :cond_0
    const-wide/16 v0, 0x3e8

    .line 162
    invoke-static {v0, v1, p0}, Lcom/gameanalytics/sdk/threading/GAThreading;->queueTimedTask(JLcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 167
    const-string v0, "GAHealthFpsSample"

    return-object v0
.end method
