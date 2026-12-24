.class Lcom/gameanalytics/sdk/GameAnalytics$25;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$mergeFields:Z

.field final synthetic val$progression01:Ljava/lang/String;

.field final synthetic val$progression02:Ljava/lang/String;

.field final synthetic val$progression03:Ljava/lang/String;

.field final synthetic val$progressionStatus:Lcom/gameanalytics/sdk/GAProgressionStatus;

.field final synthetic val$score:D


# direct methods
.method constructor <init>(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1344
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progressionStatus:Lcom/gameanalytics/sdk/GAProgressionStatus;

    iput-object p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression01:Ljava/lang/String;

    iput-object p3, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression02:Ljava/lang/String;

    iput-object p4, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression03:Ljava/lang/String;

    iput-wide p5, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$score:D

    iput-object p7, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$customFields:Ljava/util/Map;

    iput-boolean p8, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 11

    .line 1348
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x1f4

    if-lt v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v3, "Could not add progression event"

    invoke-static {v1, v0, v3}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1350
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1352
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 1354
    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progressionStatus:Lcom/gameanalytics/sdk/GAProgressionStatus;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression01:Ljava/lang/String;

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression02:Ljava/lang/String;

    iget-object v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression03:Ljava/lang/String;

    iget-wide v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$score:D

    iget-object v9, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$customFields:Ljava/util/Map;

    iget-boolean v10, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$mergeFields:Z

    invoke-static/range {v3 .. v10}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    .line 1355
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfputcurrentRetries(I)V

    :cond_1
    return-void

    .line 1362
    :cond_2
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progressionStatus:Lcom/gameanalytics/sdk/GAProgressionStatus;

    iget-object v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression01:Ljava/lang/String;

    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression02:Ljava/lang/String;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$progression03:Ljava/lang/String;

    iget-wide v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$score:D

    double-to-int v5, v5

    iget-object v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$customFields:Ljava/util/Map;

    iget-boolean v8, p0, Lcom/gameanalytics/sdk/GameAnalytics$25;->val$mergeFields:Z

    const/4 v6, 0x1

    invoke-static/range {v1 .. v8}, Lcom/gameanalytics/sdk/events/GAEvents;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1368
    const-string v0, "addProgressionEvent"

    return-object v0
.end method
