.class public final enum Lcom/gameanalytics/sdk/GAErrorSeverity;
.super Ljava/lang/Enum;
.source "GAErrorSeverity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gameanalytics/sdk/GAErrorSeverity;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Critical:Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Debug:Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Error:Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Info:Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Undefined:Lcom/gameanalytics/sdk/GAErrorSeverity;

.field public static final enum Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;


# instance fields
.field private id:I

.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/gameanalytics/sdk/GAErrorSeverity;
    .locals 6

    .line 6
    sget-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Undefined:Lcom/gameanalytics/sdk/GAErrorSeverity;

    sget-object v1, Lcom/gameanalytics/sdk/GAErrorSeverity;->Debug:Lcom/gameanalytics/sdk/GAErrorSeverity;

    sget-object v2, Lcom/gameanalytics/sdk/GAErrorSeverity;->Info:Lcom/gameanalytics/sdk/GAErrorSeverity;

    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    sget-object v4, Lcom/gameanalytics/sdk/GAErrorSeverity;->Error:Lcom/gameanalytics/sdk/GAErrorSeverity;

    sget-object v5, Lcom/gameanalytics/sdk/GAErrorSeverity;->Critical:Lcom/gameanalytics/sdk/GAErrorSeverity;

    filled-new-array/range {v0 .. v5}, [Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 8
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "Undefined"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Undefined:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 9
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x1

    const-string v2, "debug"

    const-string v3, "Debug"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Debug:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 10
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x2

    const-string v2, "info"

    const-string v3, "Info"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Info:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 11
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x3

    const/4 v2, 0x0

    sget-object v2, Lcom/google/firebase/components/qA/UjWRcYtOK;->ZOpb:Ljava/lang/String;

    const-string v3, "Warning"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 12
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x4

    const-string v2, "error"

    const-string v3, "Error"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Error:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 13
    new-instance v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    const/4 v1, 0x5

    const-string v2, "critical"

    const-string v3, "Critical"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/gameanalytics/sdk/GAErrorSeverity;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Critical:Lcom/gameanalytics/sdk/GAErrorSeverity;

    .line 6
    invoke-static {}, Lcom/gameanalytics/sdk/GAErrorSeverity;->$values()[Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->$VALUES:[Lcom/gameanalytics/sdk/GAErrorSeverity;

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

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput-object p3, p0, Lcom/gameanalytics/sdk/GAErrorSeverity;->value:Ljava/lang/String;

    .line 21
    iput p4, p0, Lcom/gameanalytics/sdk/GAErrorSeverity;->id:I

    return-void
.end method

.method public static valueOf(I)Lcom/gameanalytics/sdk/GAErrorSeverity;
    .locals 5

    .line 26
    invoke-static {}, Lcom/gameanalytics/sdk/GAErrorSeverity;->values()[Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 28
    iget v4, v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 34
    :cond_1
    sget-object p0, Lcom/gameanalytics/sdk/GAErrorSeverity;->Undefined:Lcom/gameanalytics/sdk/GAErrorSeverity;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gameanalytics/sdk/GAErrorSeverity;
    .locals 1

    .line 6
    const-class v0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gameanalytics/sdk/GAErrorSeverity;

    return-object p0
.end method

.method public static values()[Lcom/gameanalytics/sdk/GAErrorSeverity;
    .locals 1

    .line 6
    sget-object v0, Lcom/gameanalytics/sdk/GAErrorSeverity;->$VALUES:[Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-virtual {v0}, [Lcom/gameanalytics/sdk/GAErrorSeverity;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gameanalytics/sdk/GAErrorSeverity;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/gameanalytics/sdk/GAErrorSeverity;->value:Ljava/lang/String;

    return-object v0
.end method
