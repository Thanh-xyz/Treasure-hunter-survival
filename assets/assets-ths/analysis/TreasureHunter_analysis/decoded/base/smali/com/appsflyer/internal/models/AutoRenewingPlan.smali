.class public final Lcom/appsflyer/internal/models/AutoRenewingPlan;
.super Ljava/lang/Object;
.source "SubscriptionPurchase.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/internal/models/AutoRenewingPlan$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u001b\u0008\u0000\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0008J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J&\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u000fJ\u0013\u0010\u0010\u001a\u00020\u00032\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\t\u001a\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/appsflyer/internal/models/AutoRenewingPlan;",
        "",
        "autoRenewEnabled",
        "",
        "priceChangeDetails",
        "Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;",
        "(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)V",
        "getAutoRenewEnabled",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getPriceChangeDetails",
        "()Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)Lcom/appsflyer/internal/models/AutoRenewingPlan;",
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
.field public static final Companion:Lcom/appsflyer/internal/models/AutoRenewingPlan$Companion;


# instance fields
.field private final autoRenewEnabled:Ljava/lang/Boolean;

.field private final priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/appsflyer/internal/models/AutoRenewingPlan$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/appsflyer/internal/models/AutoRenewingPlan$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->Companion:Lcom/appsflyer/internal/models/AutoRenewingPlan$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)V
    .locals 0

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    iput-object p1, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    .line 231
    iput-object p2, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    return-void
.end method

.method public static synthetic copy$default(Lcom/appsflyer/internal/models/AutoRenewingPlan;Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;ILjava/lang/Object;)Lcom/appsflyer/internal/models/AutoRenewingPlan;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/appsflyer/internal/models/AutoRenewingPlan;->copy(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)Lcom/appsflyer/internal/models/AutoRenewingPlan;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component2()Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    return-object v0
.end method

.method public final copy(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)Lcom/appsflyer/internal/models/AutoRenewingPlan;
    .locals 1

    new-instance v0, Lcom/appsflyer/internal/models/AutoRenewingPlan;

    invoke-direct {v0, p1, p2}, Lcom/appsflyer/internal/models/AutoRenewingPlan;-><init>(Ljava/lang/Boolean;Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/appsflyer/internal/models/AutoRenewingPlan;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/appsflyer/internal/models/AutoRenewingPlan;

    iget-object v1, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    iget-object p1, p1, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAutoRenewEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getPriceChangeDetails()Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->autoRenewEnabled:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/appsflyer/internal/models/AutoRenewingPlan;->priceChangeDetails:Lcom/appsflyer/internal/models/SubscriptionItemPriceChangeDetails;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AutoRenewingPlan(autoRenewEnabled="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", priceChangeDetails="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
