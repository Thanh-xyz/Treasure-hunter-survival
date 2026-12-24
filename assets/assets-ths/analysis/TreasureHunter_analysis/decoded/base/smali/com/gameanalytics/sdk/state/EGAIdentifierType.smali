.class public final enum Lcom/gameanalytics/sdk/state/EGAIdentifierType;
.super Ljava/lang/Enum;
.source "EGAIdentifierType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gameanalytics/sdk/state/EGAIdentifierType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

.field public static final enum CustomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

.field public static final enum LegacyGaid:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

.field public static final enum RandomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

.field public static final enum Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;


# instance fields
.field private id:I

.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 4

    .line 5
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    sget-object v1, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->RandomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    sget-object v2, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->CustomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    sget-object v3, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->LegacyGaid:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 7
    new-instance v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    const/4 v1, 0x0

    const-string v2, "unknown"

    const-string v3, "Unknown"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 8
    new-instance v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    const/4 v1, 0x1

    const-string v2, "random_id"

    const-string v3, "RandomId"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->RandomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 9
    new-instance v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    const/4 v1, 0x2

    const-string v2, "custom_id"

    const-string v3, "CustomId"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->CustomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 10
    new-instance v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    const/4 v1, 0x3

    const-string v2, "legacy_gaid"

    const-string v3, "LegacyGaid"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->LegacyGaid:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 5
    invoke-static {}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->$values()[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->$VALUES:[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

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

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    iput-object p3, p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->value:Ljava/lang/String;

    .line 18
    iput p4, p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->id:I

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 5

    .line 23
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 24
    invoke-static {}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->values()[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 25
    iget-object v4, v3, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->value:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 31
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    return-object p0
.end method

.method public static valueOf(I)Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 5

    .line 36
    invoke-static {}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->values()[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 38
    iget v4, v3, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 44
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 1

    .line 5
    const-class v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    return-object p0
.end method

.method public static values()[Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 1

    .line 5
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->$VALUES:[Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    invoke-virtual {v0}, [Lcom/gameanalytics/sdk/state/EGAIdentifierType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->value:Ljava/lang/String;

    return-object v0
.end method
