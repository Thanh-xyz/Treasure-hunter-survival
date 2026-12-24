.class public final Lcom/appsflyer/api/PurchaseClient$Builder;
.super Ljava/lang/Object;
.source "PurchaseClient.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/appsflyer/api/PurchaseClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/api/PurchaseClient$Builder$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000e\u0010\u001c\u001a\u00020\u00002\u0006\u0010\u001d\u001a\u00020\u0017J\u0006\u0010\u001e\u001a\u00020\u001fJ\u000e\u0010 \u001a\u00020\u00002\u0006\u0010\u001d\u001a\u00020\u0017J\u0012\u0010!\u001a\u00020\u00002\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0007J\u0016\u0010\"\u001a\u00020\u00002\u000c\u0010#\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nH\u0007J\u0012\u0010$\u001a\u00020\u00002\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0007J\u0010\u0010%\u001a\u00020\u00002\u0008\u0010&\u001a\u0004\u0018\u00010\u000eJ\u0010\u0010\'\u001a\u00020\u00002\u0008\u0010(\u001a\u0004\u0018\u00010\u0010J\u000e\u0010)\u001a\u00020\u00002\u0006\u0010*\u001a\u00020\u0017J\u0010\u0010+\u001a\u00020\u00002\u0008\u0010&\u001a\u0004\u0018\u00010\u0019J\u0010\u0010,\u001a\u00020\u00002\u0008\u0010(\u001a\u0004\u0018\u00010\u001bR\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
    }
    d2 = {
        "Lcom/appsflyer/api/PurchaseClient$Builder;",
        "",
        "context",
        "Landroid/content/Context;",
        "store",
        "Lcom/appsflyer/api/Store;",
        "(Landroid/content/Context;Lcom/appsflyer/api/Store;)V",
        "afClient",
        "Lcom/appsflyer/AppsFlyerLib;",
        "billingClientFactory",
        "Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;",
        "connector",
        "Lcom/appsflyer/internal/connectors/BillingClientConnector;",
        "inAppPurchaseEventDataSource",
        "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;",
        "inAppValidationResultListener",
        "Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;",
        "purchaseDatabaseHelper",
        "Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;",
        "purchaseTypes",
        "",
        "",
        "sandbox",
        "",
        "subscriptionPurchaseEventDataSource",
        "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;",
        "subscriptionValidationResultListener",
        "Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;",
        "autoLogInApps",
        "enabled",
        "build",
        "Lcom/appsflyer/api/PurchaseClient;",
        "logSubscriptions",
        "setAfClient",
        "setBillingClientFactory",
        "factory",
        "setConnector",
        "setInAppPurchaseEventDataSource",
        "dataSource",
        "setInAppValidationResultListener",
        "listener",
        "setSandbox",
        "isSandbox",
        "setSubscriptionPurchaseEventDataSource",
        "setSubscriptionValidationResultListener",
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
.field private afClient:Lcom/appsflyer/AppsFlyerLib;

.field private billingClientFactory:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory<",
            "*>;"
        }
    .end annotation
.end field

.field private connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

.field private final context:Landroid/content/Context;

.field private inAppPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

.field private inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

.field private final purchaseDatabaseHelper:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

.field private final purchaseTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sandbox:Z

.field private final store:Lcom/appsflyer/api/Store;

.field private subscriptionPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

.field private subscriptionValidationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/appsflyer/api/Store;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "store"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->store:Lcom/appsflyer/api/Store;

    .line 101
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "context.applicationContext"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->context:Landroid/content/Context;

    .line 102
    new-instance p2, Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    invoke-direct {p2, p1}, Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseDatabaseHelper:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    .line 103
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseTypes:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final autoLogInApps(Z)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 2

    .line 133
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 137
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseTypes:Ljava/util/Set;

    .line 134
    const-string v1, "inapp"

    if-eqz p1, :cond_0

    .line 135
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 137
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final build()Lcom/appsflyer/api/PurchaseClient;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/appsflyer/exceptions/SDKMissingException;
        }
    .end annotation

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->afClient:Lcom/appsflyer/AppsFlyerLib;

    if-nez v0, :cond_0

    .line 235
    invoke-static {}, Lcom/appsflyer/AppsFlyerLib;->getInstance()Lcom/appsflyer/AppsFlyerLib;

    move-result-object v0

    iput-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->afClient:Lcom/appsflyer/AppsFlyerLib;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->store:Lcom/appsflyer/api/Store;

    sget-object v1, Lcom/appsflyer/api/PurchaseClient$Builder$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/appsflyer/api/Store;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 245
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    if-nez v0, :cond_1

    .line 246
    new-instance v0, Lcom/appsflyer/internal/connectors/GoogleConnector;

    .line 247
    iget-object v1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->context:Landroid/content/Context;

    .line 248
    iget-object v2, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->billingClientFactory:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;

    check-cast v2, Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;

    .line 249
    invoke-static {v1}, Lcom/appsflyer/common/ExtentionsKt;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 250
    iget-object v4, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseDatabaseHelper:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    .line 246
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/appsflyer/internal/connectors/GoogleConnector;-><init>(Landroid/content/Context;Lcom/appsflyer/internal/connectors/GoogleConnector$GoogleClientFactory;Landroid/content/SharedPreferences;Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;)V

    check-cast v0, Lcom/appsflyer/internal/connectors/BillingClientConnector;

    iput-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    .line 254
    :cond_1
    new-instance v1, Lcom/appsflyer/api/PurchaseClientImpl;

    .line 255
    iget-object v2, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->context:Landroid/content/Context;

    .line 256
    iget-boolean v3, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->sandbox:Z

    .line 257
    iget-object v4, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 258
    iget-object v5, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseTypes:Ljava/util/Set;

    .line 259
    iget-object v6, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->subscriptionValidationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;

    .line 260
    iget-object v7, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

    .line 261
    iget-object v8, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->subscriptionPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

    .line 262
    iget-object v9, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->inAppPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

    .line 263
    iget-object v10, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->afClient:Lcom/appsflyer/AppsFlyerLib;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 264
    iget-object v11, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseDatabaseHelper:Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;

    .line 254
    invoke-direct/range {v1 .. v11}, Lcom/appsflyer/api/PurchaseClientImpl;-><init>(Landroid/content/Context;ZLcom/appsflyer/internal/connectors/BillingClientConnector;Ljava/util/Set;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;Lcom/appsflyer/AppsFlyerLib;Lcom/appsflyer/internal/db/PurchaseDatabaseHelper;)V

    check-cast v1, Lcom/appsflyer/api/PurchaseClient;

    return-object v1

    :catch_0
    move-exception v0

    .line 239
    const-string v1, "AppsFlyer_Connector"

    const-string v2, "[PurchaseConnector]: AppsFlyer SDK required!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-virtual {v0}, Ljava/lang/NoClassDefFoundError;->printStackTrace()V

    .line 241
    new-instance v0, Lcom/appsflyer/exceptions/SDKMissingException;

    invoke-direct {v0}, Lcom/appsflyer/exceptions/SDKMissingException;-><init>()V

    throw v0
.end method

.method public final logSubscriptions(Z)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 2

    .line 119
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 123
    iget-object v0, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->purchaseTypes:Ljava/util/Set;

    .line 120
    const-string v1, "subs"

    if-eqz p1, :cond_0

    .line 121
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 123
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final setAfClient(Lcom/appsflyer/AppsFlyerLib;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 210
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 211
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->afClient:Lcom/appsflyer/AppsFlyerLib;

    return-object p0
.end method

.method public final setBillingClientFactory(Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory<",
            "*>;)",
            "Lcom/appsflyer/api/PurchaseClient$Builder;"
        }
    .end annotation

    .line 204
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 205
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->billingClientFactory:Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;

    return-object p0
.end method

.method public final setConnector(Lcom/appsflyer/internal/connectors/BillingClientConnector;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 216
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 217
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->connector:Lcom/appsflyer/internal/connectors/BillingClientConnector;

    return-object p0
.end method

.method public final setInAppPurchaseEventDataSource(Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 198
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 199
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->inAppPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;

    return-object p0
.end method

.method public final setInAppValidationResultListener(Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 173
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 174
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->inAppValidationResultListener:Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;

    return-object p0
.end method

.method public final setSandbox(Z)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 149
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 150
    iput-boolean p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->sandbox:Z

    return-object p0
.end method

.method public final setSubscriptionPurchaseEventDataSource(Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 186
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 187
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->subscriptionPurchaseEventDataSource:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;

    return-object p0
.end method

.method public final setSubscriptionValidationResultListener(Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;)Lcom/appsflyer/api/PurchaseClient$Builder;
    .locals 1

    .line 161
    move-object v0, p0

    check-cast v0, Lcom/appsflyer/api/PurchaseClient$Builder;

    .line 162
    iput-object p1, p0, Lcom/appsflyer/api/PurchaseClient$Builder;->subscriptionValidationResultListener:Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;

    return-object p0
.end method
