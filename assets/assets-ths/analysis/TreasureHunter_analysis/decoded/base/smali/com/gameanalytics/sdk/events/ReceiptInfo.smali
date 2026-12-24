.class public final Lcom/gameanalytics/sdk/events/ReceiptInfo;
.super Ljava/lang/Object;
.source "ReceiptInfo.java"


# static fields
.field public static final STORE_GOOGLE_PLAY:Ljava/lang/String; = "google_play_store"


# instance fields
.field public final productId:Ljava/lang/String;

.field public final purchaseToken:Ljava/lang/String;

.field public final store:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/gameanalytics/sdk/events/ReceiptInfo;->store:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lcom/gameanalytics/sdk/events/ReceiptInfo;->productId:Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lcom/gameanalytics/sdk/events/ReceiptInfo;->purchaseToken:Ljava/lang/String;

    return-void
.end method

.method public static googlePlay(Ljava/lang/String;Ljava/lang/String;)Lcom/gameanalytics/sdk/events/ReceiptInfo;
    .locals 2

    .line 27
    new-instance v0, Lcom/gameanalytics/sdk/events/ReceiptInfo;

    const-string v1, "google_play_store"

    invoke-direct {v0, v1, p0, p1}, Lcom/gameanalytics/sdk/events/ReceiptInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
