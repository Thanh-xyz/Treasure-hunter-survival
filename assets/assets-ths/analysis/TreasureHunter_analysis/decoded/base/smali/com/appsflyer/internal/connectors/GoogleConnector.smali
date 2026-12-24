.class public Lcom/appsflyer/internal/connectors/GoogleConnector;
.super Ljava/lang/Object;
.source "GoogleConnector.java"

# interfaces
.implements Lcom/appsflyer/internal/connectors/BillingClientConnector;
.implements Lcom/android/billingclient/api/BillingClientStateListener;
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;
.implements Lcom/appsflyer/api/AndroidLifecycleListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;
    }
.end annotation


# instance fields
.field private final activityLifecycleCallbacksImpl:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

.field private final billingClient:Lcom/android/billingclient/api/BillingClient;

.field private final context:Landroid/content/Context;

.field private final db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

.field private isStopped:Z

.field private listener:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;

.field private final purchasesResponseListenerOnFirstLaunchForInapps:Lcom/android/billingclient/api/PurchasesResponseListener;

.field private final purchasesResponseListenerOnFirstLaunchForSubs:Lcom/android/billingclient/api/PurchasesResponseListener;

.field private final purchasesResponseListenerOnResume:Lcom/android/billingclient/api/PurchasesResponseListener;

.field private final sharedPreferences:Landroid/content/SharedPreferences;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontext(Lcom/appsflyer/internal/connectors/GoogleConnector;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsharedPreferences(Lcom/appsflyer/internal/connectors/GoogleConnector;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msaveOldHistoryInappPurchasesToDB(Lcom/appsflyer/internal/connectors/GoogleConnector;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/appsflyer/internal/connectors/GoogleConnector;->saveOldHistoryInappPurchasesToDB(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;Landroid/content/SharedPreferences;Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;)V
    .locals 1

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/appsflyer/internal/connectors/GoogleConnector$1;

    invoke-direct {v0, p0}, Lcom/appsflyer/internal/connectors/GoogleConnector$1;-><init>(Lcom/appsflyer/internal/connectors/GoogleConnector;)V

    iput-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnFirstLaunchForInapps:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 68
    new-instance v0, Lcom/appsflyer/internal/connectors/GoogleConnector$2;

    invoke-direct {v0, p0}, Lcom/appsflyer/internal/connectors/GoogleConnector$2;-><init>(Lcom/appsflyer/internal/connectors/GoogleConnector;)V

    iput-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnFirstLaunchForSubs:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 88
    new-instance v0, Lcom/appsflyer/internal/connectors/GoogleConnector$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/appsflyer/internal/connectors/GoogleConnector$$ExternalSyntheticLambda0;-><init>(Lcom/appsflyer/internal/connectors/GoogleConnector;)V

    iput-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnResume:Lcom/android/billingclient/api/PurchasesResponseListener;

    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    if-nez p2, :cond_0

    .line 102
    new-instance p2, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;

    invoke-direct {p2, p0, p0}, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;-><init>(Lcom/appsflyer/internal/connectors/GoogleConnector;Lcom/android/billingclient/api/PurchasesUpdatedListener;)V

    .line 104
    :cond_0
    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->context:Landroid/content/Context;

    .line 105
    iput-object p3, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 106
    invoke-virtual {p2}, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->buildBillingClient()Lcom/android/billingclient/api/BillingClient;

    move-result-object p1

    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    .line 107
    iput-object p4, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    .line 108
    new-instance p1, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

    invoke-direct {p1, p0}, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;-><init>(Lcom/appsflyer/api/AndroidLifecycleListener;)V

    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->activityLifecycleCallbacksImpl:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

    return-void
.end method

.method private handlePurchases(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;Z)V"
        }
    .end annotation

    .line 229
    const-string v0, "subs"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "inapp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 230
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[PurchaseConnector]: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " SKU type is illegal"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    .line 234
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[PurchaseConnector]: Querying Sku details:\n\ttype: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\tSkus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    .line 235
    invoke-static {p2, v1}, Lcom/appsflyer/common/ExtentionsKt;->join(Ljava/util/List;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    .line 237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 238
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 239
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v2

    .line 240
    invoke-virtual {v2, v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductId(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    .line 241
    invoke-virtual {v1, p1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    .line 242
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    move-result-object v1

    .line 239
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 245
    :cond_1
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object p2

    .line 246
    invoke-virtual {p2, v0}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->setProductList(Ljava/util/List;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object p2

    .line 247
    invoke-virtual {p2}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams;

    move-result-object p2

    .line 248
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->listener:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;

    if-nez v0, :cond_2

    .line 249
    const-string p1, "[PurchaseConnector]: Skipping queryProductDetailsAsync because BillingUpdatesListener is null"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    .line 253
    :cond_2
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, Lcom/appsflyer/internal/connectors/callbacks/BillingLibraryAsyncListenersImpl;

    iget-object v2, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->listener:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;

    invoke-direct {v1, p1, v2, p3, p4}, Lcom/appsflyer/internal/connectors/callbacks/BillingLibraryAsyncListenersImpl;-><init>(Ljava/lang/String;Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;Ljava/util/List;Z)V

    invoke-virtual {v0, p2, v1}, Lcom/android/billingclient/api/BillingClient;->queryProductDetailsAsync(Lcom/android/billingclient/api/QueryProductDetailsParams;Lcom/android/billingclient/api/ProductDetailsResponseListener;)V

    return-void
.end method

.method private processInappPurchaseHistory()V
    .locals 3

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "inapp_purchases_history_processed"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    const-string v2, "inapp"

    .line 175
    invoke-virtual {v1, v2}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    .line 176
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v1

    iget-object v2, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnFirstLaunchForInapps:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 174
    invoke-virtual {v0, v1, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 180
    invoke-static {v0}, Lcom/appsflyer/common/ExtentionsKt;->warnIfBillingLibraryWrongVersion(Ljava/lang/Throwable;)V

    .line 181
    const-string v1, "[PurchaseConnector]: Failed to log purchases history"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lcom/appsflyer/AFLogger;->afErrorLog(Ljava/lang/String;Ljava/lang/Throwable;Z)V

    return-void
.end method

.method private processSubscriptionHistory()V
    .locals 3

    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "ars_google_history_sent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    const-string v2, "subs"

    .line 157
    invoke-virtual {v1, v2}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    .line 158
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v1

    iget-object v2, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnFirstLaunchForSubs:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 156
    invoke-virtual {v0, v1, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 162
    invoke-static {v0}, Lcom/appsflyer/common/ExtentionsKt;->warnIfBillingLibraryWrongVersion(Ljava/lang/Throwable;)V

    .line 163
    const-string v1, "[PurchaseConnector]: Failed to log purchases history"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lcom/appsflyer/AFLogger;->afErrorLog(Ljava/lang/String;Ljava/lang/Throwable;Z)V

    return-void
.end method

.method private saveOldHistoryInappPurchasesToDB(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 113
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 114
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 116
    :cond_0
    iget-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    invoke-virtual {p1, v0}, Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;->savePurchaseTokens(Ljava/util/Set;)V

    .line 117
    iget-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "inapp_purchases_history_processed"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public getStopped()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    return v0
.end method

.method synthetic lambda$new$0$com-appsflyer-internal-connectors-GoogleConnector(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 1

    .line 89
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    const-string p1, "[PurchaseConnector]: Failed to query purchases history"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, p1, p2, v0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->processNewPurchases(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Z)V

    return-void
.end method

.method public onActivityOnCreate()V
    .locals 0

    .line 283
    invoke-static {}, Lcom/appsflyer/internal/PurchaseProcessingManager;->clearAll()V

    return-void
.end method

.method public onActivityOnResume()V
    .locals 4

    .line 288
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "ars_google_history_sent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    const-string v3, "subs"

    .line 290
    invoke-virtual {v1, v3}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    .line 291
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v1

    iget-object v3, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnResume:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 289
    invoke-virtual {v0, v1, v3}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "inapp_purchases_history_processed"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 297
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    const-string v2, "inapp"

    .line 298
    invoke-virtual {v1, v2}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v1

    .line 299
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v1

    iget-object v2, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->purchasesResponseListenerOnResume:Lcom/android/billingclient/api/PurchasesResponseListener;

    .line 297
    invoke-virtual {v0, v1, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V

    :cond_1
    return-void
.end method

.method public onBillingServiceDisconnected()V
    .locals 1

    .line 272
    const-string v0, "[PurchaseConnector]: onBillingServiceDisconnected"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void
.end method

.method public onBillingSetupFinished(Lcom/android/billingclient/api/BillingResult;)V
    .locals 1

    .line 262
    const-string v0, "[PurchaseConnector]: onBillingSetupFinished"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    .line 263
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 266
    :cond_0
    invoke-direct {p0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->processSubscriptionHistory()V

    .line 267
    invoke-direct {p0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->processInappPurchaseHistory()V

    return-void
.end method

.method public onPurchasesUpdated(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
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

    .line 277
    const-string v0, "[PurchaseConnector]: onPurchasesUpdated"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 278
    invoke-virtual {p0, p1, p2, v0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->processNewPurchases(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Z)V

    return-void
.end method

.method public processNewPurchases(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "tokens: "

    const-string v1, "[PurchaseConnector]: Failed to setup Ars Play billing service: "

    .line 188
    :try_start_0
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    if-nez v2, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez p1, :cond_1

    .line 194
    const-string p1, "[PurchaseConnector]: Got Ars billing callback but billing client is missing!"

    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V

    return-void

    .line 198
    :cond_1
    iget-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    invoke-virtual {p1}, Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;->getPurchasedTokens()Ljava/util/Set;

    move-result-object p1

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    .line 200
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 201
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 204
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 205
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/appsflyer/common/ExtentionsKt;->sha256AsBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 206
    invoke-static {v3}, Lcom/appsflyer/internal/PurchaseProcessingManager;->isTokenInProcessing(Ljava/lang/String;)Z

    move-result v4

    .line 207
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    if-nez v4, :cond_2

    .line 208
    invoke-static {v3}, Lcom/appsflyer/internal/PurchaseProcessingManager;->addToken(Ljava/lang/String;)V

    .line 209
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 213
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 217
    :cond_4
    const-string p1, "subs"

    invoke-direct {p0, p1, v0, v1, p3}, Lcom/appsflyer/internal/connectors/GoogleConnector;->handlePurchases(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Z)V

    .line 218
    const-string p1, "inapp"

    invoke-direct {p0, p1, v0, v1, p3}, Lcom/appsflyer/internal/connectors/GoogleConnector;->handlePurchases(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Z)V

    return-void

    .line 189
    :cond_5
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 189
    invoke-static {p1}, Lcom/appsflyer/AFLogger;->afWarnLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 221
    invoke-static {p1}, Lcom/appsflyer/common/ExtentionsKt;->warnIfBillingLibraryWrongVersion(Ljava/lang/Throwable;)V

    .line 222
    const-string p2, "[PurchaseConnector]: Failed to query new purchase details"

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Lcom/appsflyer/AFLogger;->afErrorLog(Ljava/lang/String;Ljava/lang/Throwable;Z)V

    return-void
.end method

.method public setListener(Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->listener:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;

    return-void
.end method

.method public start()V
    .locals 2

    .line 127
    iget-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 128
    iput-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    .line 129
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0, p0}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    .line 130
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->context:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_0

    .line 131
    check-cast v0, Landroid/app/Application;

    iget-object v1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->activityLifecycleCallbacksImpl:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 139
    iput-boolean v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->isStopped:Z

    .line 140
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector;->billingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    :cond_0
    return-void
.end method
