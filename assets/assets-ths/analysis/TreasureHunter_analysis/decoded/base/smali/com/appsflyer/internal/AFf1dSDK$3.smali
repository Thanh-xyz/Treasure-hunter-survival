.class final Lcom/appsflyer/internal/AFf1dSDK$3;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lcom/appsflyer/lvl/AppsFlyerLVL$resultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/appsflyer/internal/AFf1dSDK;->getRevenue(JLandroid/content/Context;Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic AFAdRevenueData:Lcom/appsflyer/internal/AFf1dSDK;

.field private synthetic getMediationNetwork:Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;


# direct methods
.method constructor <init>(Lcom/appsflyer/internal/AFf1dSDK;Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/appsflyer/internal/AFf1dSDK$3;->AFAdRevenueData:Lcom/appsflyer/internal/AFf1dSDK;

    iput-object p2, p0, Lcom/appsflyer/internal/AFf1dSDK$3;->getMediationNetwork:Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLvlFailure(Ljava/lang/Exception;)V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/appsflyer/internal/AFf1dSDK$3;->getMediationNetwork:Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;

    const-string v1, "onLvlFailure with exception"

    invoke-interface {v0, v1, p1}, Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;->getRevenue(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public final onLvlResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 22
    iget-object v0, p0, Lcom/appsflyer/internal/AFf1dSDK$3;->getMediationNetwork:Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;

    invoke-interface {v0, p1, p2}, Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;->getMonetizationNetwork(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 26
    :cond_0
    iget-object p1, p0, Lcom/appsflyer/internal/AFf1dSDK$3;->getMediationNetwork:Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;

    .line 23
    const-string v0, "onLvlResult with error"

    if-nez p2, :cond_1

    .line 24
    new-instance p2, Ljava/lang/Exception;

    const-string v1, "AFLVL Invalid signature"

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0, p2}, Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;->getRevenue(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void

    .line 26
    :cond_1
    new-instance p2, Ljava/lang/Exception;

    const-string v1, "AFLVL Invalid signedData"

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0, p2}, Lcom/appsflyer/internal/AFf1dSDK$AFa1tSDK;->getRevenue(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method
