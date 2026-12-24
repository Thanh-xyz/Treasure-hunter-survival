.class public interface abstract Lcom/appsflyer/api/PurchaseClient$PurchaseEventDataSource;
.super Ljava/lang/Object;
.source "PurchaseClient.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/appsflyer/api/PurchaseClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PurchaseEventDataSource"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<PurchaseType:",
        "Lcom/appsflyer/api/PurchaseEvent;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\u0008\u00e6\u0080\u0001\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u00020\u0003J\"\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00030\u00052\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0008H&\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/appsflyer/api/PurchaseClient$PurchaseEventDataSource;",
        "PurchaseType",
        "Lcom/appsflyer/api/PurchaseEvent;",
        "",
        "onNewPurchases",
        "",
        "",
        "purchaseEvents",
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


# virtual methods
.method public abstract onNewPurchases(Ljava/util/List;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TPurchaseType;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method
