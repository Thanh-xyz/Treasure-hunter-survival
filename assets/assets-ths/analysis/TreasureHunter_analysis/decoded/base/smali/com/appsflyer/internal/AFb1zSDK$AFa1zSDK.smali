.class public final Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lcom/appsflyer/internal/AFa1bSDK$AFa1uSDK;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/appsflyer/internal/AFb1zSDK;->getMonetizationNetwork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field private synthetic getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

.field private synthetic getMonetizationNetwork:J


# direct methods
.method constructor <init>(Lcom/appsflyer/internal/AFb1zSDK;J)V
    .locals 0

    iput-object p1, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    iput-wide p2, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMonetizationNetwork:J

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getRevenue(Ljava/lang/String;)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 6025
    iget-object v0, v0, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 75
    const-string v1, "error"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final getRevenue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 50
    const-string v0, "link"

    if-eqz p1, :cond_2

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Facebook Deferred AppLink data received: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/appsflyer/AFLogger;->afInfoLog(Ljava/lang/String;)V

    .line 52
    iget-object v1, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 1025
    iget-object v1, v1, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 52
    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    if-eqz p2, :cond_1

    .line 54
    iget-object p1, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 2025
    iget-object p1, p1, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz p1, :cond_1

    .line 55
    const-string v0, "target_url"

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz p3, :cond_3

    .line 58
    iget-object p1, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 59
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p2, Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 61
    const-string v1, "promo_code"

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    const-string p3, "deeplink_context"

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3025
    iget-object p1, p1, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz p1, :cond_3

    .line 63
    const-string p3, "extras"

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 67
    :cond_2
    iget-object p1, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 4025
    iget-object p1, p1, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz p1, :cond_3

    .line 67
    const/4 p2, 0x0

    sget-object p2, Lcom/google/android/gms/messaging/cpp/jw/lebkfTVpagPHM;->gSfD:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 70
    iget-wide v0, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMonetizationNetwork:J

    sub-long/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    .line 71
    iget-object p2, p0, Lcom/appsflyer/internal/AFb1zSDK$AFa1zSDK;->getMediationNetwork:Lcom/appsflyer/internal/AFb1zSDK;

    .line 5025
    iget-object p2, p2, Lcom/appsflyer/internal/AFb1zSDK;->getRevenue:Ljava/util/Map;

    if-eqz p2, :cond_4

    .line 71
    const-string p3, "ttr"

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-void
.end method
