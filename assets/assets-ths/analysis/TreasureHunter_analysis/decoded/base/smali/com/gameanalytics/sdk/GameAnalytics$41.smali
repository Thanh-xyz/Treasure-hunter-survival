.class Lcom/gameanalytics/sdk/GameAnalytics$41;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->setEnabledVerboseLog(Z)V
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

    .line 2713
    iput-boolean p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$41;->val$flag:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 1

    .line 2717
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$41;->val$flag:Z

    if-eqz v0, :cond_0

    .line 2719
    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->setAdvancedInfoLog(Z)V

    .line 2720
    const-string v0, "Verbose logging enabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 2724
    :cond_0
    const-string v0, "Verbose logging disabled"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 2725
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$41;->val$flag:Z

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->setAdvancedInfoLog(Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 2732
    const/4 v0, 0x0

    sget-object v0, Lcom/google/android/gms/signin/internal/UMKL/cKkZbsMsjvV;->MawjcZCSlp:Ljava/lang/String;

    return-object v0
.end method
