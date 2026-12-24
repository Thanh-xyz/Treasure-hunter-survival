.class public final Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;
.super Ljava/lang/Object;
.source "PurchaseClientImpl.kt"

# interfaces
.implements Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/appsflyer/api/PurchaseClientImpl;->sendInAppToServerAndReportResult(ZLjava/util/List;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0016\u0010\u0006\u001a\u00020\u00032\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1",
        "Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;",
        "onFailure",
        "",
        "throwable",
        "",
        "onResponse",
        "response",
        "Lcom/appsflyer/internal/components/network/http/ResponseNetwork;",
        "",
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
.field final synthetic $purchases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/appsflyer/api/InAppPurchaseEvent;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/appsflyer/api/PurchaseClientImpl;


# direct methods
.method constructor <init>(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/appsflyer/api/PurchaseClientImpl;",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/InAppPurchaseEvent;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    iput-object p2, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->$purchases:Ljava/util/List;

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "throwable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v0}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getValidationResultListener$p(Lcom/appsflyer/api/PurchaseClientImpl;)Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 197
    const-string v1, "[PurchaseConnector]: Communication exception"

    .line 196
    invoke-interface {v0, v1, p1}, Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public onResponse(Lcom/appsflyer/internal/components/network/http/ResponseNetwork;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/appsflyer/internal/components/network/http/ResponseNetwork<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "response"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    invoke-interface {p1}, Lcom/appsflyer/internal/components/network/http/ResponseNetwork;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    iget-object v2, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->$purchases:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/appsflyer/api/PurchaseClientImpl;->access$saveTokens(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)V

    .line 186
    :cond_0
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;->this$0:Lcom/appsflyer/api/PurchaseClientImpl;

    invoke-static {v1}, Lcom/appsflyer/api/PurchaseClientImpl;->access$getInAppValidationResultListener$p(Lcom/appsflyer/api/PurchaseClientImpl;)Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

    move-result-object v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 188
    invoke-static {p1}, Lcom/appsflyer/common/ExtentionsKt;->getInAppValidationResult(Lcom/appsflyer/internal/components/network/http/ResponseNetwork;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v1, p1}, Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;->onResponse(Ljava/lang/Object;)V

    return-void

    .line 190
    :cond_1
    invoke-interface {p1}, Lcom/appsflyer/internal/components/network/http/ResponseNetwork;->getBody()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "response.body"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-interface {v1, p1, v0}, Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;->onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method
