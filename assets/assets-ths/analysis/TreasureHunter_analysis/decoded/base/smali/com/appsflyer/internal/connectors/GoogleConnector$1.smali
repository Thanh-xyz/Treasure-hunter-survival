.class Lcom/appsflyer/internal/connectors/GoogleConnector$1;
.super Ljava/lang/Object;
.source "GoogleConnector.java"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/appsflyer/internal/connectors/GoogleConnector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;


# direct methods
.method constructor <init>(Lcom/appsflyer/internal/connectors/GoogleConnector;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$1;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 53
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    const-string p1, "[PurchaseConnector]: Failed to query purchases history"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    .line 57
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    .line 64
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$1;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    if-eqz p1, :cond_1

    .line 58
    invoke-static {v0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->-$$Nest$fgetsharedPreferences(Lcom/appsflyer/internal/connectors/GoogleConnector;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "inapp_purchases_history_processed"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 59
    const-string p1, "[PurchaseConnector]: No history for non-consumed one-time purchases found"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 64
    :cond_1
    invoke-static {v0, p2}, Lcom/appsflyer/internal/connectors/GoogleConnector;->-$$Nest$msaveOldHistoryInappPurchasesToDB(Lcom/appsflyer/internal/connectors/GoogleConnector;Ljava/util/List;)V

    return-void
.end method
