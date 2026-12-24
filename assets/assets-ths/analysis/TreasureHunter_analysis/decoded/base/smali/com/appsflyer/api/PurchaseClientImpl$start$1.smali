.class public final Lcom/appsflyer/api/PurchaseClientImpl$start$1;
.super Ljava/lang/Object;
.source "PurchaseClientImpl.kt"

# interfaces
.implements Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/appsflyer/api/PurchaseClientImpl;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0016\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016J\u0016\u0010\u0007\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005H\u0016J\u0016\u0010\t\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0005H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/appsflyer/api/PurchaseClientImpl$start$1",
        "Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;",
        "onNewInAppPurchases",
        "",
        "newPurchases",
        "",
        "Lcom/appsflyer/api/InAppPurchaseEvent;",
        "onNewSubscriptionPurchases",
        "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
        "onSubscriptionPurchaseHistoryRetrieved",
        "purchaseHistory",
        "purchase_prodRelease"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/appsflyer/api/PurchaseClientImpl;


# direct methods
.method constructor <init>(Lcom/appsflyer/api/PurchaseClientImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewInAppPurchases(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/InAppPurchaseEvent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newPurchases"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getPurchaseTypes$p(Lcom/appsflyer/api/PurchaseClientImpl;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "inapp"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 106
    const-string p1, "Not configured for auto In-App purchase logging."

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getAdditionalParamsForInApp(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 110
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getSandbox$p(Lcom/appsflyer/api/PurchaseClientImpl;)Z

    move-result v2

    invoke-static {v1, v2, p1, v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$sendInAppToServerAndReportResult(Lcom/appsflyer/api/PurchaseClientImpl;ZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method public onNewSubscriptionPurchases(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newPurchases"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getPurchaseTypes$p(Lcom/appsflyer/api/PurchaseClientImpl;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "subs"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    const-string p1, "Not configured for auto Subscription logging"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getAdditionalParamsForSubscriptions(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 96
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    .line 97
    invoke-static {v1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getSandbox$p(Lcom/appsflyer/api/PurchaseClientImpl;)Z

    move-result v2

    const/4 v3, 0x0

    .line 96
    invoke-static {v1, v2, v3, p1, v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$sendSubscriptionToServerAndReportResult(Lcom/appsflyer/api/PurchaseClientImpl;ZZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method public onSubscriptionPurchaseHistoryRetrieved(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "purchaseHistory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getPurchaseTypes$p(Lcom/appsflyer/api/PurchaseClientImpl;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "subs"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    const-string p1, "Not configured for auto Subscription logging"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getAdditionalParamsForSubscriptions(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl$start$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    .line 83
    invoke-static {v1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getSandbox$p(Lcom/appsflyer/api/PurchaseClientImpl;)Z

    move-result v2

    const/4 v3, 0x1

    .line 82
    invoke-static {v1, v2, v3, p1, v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$sendSubscriptionToServerAndReportResult(Lcom/appsflyer/api/PurchaseClientImpl;ZZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method
