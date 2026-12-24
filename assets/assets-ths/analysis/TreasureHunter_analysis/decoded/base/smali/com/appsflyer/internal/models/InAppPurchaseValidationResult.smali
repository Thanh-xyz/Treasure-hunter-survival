.class public final Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;
.super Ljava/lang/Object;
.source "InAppPurchaseValidationResult.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B#\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J+\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00032\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;",
        "",
        "success",
        "",
        "productPurchase",
        "Lcom/appsflyer/internal/models/ProductPurchase;",
        "failureData",
        "Lcom/appsflyer/internal/models/ValidationFailureData;",
        "(ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;)V",
        "getFailureData",
        "()Lcom/appsflyer/internal/models/ValidationFailureData;",
        "getProductPurchase",
        "()Lcom/appsflyer/internal/models/ProductPurchase;",
        "getSuccess",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field public static final Companion:Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;


# instance fields
.field private final failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

.field private final productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

.field private final success:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->Companion:Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;

    return-void
.end method

.method public constructor <init>(ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-boolean p1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    .line 7
    iput-object p2, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    .line 8
    iput-object p3, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    return-void
.end method

.method public static synthetic copy$default(Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;ILjava/lang/Object;)Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->copy(ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;)Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;

    move-result-object p0

    return-object p0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->Companion:Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;

    invoke-virtual {v0, p0}, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult$Companion;->fromJson(Lorg/json/JSONObject;)Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 1

    iget-boolean v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    return v0
.end method

.method public final component2()Lcom/appsflyer/internal/models/ProductPurchase;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    return-object v0
.end method

.method public final component3()Lcom/appsflyer/internal/models/ValidationFailureData;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    return-object v0
.end method

.method public final copy(ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;)Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;
    .locals 1

    new-instance v0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;-><init>(ZLcom/appsflyer/internal/models/ProductPurchase;Lcom/appsflyer/internal/models/ValidationFailureData;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;

    iget-boolean v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    iget-boolean v3, p1, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    iget-object v3, p1, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    iget-object p1, p1, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFailureData()Lcom/appsflyer/internal/models/ValidationFailureData;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    return-object v0
.end method

.method public final getProductPurchase()Lcom/appsflyer/internal/models/ProductPurchase;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    return-object v0
.end method

.method public final getSuccess()Z
    .locals 1

    .line 6
    iget-boolean v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/appsflyer/internal/models/ProductPurchase;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Lcom/appsflyer/internal/models/ValidationFailureData;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-boolean v0, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->success:Z

    iget-object v1, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->productPurchase:Lcom/appsflyer/internal/models/ProductPurchase;

    iget-object v2, p0, Lcom/appsflyer/internal/models/InAppPurchaseValidationResult;->failureData:Lcom/appsflyer/internal/models/ValidationFailureData;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "InAppPurchaseValidationResult(success="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", productPurchase="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", failureData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
