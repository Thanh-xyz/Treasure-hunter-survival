.class Lcom/gameanalytics/sdk/GameAnalytics$44;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->setCustomDimension01(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dimension:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2803
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$44;->val$dimension:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 3

    .line 2807
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$44;->val$dimension:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateDimension01(Ljava/lang/String;)Z

    move-result v0

    .line 2812
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$44;->val$dimension:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2809
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Could not set custom01 dimension value to \'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'. Value not found in available custom01 dimension values"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return-void

    .line 2812
    :cond_0
    invoke-static {v1}, Lcom/gameanalytics/sdk/state/GAState;->setCustomDimension01(Ljava/lang/String;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 2818
    const-string v0, "setCustomDimension01"

    return-object v0
.end method
