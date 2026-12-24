.class public final enum Lcom/gameanalytics/sdk/events/EGASdkErrorAction;
.super Ljava/lang/Enum;
.source "EGASdkErrorAction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gameanalytics/sdk/events/EGASdkErrorAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum DatabaseOpenOrCreate:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum DatabaseTooLarge:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum FailHttp400:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum FailHttp401:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum FailHttp500:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum FailHttpJsonDecode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum FailHttpJsonEncode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidAdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidAdNetworkName:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidAdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidAdType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidCurrency:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidEventIdCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidEventIdLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidFlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidLongString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidPurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidSeverity:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidStore:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum InvalidString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum JsonError:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum NotFoundInAvailableCurrencies:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum NotFoundInAvailableItemTypes:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum SqlBegin:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum SqlCommit:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum SqlRawQuery:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum SqlRollback:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum SqlSetColumn:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum StringEmptyOrNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

.field public static final enum WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;


# instance fields
.field private id:I

.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;
    .locals 40

    .line 3
    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidCurrency:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v6, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidStore:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v7, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidFlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v8, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->StringEmptyOrNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v9, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableCurrencies:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v10, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v11, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableItemTypes:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v12, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v13, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v14, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v15, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v16, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidSeverity:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v17, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidLongString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v18, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->DatabaseTooLarge:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v19, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->DatabaseOpenOrCreate:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v20, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlBegin:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v21, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlSetColumn:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v22, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlRawQuery:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v23, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlCommit:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v24, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlRollback:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v25, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->JsonError:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v26, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp400:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v27, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp401:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v28, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp500:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v29, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonDecode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v30, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonEncode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v31, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v32, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v33, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v34, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkName:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v35, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v36, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v37, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidPurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v38, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v39, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    filled-new-array/range {v1 .. v39}, [Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 5
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "Undefined"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 6
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x1

    const-string v2, "invalid_currency"

    const-string v3, "InvalidCurrency"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidCurrency:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 7
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x2

    const-string v2, "invalid_short_string"

    const-string v3, "InvalidShortString"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 8
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x3

    const-string v2, "invalid_event_part_length"

    const-string v3, "InvalidEventPartLength"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 9
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x4

    const-string v2, "invalid_event_part_characters"

    const-string v3, "InvalidEventPartCharacters"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 10
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x5

    const-string v2, "invalid_store"

    const-string v3, "InvalidStore"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidStore:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 11
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x6

    const-string v2, "invalid_flow_type"

    const-string v3, "InvalidFlowType"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidFlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 12
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/4 v1, 0x7

    const-string v2, "string_empty_or_null"

    const-string v3, "StringEmptyOrNull"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->StringEmptyOrNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 13
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0x8

    const-string v2, "not_found_in_available_currencies"

    const-string v3, "NotFoundInAvailableCurrencies"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableCurrencies:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 14
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0x9

    const-string v2, "invalid_amount"

    const-string v3, "InvalidAmount"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 15
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0xa

    const-string v2, "not_found_in_available_item_types"

    const-string v3, "NotFoundInAvailableItemTypes"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableItemTypes:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 16
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0xb

    const-string/jumbo v2, "wrong_progression_order"

    const-string v3, "WrongProgressionOrder"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 17
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0xc

    const-string v2, "invalid_event_id_length"

    const-string v3, "InvalidEventIdLength"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 18
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const/16 v1, 0xd

    const-string v2, "invalid_event_id_characters"

    const-string v3, "InvalidEventIdCharacters"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 19
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "InvalidProgressionStatus"

    const/16 v2, 0xe

    const-string v3, "invalid_progression_status"

    const/16 v4, 0xf

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 20
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "InvalidSeverity"

    const-string v2, "invalid_severity"

    const/16 v3, 0x10

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidSeverity:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 21
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "InvalidLongString"

    const-string v2, "invalid_long_string"

    const/16 v4, 0x11

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidLongString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 22
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "DatabaseTooLarge"

    const-string v2, "db_too_large"

    const/16 v3, 0x12

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->DatabaseTooLarge:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 23
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "DatabaseOpenOrCreate"

    const-string v2, "db_open_or_create"

    const/16 v4, 0x13

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->DatabaseOpenOrCreate:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 24
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "SqlBegin"

    const-string v2, "sql_begin"

    const/16 v3, 0x14

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlBegin:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 25
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "SqlSetColumn"

    const-string v2, "sql_set_column"

    const/16 v4, 0x15

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlSetColumn:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 26
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "SqlRawQuery"

    const-string v2, "sql_raw_query"

    const/16 v3, 0x16

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlRawQuery:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 27
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "sql_commit"

    const/16 v2, 0x17

    const-string v4, "SqlCommit"

    invoke-direct {v0, v4, v3, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlCommit:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 28
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "sql_rollback"

    const/16 v2, 0x18

    const-string v3, "SqlRollback"

    const/16 v4, 0x17

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->SqlRollback:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 29
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "json_error"

    const/16 v2, 0x19

    const-string v3, "JsonError"

    const/16 v4, 0x18

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->JsonError:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 30
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "fail_http_400"

    const/16 v2, 0x1a

    const-string v3, "FailHttp400"

    const/16 v4, 0x19

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp400:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 31
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "fail_http_401"

    const/16 v2, 0x1b

    const-string v3, "FailHttp401"

    const/16 v4, 0x1a

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp401:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 32
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "fail_http_500"

    const/16 v2, 0x1c

    const-string v3, "FailHttp500"

    const/16 v4, 0x1b

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttp500:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 33
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "fail_http_json_decode"

    const/16 v2, 0x1d

    const-string v3, "FailHttpJsonDecode"

    const/16 v4, 0x1c

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonDecode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 34
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "fail_http_json_encode"

    const/16 v2, 0x1e

    const-string v3, "FailHttpJsonEncode"

    const/16 v4, 0x1d

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonEncode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 35
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_ad_action"

    const/16 v2, 0x1f

    const-string v3, "InvalidAdAction"

    const/16 v4, 0x1e

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 36
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_ad_type"

    const/16 v2, 0x20

    const-string v3, "InvalidAdType"

    const/16 v4, 0x1f

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 37
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_string"

    const/16 v2, 0x21

    const-string v3, "InvalidString"

    const/16 v4, 0x20

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 38
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_ad_network"

    const/16 v2, 0x22

    const-string v3, "InvalidAdNetworkName"

    const/16 v4, 0x21

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkName:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 39
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "impression_data_null"

    const/16 v2, 0x23

    const/4 v3, 0x0

    sget-object v3, Lcom/google/gson/annotations/bZO/UgsZr;->vBFpEPTDlm:Ljava/lang/String;

    const/16 v4, 0x22

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 40
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_ad_network_version"

    const/16 v2, 0x24

    const-string v3, "InvalidAdNetworkVersion"

    const/16 v4, 0x23

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 41
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_purchase_token"

    const/16 v2, 0x25

    const-string v3, "InvalidPurchaseToken"

    const/16 v4, 0x24

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidPurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 42
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_product_id"

    const/16 v2, 0x26

    const-string v3, "InvalidProductId"

    const/16 v4, 0x25

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 43
    new-instance v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    const-string v1, "invalid_receipt_info"

    const/16 v2, 0x27

    const-string v3, "InvalidReceiptInfo"

    const/16 v4, 0x26

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    .line 3
    invoke-static {}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->$values()[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->$VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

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

    .line 49
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 50
    iput-object p3, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->value:Ljava/lang/String;

    .line 51
    iput p4, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->id:I

    return-void
.end method

.method public static valueOf(I)Lcom/gameanalytics/sdk/events/EGASdkErrorAction;
    .locals 5

    .line 56
    invoke-static {}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->values()[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 58
    iget v4, v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 64
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gameanalytics/sdk/events/EGASdkErrorAction;
    .locals 1

    .line 3
    const-class v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    return-object p0
.end method

.method public static values()[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;
    .locals 1

    .line 3
    sget-object v0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->$VALUES:[Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    invoke-virtual {v0}, [Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->value:Ljava/lang/String;

    return-object v0
.end method
