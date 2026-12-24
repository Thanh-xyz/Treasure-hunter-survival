.class Lcom/gameanalytics/sdk/GameAnalytics$27;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$eventId:Ljava/lang/String;

.field final synthetic val$mergeFields:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1446
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$eventId:Ljava/lang/String;

    iput-object p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$customFields:Ljava/util/Map;

    iput-boolean p3, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 7

    .line 1450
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

    .line 1452
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1454
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 1456
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$eventId:Ljava/lang/String;

    iget-object v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$customFields:Ljava/util/Map;

    iget-boolean v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$mergeFields:Z

    invoke-static {v0, v2, v3}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V

    .line 1457
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfputcurrentRetries(I)V

    :cond_1
    return-void

    .line 1462
    :cond_2
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$eventId:Ljava/lang/String;

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$customFields:Ljava/util/Map;

    iget-boolean v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$27;->val$mergeFields:Z

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/gameanalytics/sdk/events/GAEvents;->addDesignEvent(Ljava/lang/String;DZLjava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1468
    const/4 v0, 0x0

    sget-object v0, Landroidx/core/database/iTnr/MwRhuhHWI;->MmkwiMUlSsHvRR:Ljava/lang/String;

    return-object v0
.end method
