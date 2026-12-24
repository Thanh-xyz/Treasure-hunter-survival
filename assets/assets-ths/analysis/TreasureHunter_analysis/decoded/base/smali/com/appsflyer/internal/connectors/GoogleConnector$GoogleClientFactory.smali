.class public Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;
.super Ljava/lang/Object;
.source "GoogleConnector.java"

# interfaces
.implements Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/appsflyer/internal/connectors/GoogleConnector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GoogleClientFactory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory<",
        "Lcom/android/billingclient/api/BillingClient;",
        ">;"
    }
.end annotation


# instance fields
.field private final purchaseUpdatedListener:Lcom/android/billingclient/api/PurchasesUpdatedListener;

.field final synthetic this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;


# direct methods
.method public constructor <init>(Lcom/appsflyer/internal/connectors/GoogleConnector;Lcom/android/billingclient/api/PurchasesUpdatedListener;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 312
    iput-object p2, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->purchaseUpdatedListener:Lcom/android/billingclient/api/PurchasesUpdatedListener;

    return-void
.end method


# virtual methods
.method public buildBillingClient()Lcom/android/billingclient/api/BillingClient;
    .locals 2

    .line 317
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->this$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    invoke-static {v0}, Lcom/appsflyer/internal/connectors/GoogleConnector;->-$$Nest$fgetcontext(Lcom/appsflyer/internal/connectors/GoogleConnector;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->purchaseUpdatedListener:Lcom/android/billingclient/api/PurchasesUpdatedListener;

    .line 318
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 320
    invoke-static {}, Lcom/android/billingclient/api/PendingPurchasesParams;->newBuilder()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    .line 321
    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enableOneTimeProducts()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    .line 322
    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->build()Lcom/android/billingclient/api/PendingPurchasesParams;

    move-result-object v1

    .line 319
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->enablePendingPurchases(Lcom/android/billingclient/api/PendingPurchasesParams;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 324
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->enableAutoServiceReconnection()Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 325
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic buildBillingClient()Ljava/lang/Object;
    .locals 1

    .line 307
    invoke-virtual {p0}, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;->buildBillingClient()Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    return-object v0
.end method
