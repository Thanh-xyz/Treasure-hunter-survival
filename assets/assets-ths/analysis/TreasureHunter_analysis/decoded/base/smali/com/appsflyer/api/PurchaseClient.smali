.class public interface abstract Lcom/appsflyer/api/PurchaseClient;
.super Ljava/lang/Object;
.source "PurchaseClient.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/api/PurchaseClient$Builder;,
        Lcom/appsflyer/api/PurchaseClient$Companion;,
        Lcom/appsflyer/api/PurchaseClient$InAppPurchaseEventDataSource;,
        Lcom/appsflyer/api/PurchaseClient$InAppPurchaseValidationResultListener;,
        Lcom/appsflyer/api/PurchaseClient$PurchaseEventDataSource;,
        Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseEventDataSource;,
        Lcom/appsflyer/api/PurchaseClient$SubscriptionPurchaseValidationResultListener;,
        Lcom/appsflyer/api/PurchaseClient$ValidationResultListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\n\u0008f\u0018\u0000 \u00062\u00020\u0001:\u0008\u0005\u0006\u0007\u0008\t\n\u000b\u000cJ\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0008\u0010\u0004\u001a\u00020\u0003H&\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/appsflyer/api/PurchaseClient;",
        "",
        "startObservingTransactions",
        "",
        "stopObservingTransactions",
        "Builder",
        "Companion",
        "InAppPurchaseEventDataSource",
        "InAppPurchaseValidationResultListener",
        "PurchaseEventDataSource",
        "SubscriptionPurchaseEventDataSource",
        "SubscriptionPurchaseValidationResultListener",
        "ValidationResultListener",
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
.field public static final Companion:Lcom/appsflyer/api/PurchaseClient$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/appsflyer/api/PurchaseClient$Companion;->$$INSTANCE:Lcom/appsflyer/api/PurchaseClient$Companion;

    sput-object v0, Lcom/appsflyer/api/PurchaseClient;->Companion:Lcom/appsflyer/api/PurchaseClient$Companion;

    return-void
.end method

.method public static getVERSION_NAME()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/appsflyer/api/PurchaseClient;->Companion:Lcom/appsflyer/api/PurchaseClient$Companion;

    invoke-virtual {v0}, Lcom/appsflyer/api/PurchaseClient$Companion;->getVERSION_NAME()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract startObservingTransactions()V
.end method

.method public abstract stopObservingTransactions()V
.end method
