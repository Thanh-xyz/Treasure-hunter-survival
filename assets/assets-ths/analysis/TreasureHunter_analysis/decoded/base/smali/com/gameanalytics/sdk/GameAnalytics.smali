.class public Lcom/gameanalytics/sdk/GameAnalytics;
.super Ljava/lang/Object;
.source "GameAnalytics.java"


# static fields
.field public static final BANNER:Ljava/lang/String; = "BANNER"

.field public static final INTERSTITIAL:Ljava/lang/String; = "INTERSTITIAL"

.field private static final MAX_RETRIES:I = 0x1f4

.field public static final NATIVE:Ljava/lang/String; = "NATIVE"

.field public static final REWARDED_INTERSTITIAL:Ljava/lang/String; = "REWARDED_INTERSTITIAL"

.field public static final REWARDED_VIDEO:Ljava/lang/String; = "REWARDED_VIDEO"

.field private static currentRetries:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetcurrentRetries()I
    .locals 1

    sget v0, Lcom/gameanalytics/sdk/GameAnalytics;->currentRetries:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputcurrentRetries(I)V
    .locals 0

    sput p0, Lcom/gameanalytics/sdk/GameAnalytics;->currentRetries:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smisSdkReady(Z)Z
    .locals 0

    invoke-static {p0}, Lcom/gameanalytics/sdk/GameAnalytics;->isSdkReady(Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisSdkReady(ZZ)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->isSdkReady(ZZ)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisSdkReady(ZZLjava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->isSdkReady(ZZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1973
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object p0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 1841
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object v0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object v1

    invoke-static {p4}, Lcom/gameanalytics/sdk/GAAdError;->valueOf(I)Lcom/gameanalytics/sdk/GAAdError;

    move-result-object v4

    const/4 v5, 0x0

    move-object p0, v5

    check-cast p0, Ljava/util/Map;

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 7

    .line 1870
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object v0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object v1

    invoke-static {p4}, Lcom/gameanalytics/sdk/GAAdError;->valueOf(I)Lcom/gameanalytics/sdk/GAAdError;

    move-result-object v4

    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const/4 v6, 0x0

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 0

    .line 1856
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object p0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object p1

    invoke-static {p4}, Lcom/gameanalytics/sdk/GAAdError;->valueOf(I)Lcom/gameanalytics/sdk/GAAdError;

    move-result-object p4

    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p5

    invoke-static/range {p0 .. p6}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;J)V
    .locals 7

    .line 1708
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object v0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object v1

    const/4 v6, 0x0

    move-object p0, v6

    check-cast p0, Ljava/util/Map;

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 8

    .line 1737
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object v0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object v1

    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    const/4 v7, 0x0

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V
    .locals 0

    .line 1723
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object p0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object p1

    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p6

    invoke-static/range {p0 .. p7}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 2000
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object v0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object v1

    invoke-static {p4}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const/4 v5, 0x0

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 1987
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAAdAction;->valueOf(I)Lcom/gameanalytics/sdk/GAAdAction;

    move-result-object p0

    invoke-static {p1}, Lcom/gameanalytics/sdk/GAAdType;->valueOf(I)Lcom/gameanalytics/sdk/GAAdType;

    move-result-object p1

    invoke-static {p4}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p4

    invoke-static/range {p0 .. p5}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 2012
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 7

    const/4 v6, 0x0

    .line 1750
    move-object v0, v6

    check-cast v0, Ljava/util/Map;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-object v6, p6

    .line 1764
    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1779
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1781
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$32;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics$32;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 1802
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$33;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-wide v7, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v2 .. v10}, Lcom/gameanalytics/sdk/GameAnalytics$33;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;)V
    .locals 6

    const/4 v5, 0x0

    .line 1883
    move-object v0, v5

    check-cast v0, Ljava/util/Map;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gameanalytics/sdk/GAAdError;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1897
    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gameanalytics/sdk/GAAdError;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1912
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1914
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$34;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/gameanalytics/sdk/GameAnalytics$34;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 1935
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$35;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    move/from16 v9, p6

    invoke-direct/range {v2 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics$35;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/GAAdError;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 2025
    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAAdAction;",
            "Lcom/gameanalytics/sdk/GAAdType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 2039
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2041
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$36;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics$36;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    .line 2062
    new-instance p0, Lcom/gameanalytics/sdk/GameAnalytics$37;

    move v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/gameanalytics/sdk/GameAnalytics$37;-><init>(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 501
    const-string v6, ""

    const-string v7, ""

    const-string v5, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;)V
    .locals 8

    const/4 v6, 0x0

    .line 573
    move-object v0, v6

    check-cast v0, Ljava/util/Map;

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/lang/String;)V
    .locals 8

    .line 588
    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/lang/String;Z)V
    .locals 0

    .line 604
    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p6

    invoke-static/range {p0 .. p7}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gameanalytics/sdk/events/ReceiptInfo;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 619
    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gameanalytics/sdk/events/ReceiptInfo;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 635
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 637
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$16;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics$16;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 659
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$17;

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v2 .. v10}, Lcom/gameanalytics/sdk/GameAnalytics$17;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 544
    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    const/4 v9, 0x0

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v8, 0x0

    .line 703
    move-object v0, v8

    check-cast v0, Ljava/util/Map;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v8}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 720
    invoke-static/range {p8 .. p8}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 738
    invoke-static {p8}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p8

    invoke-static/range {p0 .. p9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 755
    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 773
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 775
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$18;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    invoke-direct/range {v1 .. v11}, Lcom/gameanalytics/sdk/GameAnalytics$18;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 797
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$19;

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move/from16 v12, p9

    invoke-direct/range {v2 .. v12}, Lcom/gameanalytics/sdk/GameAnalytics$19;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 10

    .line 559
    const-string v7, ""

    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    const-string v5, ""

    const-string v6, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 515
    const-string v7, ""

    const/4 v9, 0x0

    const-string v5, ""

    const-string v6, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v8, p5

    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 530
    const-string v6, ""

    const-string v7, ""

    const-string v5, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v8, p5

    move/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics;->addBusinessEvent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 1380
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;D)V
    .locals 2

    const/4 v0, 0x0

    .line 1481
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, p2, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;DLjava/lang/String;)V
    .locals 1

    .line 1492
    invoke-static {p3}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p3

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;DLjava/lang/String;Z)V
    .locals 0

    .line 1504
    invoke-static {p3}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p3

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;DLjava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1515
    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1527
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1529
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$28;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics$28;-><init>(Ljava/lang/String;DLjava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    :cond_0
    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p4

    .line 1550
    new-instance p0, Lcom/gameanalytics/sdk/GameAnalytics$29;

    move v7, v6

    move-object v6, v5

    move-wide v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics$29;-><init>(Ljava/lang/String;DLjava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1390
    invoke-static {p1}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 1401
    invoke-static {p1}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1411
    invoke-static {p0, p1, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addDesignEvent(Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1422
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1424
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$26;

    invoke-direct {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics$26;-><init>(Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 1445
    :cond_0
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$27;

    invoke-direct {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics$27;-><init>(Ljava/lang/String;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addErrorEvent(ILjava/lang/String;)V
    .locals 0

    .line 1586
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAErrorSeverity;->valueOf(I)Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    return-void
.end method

.method public static addErrorEvent(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1597
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAErrorSeverity;->valueOf(I)Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object p0

    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addErrorEvent(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 1609
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAErrorSeverity;->valueOf(I)Lcom/gameanalytics/sdk/GAErrorSeverity;

    move-result-object p0

    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p0, p1, p2, p3}, Lcom/gameanalytics/sdk/GameAnalytics;->addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 1619
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAErrorSeverity;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1630
    invoke-static {p0, p1, p2, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAErrorSeverity;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1642
    new-instance v5, Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;

    invoke-direct {v5}, Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;-><init>()V

    .line 1643
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1645
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$30;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics$30;-><init>(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;ZLcom/gameanalytics/sdk/GAPlatform$FunctionInfo;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    :cond_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    .line 1668
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$31;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics$31;-><init>(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Ljava/util/Map;ZLcom/gameanalytics/sdk/GAPlatform$FunctionInfo;)V

    const-wide/16 p0, 0x1

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addImpressionAdMobEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2506
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2507
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionAdMobEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2511
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionAdMobEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2525
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2526
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionAdMobEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2530
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionAdMobEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2541
    const-string v0, "admob"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionAdMobEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2552
    const-string v0, "admob"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionAequusEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2448
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2449
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionAequusEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2453
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionAequusEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2467
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2468
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionAequusEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2472
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionAequusEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2483
    const-string v0, "aequus"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionAequusEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2494
    const-string v0, "aequus"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2577
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2578
    invoke-static {p3}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p0, p1, v0, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2582
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 2598
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2599
    invoke-static {p3}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p0, p1, v0, p2, p4}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2603
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    const/4 v0, 0x0

    .line 2563
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, p2, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2616
    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 2629
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2631
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$38;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics$38;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    .line 2652
    new-instance p0, Lcom/gameanalytics/sdk/GameAnalytics$39;

    move v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics$39;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addImpressionFyberEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2158
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2159
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionFyberEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2163
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionFyberEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2177
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2178
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionFyberEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2182
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionFyberEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2193
    const-string v0, "fyber"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionFyberEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2204
    const-string v0, "fyber"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionHyperBidEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2332
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2333
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionHyperBidEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2337
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionHyperBidEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2351
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2352
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionHyperBidEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2356
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionHyperBidEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2367
    const-string v0, "hyperbid"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionHyperBidEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2378
    const-string v0, "hyperbid"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionIronSourceEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2216
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2217
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionIronSourceEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2221
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionIronSourceEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2235
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2236
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionIronSourceEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2240
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionIronSourceEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2251
    const-string v0, "ironsource"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionIronSourceEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2262
    const-string v0, "ironsource"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionMaxEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2390
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2391
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionMaxEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2395
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionMaxEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2409
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2410
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionMaxEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2414
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionMaxEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2425
    const-string v0, "max"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionMaxEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2436
    const-string v0, "max"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionMoPubEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2100
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2101
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionMoPubEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2105
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionMoPubEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2119
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2120
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionMoPubEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2124
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionMoPubEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2135
    const-string v0, "mopub"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionMoPubEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2146
    const-string v0, "mopub"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addImpressionTopOnEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2274
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2275
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionTopOnEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2279
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionTopOnEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2293
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2294
    invoke-static {p2}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionTopOnEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2298
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

.method public static addImpressionTopOnEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 2309
    const-string v0, "topon"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static addImpressionTopOnEvent(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2320
    const-string v0, "topon"

    invoke-static {v0, p0, p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->addImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1115
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V
    .locals 0

    .line 1247
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object p0

    invoke-static/range {p0 .. p5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;)V
    .locals 8

    .line 1261
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object v0

    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    const/4 v7, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;Z)V
    .locals 0

    .line 1276
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object p0

    invoke-static {p6}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p6

    invoke-static/range {p0 .. p7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1142
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object v0

    invoke-static {p4}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 1129
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->valueOf(I)Lcom/gameanalytics/sdk/GAProgressionStatus;

    move-result-object p0

    invoke-static {p4}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p4

    invoke-static/range {p0 .. p5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;)V
    .locals 1

    .line 969
    const-string v0, ""

    invoke-static {p0, p1, v0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;D)V
    .locals 6

    .line 1003
    const-string v2, ""

    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;DLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1028
    const-string v3, ""

    const/4 v7, 0x0

    const-string v2, ""

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move-object v6, p4

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1016
    const-string v2, ""

    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1039
    const-string v0, ""

    invoke-static {p0, p1, p2, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;D)V
    .locals 6

    .line 1076
    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1103
    const-string v3, ""

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p3

    move-object v6, p5

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1090
    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v4, p3

    move-object v6, p5

    move v7, p6

    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 1154
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-static {p0, p1, p2, p3, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V
    .locals 7

    const/4 v6, 0x0

    .line 1289
    move-object v0, v6

    check-cast v0, Ljava/util/Map;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-object v6, p6

    .line 1303
    invoke-static/range {v0 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1318
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1320
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$24;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics$24;-><init>(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 1343
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$25;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-wide v7, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v2 .. v10}, Lcom/gameanalytics/sdk/GameAnalytics$25;-><init>(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 1167
    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1181
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1183
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$22;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/gameanalytics/sdk/GameAnalytics$22;-><init>(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    .line 1206
    new-instance p0, Lcom/gameanalytics/sdk/GameAnalytics$23;

    move v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/gameanalytics/sdk/GameAnalytics$23;-><init>(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1064
    const-string v3, ""

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 1052
    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 992
    const-string v3, ""

    const/4 v5, 0x0

    const-string v2, ""

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAProgressionStatus;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 981
    const-string v2, ""

    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V
    .locals 0

    .line 3004
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->addRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V

    return-void
.end method

.method public static addResourceEvent(ILjava/lang/String;FLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 837
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAResourceFlowType;->valueOf(I)Lcom/gameanalytics/sdk/GAResourceFlowType;

    move-result-object p0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addResourceEvent(ILjava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 851
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAResourceFlowType;->valueOf(I)Lcom/gameanalytics/sdk/GAResourceFlowType;

    move-result-object v0

    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addResourceEvent(ILjava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 866
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAResourceFlowType;->valueOf(I)Lcom/gameanalytics/sdk/GAResourceFlowType;

    move-result-object p0

    invoke-static {p5}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p5

    invoke-static/range {p0 .. p6}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v5, 0x0

    .line 879
    move-object v0, v5

    check-cast v0, Ljava/util/Map;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAResourceFlowType;",
            "Ljava/lang/String;",
            "F",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 893
    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/GameAnalytics;->addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void
.end method

.method public static addResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gameanalytics/sdk/GAResourceFlowType;",
            "Ljava/lang/String;",
            "F",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    .line 908
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 910
    new-instance v1, Lcom/gameanalytics/sdk/GameAnalytics$20;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/gameanalytics/sdk/GameAnalytics$20;-><init>(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 932
    :cond_0
    new-instance v2, Lcom/gameanalytics/sdk/GameAnalytics$21;

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    move/from16 v9, p6

    invoke-direct/range {v2 .. v9}, Lcom/gameanalytics/sdk/GameAnalytics$21;-><init>(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;FLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    const-wide/16 p0, 0x1

    invoke-static {v2, p0, p1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskDelayed(Lcom/gameanalytics/sdk/threading/IBlock;J)V

    return-void
.end method

.method public static configureAutoDetectAppVersion(Z)V
    .locals 1

    .line 283
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$9;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$9;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static varargs configureAvailableCustomDimensions01([Ljava/lang/String;)V
    .locals 1

    .line 62
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$1;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$1;-><init>([Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static varargs configureAvailableCustomDimensions02([Ljava/lang/String;)V
    .locals 1

    .line 89
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$2;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$2;-><init>([Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static varargs configureAvailableCustomDimensions03([Ljava/lang/String;)V
    .locals 1

    .line 116
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$3;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$3;-><init>([Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static varargs configureAvailableResourceCurrencies([Ljava/lang/String;)V
    .locals 1

    .line 143
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$4;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$4;-><init>([Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static varargs configureAvailableResourceItemTypes([Ljava/lang/String;)V
    .locals 1

    .line 170
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$5;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$5;-><init>([Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static configureBuild(Ljava/lang/String;)V
    .locals 1

    .line 197
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$6;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$6;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static configureExternalUserId(Ljava/lang/String;)V
    .locals 1

    .line 342
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$11;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$11;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static configureGameEngineVersion(Ljava/lang/String;)V
    .locals 1

    .line 252
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$8;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$8;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static configureIsHacked(Z)V
    .locals 1

    .line 372
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$12;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$12;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static configureIsLimitedAdTracking(Z)V
    .locals 1

    .line 416
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$14;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$14;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static configureSdkGameEngineVersion(Ljava/lang/String;)V
    .locals 1

    .line 225
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$7;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$7;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static configureUserId(Ljava/lang/String;)V
    .locals 1

    .line 309
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$10;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$10;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static configureWritableFilePath(Ljava/lang/String;)V
    .locals 1

    .line 394
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$13;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$13;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static enableFpsHistogram(Z)V
    .locals 1

    .line 3211
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

    return-void
.end method

.method public static enableHealthHardwareInfo(Z)V
    .locals 1

    .line 3242
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/health/GAHealth;->enableHardwareTracking:Z

    .line 3243
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryTracking:Z

    return-void
.end method

.method public static enableMemoryHistogram(Z)V
    .locals 1

    .line 3231
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-virtual {v0, p0}, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemorySampling(Z)V

    return-void
.end method

.method public static enableSDKInitEvent(Z)V
    .locals 0

    .line 3202
    sput-boolean p0, Lcom/gameanalytics/sdk/events/GAEvents;->isSdkInitEventEnabled:Z

    return-void
.end method

.method public static endSession()V
    .locals 1

    .line 3067
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->useManualSessionHandling()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3069
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->onStop()V

    :cond_0
    return-void
.end method

.method public static getABTestingId()Ljava/lang/String;
    .locals 1

    .line 3024
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getABTestingId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getABTestingVariantId()Ljava/lang/String;
    .locals 1

    .line 3029
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getABTestingVariantId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getElapsedSessionTime()J
    .locals 2

    .line 366
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedSessionTime(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getElapsedTimeFromAllSessions()J
    .locals 2

    .line 368
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedTotalSessionTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getExternalUserId()Ljava/lang/String;
    .locals 1

    .line 363
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getExternalUserId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final getRemoteConfigsContentAsJson()Lorg/json/JSONObject;
    .locals 1

    .line 3019
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsContentAsJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public static getRemoteConfigsContentAsString()Ljava/lang/String;
    .locals 1

    .line 3014
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsContentAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getRemoteConfigsValueAsJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 2984
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsJsonValue(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static getRemoteConfigsValueAsString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2989
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->getRemoteConfigsValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRemoteConfigsValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2994
    invoke-static {p0, p1}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUserId()Ljava/lang/String;
    .locals 1

    .line 359
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getUserId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static initialize(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 446
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAPlatform;->initialize(Landroid/app/Activity;)V

    .line 447
    invoke-static {}, Lcom/gameanalytics/sdk/health/GAHealth;->initialize()V

    .line 448
    invoke-static {p1, p2}, Lcom/gameanalytics/sdk/GameAnalytics;->initialize(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static initialize(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 453
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 455
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$15;

    invoke-direct {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics$15;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void

    .line 485
    :cond_0
    const-string p0, "Initialize error: You must call GAPlatform.initialize before GameAnalytics.initialize. Or add the activity to GameAnalytics.initialize."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return-void
.end method

.method public static isRemoteConfigsReady()Z
    .locals 1

    .line 2999
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isRemoteConfigsReady()Z

    move-result v0

    return v0
.end method

.method private static isSdkReady(Z)Z
    .locals 1

    const/4 v0, 0x1

    .line 3140
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->isSdkReady(ZZ)Z

    move-result p0

    return p0
.end method

.method private static isSdkReady(ZZ)Z
    .locals 1

    .line 3145
    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->isSdkReady(ZZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isSdkReady(ZZLjava/lang/String;)Z
    .locals 2

    .line 3150
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 3152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3156
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/store/GAStore;->getTableReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 3160
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "Datastore not initialized"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    :cond_1
    return v1

    :cond_2
    if-eqz p0, :cond_4

    .line 3165
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_4

    if-eqz p1, :cond_3

    .line 3169
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "SDK is not initialized"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    :cond_3
    return v1

    :cond_4
    if-eqz p0, :cond_6

    .line 3174
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_6

    if-eqz p1, :cond_5

    .line 3178
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "SDK is disabled"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    :cond_5
    return v1

    :cond_6
    if-eqz p0, :cond_8

    .line 3184
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->sessionIsStarted()Z

    move-result p0

    if-nez p0, :cond_8

    if-eqz p1, :cond_7

    .line 3188
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "Session has not started yet"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    :cond_7
    return v1

    :cond_8
    const/4 p0, 0x1

    return p0
.end method

.method private static jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 3114
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 3115
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 3122
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 3123
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3125
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3126
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    :goto_1
    return-object v1

    :catch_0
    move-exception v0

    .line 3131
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "jsonStringToMap: failed to decode jsonString="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 3132
    invoke-static {}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->getInstance()Lcom/gameanalytics/sdk/http/GAHTTPApi;

    move-result-object v2

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->Json:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->JsonStringToMap:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->JsonError:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getGameKey()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSecretKey()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {v2 .. v8}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->sendSdkErrorEvent(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method static onResume()V
    .locals 1

    .line 3075
    invoke-static {}, Lcom/gameanalytics/sdk/threading/GAThreading;->start()V

    .line 3076
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$53;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/GameAnalytics$53;-><init>()V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static onStop()V
    .locals 1

    .line 3094
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$54;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/GameAnalytics$54;-><init>()V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static pauseTimer(Ljava/lang/String;)V
    .locals 0

    .line 2900
    invoke-static {p0}, Lcom/gameanalytics/sdk/utilities/Stopwatch;->pauseTimer(Ljava/lang/String;)V

    return-void
.end method

.method public static removeRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V
    .locals 0

    .line 3009
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->removeRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V

    return-void
.end method

.method public static resumeTimer(Ljava/lang/String;)V
    .locals 0

    .line 2905
    invoke-static {p0}, Lcom/gameanalytics/sdk/utilities/Stopwatch;->resumeTimer(Ljava/lang/String;)V

    return-void
.end method

.method static setAppBuild(I)V
    .locals 1

    .line 2967
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$51;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$51;-><init>(I)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static setAppVersion(Ljava/lang/String;)V
    .locals 1

    .line 2952
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$50;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$50;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setBaseUrl(Ljava/lang/String;)V
    .locals 1

    .line 51
    invoke-static {}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->getInstance()Lcom/gameanalytics/sdk/http/GAHTTPApi;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->setBaseUrl(Ljava/lang/String;)V

    return-void
.end method

.method static setBundleIdentifier(Ljava/lang/String;)V
    .locals 1

    .line 2937
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$49;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$49;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method static setConnectionType(Ljava/lang/String;)V
    .locals 1

    .line 2915
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$48;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$48;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setCustomDimension01(Ljava/lang/String;)V
    .locals 1

    .line 2802
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$44;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$44;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setCustomDimension02(Ljava/lang/String;)V
    .locals 1

    .line 2825
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$45;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$45;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setCustomDimension03(Ljava/lang/String;)V
    .locals 1

    .line 2848
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$46;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$46;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setCustomFPSTracker(Lcom/gameanalytics/sdk/health/IFpsTracker;)V
    .locals 1

    .line 3222
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-virtual {v0, p0}, Lcom/gameanalytics/sdk/health/GAHealth;->SetCustomFPSTracker(Lcom/gameanalytics/sdk/health/IFpsTracker;)V

    return-void
.end method

.method public static setEnabledErrorReporting(Z)V
    .locals 0

    .line 2764
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->setEnableErrorReporting(Z)V

    return-void
.end method

.method public static setEnabledEventSubmission(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 2769
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/GameAnalytics;->setEnabledEventSubmission(ZZ)V

    return-void
.end method

.method public static setEnabledEventSubmission(ZZ)V
    .locals 1

    .line 2774
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$43;

    invoke-direct {v0, p0, p1}, Lcom/gameanalytics/sdk/GameAnalytics$43;-><init>(ZZ)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setEnabledInfoLog(Z)V
    .locals 1

    .line 2685
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$40;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$40;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setEnabledManualSessionHandling(Z)V
    .locals 1

    .line 2739
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$42;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$42;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setEnabledVerboseLog(Z)V
    .locals 1

    .line 2712
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$41;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$41;-><init>(Z)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static setGAIDTracking(Z)V
    .locals 0

    .line 2758
    sput-boolean p0, Lcom/gameanalytics/sdk/device/GADevice;->doTrackGAID:Z

    return-void
.end method

.method public static setGlobalCustomEventFields(Ljava/lang/String;)V
    .locals 0

    .line 2871
    invoke-static {p0}, Lcom/gameanalytics/sdk/GameAnalytics;->jsonStringToMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/GameAnalytics;->setGlobalCustomEventFields(Ljava/util/Map;)V

    return-void
.end method

.method public static setGlobalCustomEventFields(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 2876
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$47;

    invoke-direct {v0, p0}, Lcom/gameanalytics/sdk/GameAnalytics$47;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static startSession()V
    .locals 1

    .line 3036
    new-instance v0, Lcom/gameanalytics/sdk/GameAnalytics$52;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/GameAnalytics$52;-><init>()V

    invoke-static {v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public static startTimer(Ljava/lang/String;)V
    .locals 0

    .line 2895
    invoke-static {p0}, Lcom/gameanalytics/sdk/utilities/Stopwatch;->startTimer(Ljava/lang/String;)V

    return-void
.end method

.method public static stopTimer(Ljava/lang/String;)J
    .locals 2

    .line 2910
    invoke-static {p0}, Lcom/gameanalytics/sdk/utilities/Stopwatch;->stopTimer(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
