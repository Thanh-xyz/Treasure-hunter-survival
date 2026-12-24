.class public final Lcom/appsflyer/api/PurchaseClientImpl;
.super Ljava/lang/Object;
.source "PurchaseClientImpl.kt"

# interfaces
.implements Lcom/appsflyer/api/PurchaseClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/api/PurchaseClientImpl$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPurchaseClientImpl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PurchaseClientImpl.kt\ncom/appsflyer/api/PurchaseClientImpl\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,243:1\n1549#2:244\n1620#2,3:245\n1549#2:248\n1620#2,3:249\n1549#2:252\n1620#2,3:253\n*S KotlinDebug\n*F\n+ 1 PurchaseClientImpl.kt\ncom/appsflyer/api/PurchaseClientImpl\n*L\n135#1:244\n135#1:245,3\n176#1:248\n176#1:249,3\n237#1:252\n237#1:253,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0080\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u0000\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\n\n\u0002\u0010%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 32\u00020\u0001:\u00013Be\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u0012\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012\u0012\u0006\u0010\u0013\u001a\u00020\u0014\u0012\u0006\u0010\u0015\u001a\u00020\u0016\u00a2\u0006\u0002\u0010\u0017J\"\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u00192\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020 0\u001fH\u0002J\"\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u00192\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\"0\u001fH\u0002J\u0008\u0010#\u001a\u00020\nH\u0002J2\u0010$\u001a\u00020%2\u0006\u0010\u0004\u001a\u00020\u00052\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0012\u0010\'\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u0019H\u0002J:\u0010(\u001a\u00020%2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010)\u001a\u00020\u00052\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020\"0\u001f2\u0012\u0010\'\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u0019H\u0002J\u0008\u0010+\u001a\u00020%H\u0002J\u0008\u0010,\u001a\u00020%H\u0016J\u0008\u0010-\u001a\u00020%H\u0002J\u0008\u0010.\u001a\u00020%H\u0016J@\u0010/\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a00*\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a002\u0006\u0010\u0004\u001a\u00020\u00052\u0012\u0010\'\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u0019H\u0002J\u0012\u00101\u001a\u00020%*\u0008\u0012\u0004\u0012\u0002020\u001fH\u0002R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u0018\u001a\u0004\u0018\u00010\n*\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u001a0\u00198BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001b\u0010\u001c\u00a8\u00064"
    }
    d2 = {
        "Lcom/appsflyer/api/PurchaseClientImpl;",
        "Lcom/appsflyer/api/PurchaseClient;",
        "context",
        "Landroid/content/Context;",
        "sandbox",
        "",
        "connector",
        "Lcom/appsflyer/internal/connectors/BillingClientConnector;",
        "purchaseTypes",
        "",
        "",
        "validationResultListener",
        "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;",
        "inAppValidationResultListener",
        "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;",
        "additionalParamsSourceForSubscriptions",
        "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;",
        "additionalParamsSourceForInApps",
        "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;",
        "afClient",
        "Lcom/appsflyer/AppsFlyerLib;",
        "db",
        "Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;",
        "(Landroid/content/Context;ZLcom/appsflyer/internal/connectors/BillingClientConnector;Ljava/util/Set;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;Lcom/appsflyer/AppsFlyerLib;Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;)V",
        "signature",
        "",
        "",
        "getSignature",
        "(Ljava/util/Map;)Ljava/lang/String;",
        "getAdditionalParamsForInApp",
        "purchaseEvents",
        "",
        "Lcom/appsflyer/api/InAppPurchaseEvent;",
        "getAdditionalParamsForSubscriptions",
        "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
        "getBillingLibraryVersion",
        "sendInAppToServerAndReportResult",
        "",
        "purchases",
        "additionalParams",
        "sendSubscriptionToServerAndReportResult",
        "history",
        "subs",
        "start",
        "startObservingTransactions",
        "stop",
        "stopObservingTransactions",
        "createSignedRequestData",
        "",
        "saveTokens",
        "Lcom/appsflyer/api/PurchaseEvent;",
        "Companion",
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


# static fields
.field public static final ARS_HISTORY_SENT_KEY:Ljava/lang/String; = "ars_google_history_sent"

.field public static final Companion:Lcom/appsflyer/api/PurchaseClientImpl$Companion;

.field public static final INAPP_PURCHASES_HISTORY_PROCESSED_KEY:Ljava/lang/String; = "inapp_purchases_history_processed"


# instance fields
.field private final additionalParamsSourceForInApps:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

.field private final additionalParamsSourceForSubscriptions:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

.field private final afClient:Lcom/appsflyer/AppsFlyerLib;

.field private final connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

.field private final context:Landroid/content/Context;

.field private final db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

.field private final inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

.field private final purchaseTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sandbox:Z

.field private final validationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/appsflyer/api/PurchaseClientImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/appsflyer/api/PurchaseClientImpl$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/appsflyer/api/PurchaseClientImpl;->Companion:Lcom/appsflyer/api/PurchaseClientImpl$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLcom/appsflyer/internal/connectors/BillingClientConnector;Ljava/util/Set;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;Lcom/appsflyer/AppsFlyerLib;Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z",
            "Lcom/appsflyer/internal/connectors/BillingClientConnector;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;",
            "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;",
            "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;",
            "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;",
            "Lcom/appsflyer/AppsFlyerLib;",
            "Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "connector"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "purchaseTypes"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "afClient"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "db"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClientImpl;->context:Landroid/content/Context;

    .line 32
    iput-boolean p2, p0, Lcom/appsflyer/api/PurchaseClientImpl;->sandbox:Z

    .line 33
    iput-object p3, p0, Lcom/appsflyer/api/PurchaseClientImpl;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    .line 34
    iput-object p4, p0, Lcom/appsflyer/api/PurchaseClientImpl;->purchaseTypes:Ljava/util/Set;

    .line 35
    iput-object p5, p0, Lcom/appsflyer/api/PurchaseClientImpl;->validationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;

    .line 36
    iput-object p6, p0, Lcom/appsflyer/api/PurchaseClientImpl;->inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

    .line 37
    iput-object p7, p0, Lcom/appsflyer/api/PurchaseClientImpl;->additionalParamsSourceForSubscriptions:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

    .line 38
    iput-object p8, p0, Lcom/appsflyer/api/PurchaseClientImpl;->additionalParamsSourceForInApps:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

    .line 39
    iput-object p9, p0, Lcom/appsflyer/api/PurchaseClientImpl;->afClient:Lcom/appsflyer/AppsFlyerLib;

    .line 40
    iput-object p10, p0, Lcom/appsflyer/api/PurchaseClientImpl;->db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    return-void
.end method

.method public static final synthetic access$getAdditionalParamsForInApp(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)Ljava/util/Map;
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->getAdditionalParamsForInApp(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getAdditionalParamsForSubscriptions(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)Ljava/util/Map;
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->getAdditionalParamsForSubscriptions(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/appsflyer/api/PurchaseClientImpl;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getInAppValidationResultListener$p(Lcom/appsflyer/api/PurchaseClientImpl;)Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

    return-object p0
.end method

.method public static final synthetic access$getPurchaseTypes$p(Lcom/appsflyer/api/PurchaseClientImpl;)Ljava/util/Set;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->purchaseTypes:Ljava/util/Set;

    return-object p0
.end method

.method public static final synthetic access$getSandbox$p(Lcom/appsflyer/api/PurchaseClientImpl;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->sandbox:Z

    return p0
.end method

.method public static final synthetic access$getValidationResultListener$p(Lcom/appsflyer/api/PurchaseClientImpl;)Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->validationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;

    return-object p0
.end method

.method public static final synthetic access$saveTokens(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->saveTokens(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$sendInAppToServerAndReportResult(Lcom/appsflyer/api/PurchaseClientImpl;ZLjava/util/List;Ljava/util/Map;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/appsflyer/api/PurchaseClientImpl;->sendInAppToServerAndReportResult(ZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method public static final synthetic access$sendSubscriptionToServerAndReportResult(Lcom/appsflyer/api/PurchaseClientImpl;ZZLjava/util/List;Ljava/util/Map;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/appsflyer/api/PurchaseClientImpl;->sendSubscriptionToServerAndReportResult(ZZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method private final createSignedRequestData(Ljava/util/Map;ZLjava/util/Map;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 208
    const-string p2, "SANDBOX"

    goto :goto_0

    :cond_0
    const-string p2, "PRODUCTION"

    .line 209
    :goto_0
    const-string v0, "environment"

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    const-string p2, "billing_library_version"

    invoke-direct {p0}, Lcom/appsflyer/api/PurchaseClientImpl;->getBillingLibraryVersion()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    const-string p2, "connector_version"

    const-string v0, "2.2.0"

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 213
    const-string p2, "additional_parameters"

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    :cond_1
    invoke-direct {p0, p1}, Lcom/appsflyer/api/PurchaseClientImpl;->getSignature(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 216
    const-string p3, "sig"

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object p1
.end method

.method private final getAdditionalParamsForInApp(Ljava/util/List;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/InAppPurchaseEvent;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->additionalParamsSourceForInApps:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;->onNewPurchases(Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    .line 126
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private final getAdditionalParamsForSubscriptions(Ljava/util/List;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->additionalParamsSourceForSubscriptions:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;->onNewPurchases(Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    .line 121
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private final getBillingLibraryVersion()Ljava/lang/String;
    .locals 2

    .line 221
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClientImpl;

    const-class v0, Lcom/android/billingclient/BuildConfig;

    .line 223
    const-string v1, "VERSION_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 224
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    .line 226
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    .line 221
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 227
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "unknown"

    :cond_0
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final getSignature(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->afClient:Lcom/appsflyer/AppsFlyerLib;

    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/appsflyer/AppsFlyerLib;->getAppsFlyerUID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 232
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl;->afClient:Lcom/appsflyer/AppsFlyerLib;

    invoke-virtual {v1}, Lcom/appsflyer/AppsFlyerLib;->getSdkVersion()Ljava/lang/String;

    move-result-object v1

    .line 233
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 234
    invoke-static {p1, v0}, Lcom/appsflyer/internal/HashUtils;->hmacSha256(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final saveTokens(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/appsflyer/api/PurchaseEvent;",
            ">;)V"
        }
    .end annotation

    .line 237
    check-cast p1, Ljava/lang/Iterable;

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 253
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 254
    check-cast v1, Lcom/appsflyer/api/PurchaseEvent;

    .line 237
    invoke-virtual {v1}, Lcom/appsflyer/api/PurchaseEvent;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/appsflyer/common/ExtentionsKt;->sha256AsBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 255
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 252
    check-cast v0, Ljava/lang/Iterable;

    .line 237
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 239
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->db:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    invoke-virtual {v0, p1}, Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;->savePurchaseTokens(Ljava/util/Set;)V

    return-void
.end method

.method private final sendInAppToServerAndReportResult(ZLjava/util/List;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/InAppPurchaseEvent;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 176
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .line 248
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 249
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 250
    check-cast v2, Lcom/appsflyer/api/InAppPurchaseEvent;

    .line 176
    invoke-virtual {v2}, Lcom/appsflyer/api/InAppPurchaseEvent;->toJsonMap()Ljava/util/Map;

    move-result-object v2

    .line 250
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 251
    :cond_0
    check-cast v1, Ljava/util/List;

    const/4 v0, 0x1

    .line 177
    new-array v0, v0, [Lkotlin/Pair;

    const-string v2, "purchases"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl;->afClient:Lcom/appsflyer/AppsFlyerLib;

    iget-object v2, p0, Lcom/appsflyer/api/PurchaseClientImpl;->context:Landroid/content/Context;

    .line 179
    invoke-direct {p0, v0, p1, p3}, Lcom/appsflyer/api/PurchaseClientImpl;->createSignedRequestData(Ljava/util/Map;ZLjava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 180
    new-instance p3, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;

    invoke-direct {p3, p0, p2}, Lcom/appsflyer/api/PurchaseClientImpl$sendInAppToServerAndReportResult$1;-><init>(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;)V

    check-cast p3, Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;

    .line 178
    invoke-virtual {v1, v2, p1, p3}, Lcom/appsflyer/AppsFlyerLib;->sendInAppPurchaseData(Landroid/content/Context;Ljava/util/Map;Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;)V

    return-void
.end method

.method private final sendSubscriptionToServerAndReportResult(ZZLjava/util/List;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/List<",
            "Lcom/appsflyer/api/SubscriptionPurchaseEvent;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 135
    move-object v0, p3

    check-cast v0, Ljava/lang/Iterable;

    .line 244
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 245
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 246
    check-cast v2, Lcom/appsflyer/api/SubscriptionPurchaseEvent;

    .line 135
    invoke-virtual {v2}, Lcom/appsflyer/api/SubscriptionPurchaseEvent;->toJsonMap()Ljava/util/Map;

    move-result-object v2

    .line 246
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 247
    :cond_0
    check-cast v1, Ljava/util/List;

    const/4 v0, 0x2

    .line 137
    new-array v0, v0, [Lkotlin/Pair;

    const-string v2, "subscriptions"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 138
    const-string v1, "is_cached"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 136
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClientImpl;->afClient:Lcom/appsflyer/AppsFlyerLib;

    iget-object v2, p0, Lcom/appsflyer/api/PurchaseClientImpl;->context:Landroid/content/Context;

    .line 141
    invoke-direct {p0, v0, p1, p4}, Lcom/appsflyer/api/PurchaseClientImpl;->createSignedRequestData(Ljava/util/Map;ZLjava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 142
    new-instance p4, Lcom/appsflyer/api/PurchaseClientImpl$sendSubscriptionToServerAndReportResult$1;

    invoke-direct {p4, p0, p3, p2}, Lcom/appsflyer/api/PurchaseClientImpl$sendSubscriptionToServerAndReportResult$1;-><init>(Lcom/appsflyer/api/PurchaseClientImpl;Ljava/util/List;Z)V

    check-cast p4, Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;

    .line 140
    invoke-virtual {v1, v2, p1, p4}, Lcom/appsflyer/AppsFlyerLib;->sendPurchaseData(Landroid/content/Context;Ljava/util/Map;Lcom/appsflyer/PurchaseHandler$PurchaseValidationCallback;)V

    return-void
.end method

.method private final start()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->purchaseTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    const-string v0, "[PurchaseConnector]: No purchase types specify. The connector will not start"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    invoke-interface {v0}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->getStopped()Z

    move-result v0

    if-nez v0, :cond_1

    .line 70
    const-string v0, "[PurchaseConnector]: Already Observing Transactions"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void

    .line 73
    :cond_1
    const-string v0, "[PurchaseConnector]: Start Observing Transactions"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    new-instance v1, Lcom/appsflyer/api/PurchaseClientImpl$start$1;

    invoke-direct {v1, p0}, Lcom/appsflyer/api/PurchaseClientImpl$start$1;-><init>(Lcom/appsflyer/api/PurchaseClientImpl;)V

    check-cast v1, Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;

    invoke-interface {v0, v1}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->setListener(Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;)V

    .line 113
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    invoke-interface {v0}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->start()V

    return-void
.end method

.method private final stop()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClientImpl;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    .line 54
    invoke-interface {v0}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->getStopped()Z

    move-result v1

    if-nez v1, :cond_0

    .line 55
    const-string v1, "[PurchaseConnector]: Stop Observing Transactions"

    invoke-static {v1}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 56
    invoke-interface {v0, v1}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->setListener(Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;)V

    .line 57
    invoke-interface {v0}, Lcom/appsflyer/internal/connectors/BillingClientConnector;->stop()V

    return-void

    .line 59
    :cond_0
    const-string v0, "[PurchaseConnector]: Not Observing Transactions"

    invoke-static {v0}, Lcom/appsflyer/AFLogger;->afDebugLog(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public startObservingTransactions()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/appsflyer/api/PurchaseClientImpl;->start()V

    return-void
.end method

.method public stopObservingTransactions()V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/appsflyer/api/PurchaseClientImpl;->stop()V

    return-void
.end method
