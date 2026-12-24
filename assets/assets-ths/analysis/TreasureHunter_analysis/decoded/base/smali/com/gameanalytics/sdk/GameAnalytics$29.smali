.class Lcom/gameanalytics/sdk/GameAnalytics$29;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$eventId:Ljava/lang/String;

.field final synthetic val$mergeFields:Z

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1551
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$eventId:Ljava/lang/String;

    iput-wide p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$value:D

    iput-object p4, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$customFields:Ljava/util/Map;

    iput-boolean p5, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 7

    .line 1555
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
    const-string v3, "Could not add design event"

    invoke-static {v1, v0, v3}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1557
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1559
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 1561
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$eventId:Ljava/lang/String;

    iget-wide v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$value:D

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$customFields:Ljava/util/Map;

    iget-boolean v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$mergeFields:Z

    invoke-static {v0, v2, v3, v4, v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V

    .line 1562
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfputcurrentRetries(I)V

    :cond_1
    return-void

    .line 1567
    :cond_2
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$eventId:Ljava/lang/String;

    iget-wide v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$value:D

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$customFields:Ljava/util/Map;

    iget-boolean v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$29;->val$mergeFields:Z

    const/4 v4, 0x1

    invoke-static/range {v1 .. v6}, Lcom/gameanalytics/sdk/events/GAEvents;->addDesignEvent(Ljava/lang/String;DZLjava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1573
    const-string v0, "addDesignEvent"

    return-object v0
.end method
