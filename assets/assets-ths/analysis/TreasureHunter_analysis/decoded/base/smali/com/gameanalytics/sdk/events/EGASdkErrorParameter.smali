.class public final enum Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;
.super Ljava/lang/Enum;
.source "EGASdkErrorParameter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdNetwork:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdPlacement:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdSdkName:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum AdType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum CartType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum EventId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum FlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Message:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Progression01:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Progression02:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Progression03:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum PurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum ReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Severity:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Store:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

.field public static final enum Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;


# instance fields
.field private id:I

.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;
    .locals 26

    .line 3
    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->CartType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v6, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Store:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v7, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->FlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v8, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v9, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression01:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v10, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression02:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v11, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression03:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v12, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->EventId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v13, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v14, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Severity:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v15, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Message:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v16, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v17, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v18, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdSdkName:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v19, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdPlacement:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v20, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetwork:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v21, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v22, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v23, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->PurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v24, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    sget-object v25, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    filled-new-array/range {v1 .. v25}, [Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 5
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "Undefined"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 6
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x1

    const-string v2, "currency"

    const-string v3, "Currency"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 7
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x2

    const-string v2, "cart_type"

    const-string v3, "CartType"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->CartType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 8
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x3

    const-string v2, "item_type"

    const-string v3, "ItemType"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 9
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x4

    const-string v2, "item_id"

    const-string v3, "ItemId"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 10
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x5

    const-string v2, "store"

    const-string v3, "Store"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Store:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 11
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x6

    const-string v2, "flow_type"

    const-string v3, "FlowType"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->FlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 12
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/4 v1, 0x7

    const-string v2, "amount"

    const-string v3, "Amount"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 13
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x8

    const-string v2, "progression01"

    const-string v3, "Progression01"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression01:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 14
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x9

    const-string v2, "progression02"

    const-string v3, "Progression02"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression02:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 15
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xa

    const-string v2, "progression03"

    const-string v3, "Progression03"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression03:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 16
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xb

    const-string v2, "event_id"

    const-string v3, "EventId"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->EventId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 17
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xc

    const-string v2, "progression_status"

    const-string v3, "ProgressionStatus"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 18
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xd

    const-string v2, "severity"

    const-string v3, "Severity"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Severity:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 19
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xe

    const-string v2, "message"

    const/4 v3, 0x0

    sget-object v3, Landroidx/datastore/datastore/itUG/QiAuUPxlfBeefy;->RaCyup:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Message:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 20
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0xf

    const-string v2, "ad_action"

    const-string v3, "AdAction"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 21
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x10

    const-string v2, "ad_type"

    const-string v3, "AdType"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 22
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x11

    const-string v2, "ad_sdk_name"

    const-string v3, "AdSdkName"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdSdkName:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 23
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x12

    const-string v2, "ad_placement"

    const-string v3, "AdPlacement"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdPlacement:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 24
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x13

    const-string v2, "ad_network"

    const-string v3, "AdNetwork"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetwork:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 25
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x14

    const-string v2, "impression_data"

    const-string v3, "ImpressionData"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 26
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const/16 v1, 0x15

    const/4 v2, 0x0

    sget-object v2, Lkotlin/random/jdk8/sn/NstpdfCh;->bdwv:Ljava/lang/String;

    const-string v3, "AdNetworkVersion"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 27
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v1, "purchase_token"

    const/16 v2, 0x16

    const-string v3, "PurchaseToken"

    const/16 v4, 0x16

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->PurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 28
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v1, "product_id"

    const/16 v2, 0x17

    const-string v3, "ProductId"

    const/16 v4, 0x17

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 29
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v1, "receipt_info"

    const/16 v2, 0x18

    const-string v3, "ReceiptInfo"

    const/16 v4, 0x18

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    .line 3
    invoke-static {}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->$values()[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->$VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 36
    iput-object p3, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->value:Ljava/lang/String;

    .line 37
    iput p4, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->id:I

    return-void
.end method

.method public static valueOf(I)Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;
    .locals 5

    .line 42
    invoke-static {}, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->values()[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 44
    iget v4, v3, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 50
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;
    .locals 1

    .line 3
    const-class v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    return-object p0
.end method

.method public static values()[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;
    .locals 1

    .line 3
    sget-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->$VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-virtual {v0}, [Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->value:Ljava/lang/String;

    return-object v0
.end method
