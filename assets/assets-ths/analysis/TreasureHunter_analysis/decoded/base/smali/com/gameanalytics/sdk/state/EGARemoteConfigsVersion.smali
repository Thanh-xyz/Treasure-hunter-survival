.class public final enum Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;
.super Ljava/lang/Enum;
.source "EGARemoteConfigsVersion.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

.field public static final enum Invalid:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

.field public static final enum V2:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

.field public static final enum V3:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;


# instance fields
.field private id:I

.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;
    .locals 3

    .line 3
    sget-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->Invalid:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    sget-object v1, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V2:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    sget-object v2, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V3:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    filled-new-array {v0, v1, v2}, [Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 5
    new-instance v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    const-string v1, "invalid"

    const/4 v2, -0x1

    const-string v3, "Invalid"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->Invalid:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    .line 6
    new-instance v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    const-string v1, "V2"

    const/4 v2, 0x1

    const-string/jumbo v3, "v2"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V2:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    .line 7
    new-instance v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    const-string/jumbo v1, "v3"

    const/4 v2, 0x3

    const-string v3, "V3"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V3:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    .line 3
    invoke-static {}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->$values()[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->$VALUES:[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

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

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 14
    iput-object p3, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->value:Ljava/lang/String;

    .line 15
    iput p4, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    return-void
.end method

.method public static valueOf(I)Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;
    .locals 5

    .line 20
    invoke-static {}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->values()[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 22
    iget v4, v3, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 28
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->Invalid:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;
    .locals 1

    .line 3
    const-class v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    return-object p0
.end method

.method public static values()[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;
    .locals 1

    .line 3
    sget-object v0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->$VALUES:[Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    invoke-virtual {v0}, [Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    return-object v0
.end method


# virtual methods
.method public Equals(Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;)Z
    .locals 0

    .line 38
    iget p1, p1, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    invoke-virtual {p0, p1}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->IsEqual(I)Z

    move-result p1

    return p1
.end method

.method public Id()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    return v0
.end method

.method public IsEqual(I)Z
    .locals 1

    .line 43
    iget v0, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public IsHigherEq(I)Z
    .locals 1

    .line 48
    iget v0, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public IsLower(I)Z
    .locals 1

    .line 53
    iget v0, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->id:I

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->value:Ljava/lang/String;

    return-object v0
.end method
