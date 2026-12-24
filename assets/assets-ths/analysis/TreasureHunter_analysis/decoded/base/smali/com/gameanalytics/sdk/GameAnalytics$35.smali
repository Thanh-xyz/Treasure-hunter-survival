.class Lcom/gameanalytics/sdk/GameAnalytics$35;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adAction:Lcom/gameanalytics/sdk/GAAdAction;

.field final synthetic val$adPlacement:Ljava/lang/String;

.field final synthetic val$adSdkName:Ljava/lang/String;

.field final synthetic val$adType:Lcom/gameanalytics/sdk/GAAdType;

.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$mergeFields:Z

.field final synthetic val$noAdReason:Lcom/gameanalytics/sdk/GAAdError;


# direct methods
.method constructor <init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1936
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adAction:Lcom/gameanalytics/sdk/GAAdAction;

    iput-object p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adType:Lcom/gameanalytics/sdk/GAAdType;

    iput-object p3, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adSdkName:Ljava/lang/String;

    iput-object p4, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adPlacement:Ljava/lang/String;

    iput-object p5, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$noAdReason:Lcom/gameanalytics/sdk/GAAdError;

    iput-object p6, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$customFields:Ljava/util/Map;

    iput-boolean p7, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 11

    .line 1940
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
    const-string v3, "Could not ad error event"

    invoke-static {v1, v0, v3}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1942
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1944
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    if-ge v0, v2, :cond_1

    .line 1946
    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adAction:Lcom/gameanalytics/sdk/GAAdAction;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adType:Lcom/gameanalytics/sdk/GAAdType;

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adSdkName:Ljava/lang/String;

    iget-object v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adPlacement:Ljava/lang/String;

    iget-object v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$noAdReason:Lcom/gameanalytics/sdk/GAAdError;

    iget-object v8, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$customFields:Ljava/util/Map;

    iget-boolean v9, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$mergeFields:Z

    invoke-static/range {v3 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    .line 1947
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfgetcurrentRetries()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$sfputcurrentRetries(I)V

    :cond_1
    return-void

    .line 1952
    :cond_2
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adAction:Lcom/gameanalytics/sdk/GAAdAction;

    iget-object v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adType:Lcom/gameanalytics/sdk/GAAdType;

    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adSdkName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$adPlacement:Ljava/lang/String;

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$noAdReason:Lcom/gameanalytics/sdk/GAAdError;

    iget-object v9, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$customFields:Ljava/util/Map;

    iget-boolean v10, p0, Lcom/gameanalytics/sdk/GameAnalytics$35;->val$mergeFields:Z

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    invoke-static/range {v1 .. v10}, Lcom/gameanalytics/sdk/events/GAEvents;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;JZLjava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1958
    const-string v0, "addAdEvent"

    return-object v0
.end method
