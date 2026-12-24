.class Lcom/gameanalytics/sdk/GameAnalytics$8;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->configureGameEngineVersion(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gameEngineVersion:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$8;->val$gameEngineVersion:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 257
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$8;->val$gameEngineVersion:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEngineVersion(Ljava/lang/String;)Z

    move-result v0

    .line 266
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$8;->val$gameEngineVersion:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Validation fail - configure sdk version: Sdk version not supported. String: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 266
    :cond_1
    invoke-static {v1}, Lcom/gameanalytics/sdk/device/GADevice;->setGameEngineVersion(Ljava/lang/String;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 272
    const-string v0, "configureGameEngineVersion"

    return-object v0
.end method
