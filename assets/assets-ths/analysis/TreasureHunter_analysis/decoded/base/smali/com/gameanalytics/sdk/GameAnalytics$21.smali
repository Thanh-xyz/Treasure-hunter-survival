.class Lcom/gameanalytics/sdk/GameAnalytics$21;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$amount:F

.field final synthetic val$currency:Ljava/lang/String;

.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$flowType:Lcom/gameanalytics/sdk/GAResourceFlowType;

.field final synthetic val$itemId:Ljava/lang/String;

.field final synthetic val$itemType:Ljava/lang/String;

.field final synthetic val$mergeFields:Z


# direct methods
.method constructor <init>(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 933
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$flowType:Lcom/gameanalytics/sdk/GAResourceFlowType;

    iput-object p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$currency:Ljava/lang/String;

    iput p3, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$amount:F

    iput-object p4, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemType:Ljava/lang/String;

    iput-object p5, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemId:Ljava/lang/String;

    iput-object p6, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$customFields:Ljava/util/Map;

    iput-boolean p7, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 10

    .line 937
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
    const-string v3, "Could not add resource event"

    invoke-static {v1, v0, v3}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 939
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 941
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 943
    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$flowType:Lcom/gameanalytics/sdk/GAResourceFlowType;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$currency:Ljava/lang/String;

    iget v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$amount:F

    iget-object v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemType:Ljava/lang/String;

    iget-object v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemId:Ljava/lang/String;

    iget-object v8, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$customFields:Ljava/util/Map;

    iget-boolean v9, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$mergeFields:Z

    invoke-static/range {v3 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    .line 944
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfputcurrentRetries(I)V

    :cond_1
    return-void

    .line 950
    :cond_2
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$flowType:Lcom/gameanalytics/sdk/GAResourceFlowType;

    iget-object v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$currency:Ljava/lang/String;

    iget v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$amount:F

    float-to-double v3, v0

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$itemId:Ljava/lang/String;

    iget-object v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$customFields:Ljava/util/Map;

    iget-boolean v8, p0, Lcom/gameanalytics/sdk/GameAnalytics$21;->val$mergeFields:Z

    invoke-static/range {v1 .. v8}, Lcom/gameanalytics/sdk/events/GAEvents;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;DLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 956
    const-string v0, "addResourceEvent"

    return-object v0
.end method
