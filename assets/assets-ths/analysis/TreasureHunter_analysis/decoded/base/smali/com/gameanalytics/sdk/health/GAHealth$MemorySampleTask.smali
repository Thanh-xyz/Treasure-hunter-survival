.class Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;
.super Ljava/lang/Object;
.source "GAHealth.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gameanalytics/sdk/health/GAHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MemorySampleTask"
.end annotation


# instance fields
.field private _parent:Lcom/gameanalytics/sdk/health/GAHealth;

.field final synthetic this$0:Lcom/gameanalytics/sdk/health/GAHealth;


# direct methods
.method public constructor <init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;->this$0:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p2, p0, Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 2

    .line 130
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInForeground()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;->_parent:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-virtual {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->SampleMemoryUsage()Z

    :cond_0
    const-wide/16 v0, 0x1388

    .line 135
    invoke-static {v0, v1, p0}, Lcom/gameanalytics/sdk/threading/GAThreading;->queueTimedTask(JLcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 140
    const-string v0, "GAHealthMemorySample"

    return-object v0
.end method
