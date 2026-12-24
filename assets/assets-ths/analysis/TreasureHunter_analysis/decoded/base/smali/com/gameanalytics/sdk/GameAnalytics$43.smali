.class Lcom/gameanalytics/sdk/GameAnalytics$43;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->setEnabledEventSubmission(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$doSubmitEventsLocally:Z

.field final synthetic val$flag:Z


# direct methods
.method constructor <init>(ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2775
    iput-boolean p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$flag:Z

    iput-boolean p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$doSubmitEventsLocally:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 2

    .line 2779
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$flag:Z

    if-eqz v0, :cond_0

    .line 2781
    iget-boolean v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$doSubmitEventsLocally:Z

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->setEnableEventSubmission(ZZ)V

    .line 2782
    const-string v0, "Event submission enabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 2786
    :cond_0
    const-string v0, "Event submission disabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 2787
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$flag:Z

    iget-boolean v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$43;->val$doSubmitEventsLocally:Z

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->setEnableEventSubmission(ZZ)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 2795
    const-string v0, "setEnabledEventSubmission"

    return-object v0
.end method
