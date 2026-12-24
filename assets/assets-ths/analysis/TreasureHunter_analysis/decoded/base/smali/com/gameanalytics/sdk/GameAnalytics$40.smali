.class Lcom/gameanalytics/sdk/GameAnalytics$40;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->setEnabledInfoLog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$flag:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2686
    iput-boolean p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$40;->val$flag:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 1

    .line 2690
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$40;->val$flag:Z

    if-eqz v0, :cond_0

    .line 2692
    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->setInfoLog(Z)V

    .line 2693
    const-string v0, "Info logging enabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 2697
    :cond_0
    const-string v0, "Info logging disabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 2698
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$40;->val$flag:Z

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->setInfoLog(Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 2705
    const-string v0, "setEnabledInfoLog"

    return-object v0
.end method
