.class Lcom/appsflyer/internal/connectors/GoogleConnector$2;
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

    .line 68
    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$2;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    const-string p1, "[PurchaseConnector]: Failed to query purchases history"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    .line 75
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 84
    iget-object v1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$2;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 77
    invoke-static {v1}, Lcom/appsflyer/internal/connectors/GoogleConnector;->-$$Nest$fgetsharedPreferences(Lcom/appsflyer/internal/connectors/GoogleConnector;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "ars_google_history_sent"

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    const-string p1, "[PurchaseConnector]: No active subscriptions and/or non-consumed one-time purchases found"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 84
    :cond_1
    invoke-virtual {v1, p1, p2, v2}, Lcom/appsflyer/internal/connectors/GoogleConnector;->processNewPurchases(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Z)V

    return-void
.end method
