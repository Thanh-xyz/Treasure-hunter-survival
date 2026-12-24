.class public final synthetic Lcom/appsflyer/internal/connectors/GoogleConnector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesResponseListener;


# instance fields
.field public final synthetic f$0:Lcom/appsflyer/internal/connectors/GoogleConnector;


# direct methods
.method public synthetic constructor <init>(Lcom/appsflyer/internal/connectors/GoogleConnector;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$$ExternalSyntheticLambda0;->f$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    return-void
.end method


# virtual methods
.method public final onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/appsflyer/internal/connectors/GoogleConnector$$ExternalSyntheticLambda0;->f$0:Lcom/appsflyer/internal/connectors/GoogleConnector;

    invoke-virtual {v0, p1, p2}, Lcom/appsflyer/internal/connectors/GoogleConnector;->lambda$new$0$com-appsflyer-internal-connectors-GoogleConnector(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V

    return-void
.end method
