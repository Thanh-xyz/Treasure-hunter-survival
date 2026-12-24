.class Lcom/gameanalytics/sdk/GameAnalytics$16;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$amount:I

.field final synthetic val$cartType:Ljava/lang/String;

.field final synthetic val$currency:Ljava/lang/String;

.field final synthetic val$customFields:Ljava/util/Map;

.field final synthetic val$itemId:Ljava/lang/String;

.field final synthetic val$itemType:Ljava/lang/String;

.field final synthetic val$mergeFields:Z

.field final synthetic val$receiptInfo:Lcom/gameanalytics/sdk/events/ReceiptInfo;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 638
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$currency:Ljava/lang/String;

    iput p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$amount:I

    iput-object p3, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$itemType:Ljava/lang/String;

    iput-object p4, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$itemId:Ljava/lang/String;

    iput-object p5, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$cartType:Ljava/lang/String;

    iput-object p6, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$receiptInfo:Lcom/gameanalytics/sdk/events/ReceiptInfo;

    iput-object p7, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$customFields:Ljava/util/Map;

    iput-boolean p8, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$mergeFields:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 9

    const/4 v0, 0x1

    .line 642
    const-string v1, "Could not add business event"

    invoke-static {v0, v0, v1}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 647
    :cond_0
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$currency:Ljava/lang/String;

    iget v2, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$amount:I

    iget-object v3, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$itemType:Ljava/lang/String;

    iget-object v4, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$itemId:Ljava/lang/String;

    iget-object v5, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$cartType:Ljava/lang/String;

    iget-object v6, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$receiptInfo:Lcom/gameanalytics/sdk/events/ReceiptInfo;

    iget-object v7, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$customFields:Ljava/util/Map;

    iget-boolean v8, p0, Lcom/gameanalytics/sdk/GameAnalytics$16;->val$mergeFields:Z

    invoke-static/range {v1 .. v8}, Lcom/gameanalytics/sdk/events/GAEvents;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 653
    const-string v0, "addBusinessEvent"

    return-object v0
.end method
