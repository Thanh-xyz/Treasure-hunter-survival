.class public final Lcom/appsflyer/internal/models/CanceledStateContext;
.super Ljava/lang/Object;
.source "SubscriptionPurchase.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/internal/models/CanceledStateContext$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u0000 \u001f2\u00020\u0001:\u0001\u001fB/\u0008\u0000\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\tH\u00c6\u0003J9\u0010\u0017\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tH\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006 "
    }
    d2 = {
        "Lcom/appsflyer/internal/models/CanceledStateContext;",
        "",
        "developerInitiatedCancellation",
        "Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;",
        "replacementCancellation",
        "Lcom/appsflyer/internal/models/ReplacementCancellation;",
        "systemInitiatedCancellation",
        "Lcom/appsflyer/internal/models/SystemInitiatedCancellation;",
        "userInitiatedCancellation",
        "Lcom/appsflyer/internal/models/UserInitiatedCancellation;",
        "(Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;)V",
        "getDeveloperInitiatedCancellation",
        "()Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;",
        "getReplacementCancellation",
        "()Lcom/appsflyer/internal/models/ReplacementCancellation;",
        "getSystemInitiatedCancellation",
        "()Lcom/appsflyer/internal/models/SystemInitiatedCancellation;",
        "getUserInitiatedCancellation",
        "()Lcom/appsflyer/internal/models/UserInitiatedCancellation;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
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
.field public static final Companion:Lcom/appsflyer/internal/models/CanceledStateContext$Companion;


# instance fields
.field private final developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

.field private final replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

.field private final systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

.field private final userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/appsflyer/internal/models/CanceledStateContext$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/appsflyer/internal/models/CanceledStateContext$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/appsflyer/internal/models/CanceledStateContext;->Companion:Lcom/appsflyer/internal/models/CanceledStateContext$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    .line 53
    iput-object p2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    .line 54
    iput-object p3, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    .line 55
    iput-object p4, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    return-void
.end method

.method public static synthetic copy$default(Lcom/appsflyer/internal/models/CanceledStateContext;Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;ILjava/lang/Object;)Lcom/appsflyer/internal/models/CanceledStateContext;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/appsflyer/internal/models/CanceledStateContext;->copy(Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;)Lcom/appsflyer/internal/models/CanceledStateContext;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    return-object v0
.end method

.method public final component2()Lcom/appsflyer/internal/models/ReplacementCancellation;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    return-object v0
.end method

.method public final component3()Lcom/appsflyer/internal/models/SystemInitiatedCancellation;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    return-object v0
.end method

.method public final component4()Lcom/appsflyer/internal/models/UserInitiatedCancellation;
    .locals 1

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    return-object v0
.end method

.method public final copy(Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;)Lcom/appsflyer/internal/models/CanceledStateContext;
    .locals 1

    new-instance v0, Lcom/appsflyer/internal/models/CanceledStateContext;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/appsflyer/internal/models/CanceledStateContext;-><init>(Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;Lcom/appsflyer/internal/models/ReplacementCancellation;Lcom/appsflyer/internal/models/SystemInitiatedCancellation;Lcom/appsflyer/internal/models/UserInitiatedCancellation;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/appsflyer/internal/models/CanceledStateContext;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/appsflyer/internal/models/CanceledStateContext;

    iget-object v1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    iget-object v3, p1, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    iget-object v3, p1, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    iget-object v3, p1, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    iget-object p1, p1, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDeveloperInitiatedCancellation()Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    return-object v0
.end method

.method public final getReplacementCancellation()Lcom/appsflyer/internal/models/ReplacementCancellation;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    return-object v0
.end method

.method public final getSystemInitiatedCancellation()Lcom/appsflyer/internal/models/SystemInitiatedCancellation;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    return-object v0
.end method

.method public final getUserInitiatedCancellation()Lcom/appsflyer/internal/models/UserInitiatedCancellation;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/appsflyer/internal/models/ReplacementCancellation;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/appsflyer/internal/models/SystemInitiatedCancellation;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Lcom/appsflyer/internal/models/UserInitiatedCancellation;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->developerInitiatedCancellation:Lcom/appsflyer/internal/models/DeveloperInitiatedCancellation;

    iget-object v1, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->replacementCancellation:Lcom/appsflyer/internal/models/ReplacementCancellation;

    iget-object v2, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->systemInitiatedCancellation:Lcom/appsflyer/internal/models/SystemInitiatedCancellation;

    iget-object v3, p0, Lcom/appsflyer/internal/models/CanceledStateContext;->userInitiatedCancellation:Lcom/appsflyer/internal/models/UserInitiatedCancellation;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CanceledStateContext(developerInitiatedCancellation="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", replacementCancellation="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", systemInitiatedCancellation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", userInitiatedCancellation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
