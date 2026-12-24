.class Lcom/gameanalytics/sdk/GameAnalytics$15;
.super Ljava/lang/Object;
.source "GameAnalytics.java"

# interfaces
.implements Lcom/gameanalytics/sdk/threading/IBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gameanalytics/sdk/GameAnalytics;->initialize(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gameKey:Ljava/lang/String;

.field final synthetic val$gameSecret:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 456
    iput-object p1, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameSecret:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 460
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/GameAnalytics;->-$$Nest$smisSdkReady(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 462
    const-string v0, "SDK already initialized. Can only be called once."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return-void

    .line 465
    :cond_0
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameSecret:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateKeys(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 471
    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameKey:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SDK failed initialize. Game key or secret key is invalid. Can only contain characters A-z 0-9, gameKey is 32 length, gameSecret is 40 length. Failed keys - gameKey: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secretKey: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameSecret:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return-void

    .line 471
    :cond_1
    iget-object v0, p0, Lcom/gameanalytics/sdk/GameAnalytics$15;->val$gameSecret:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->setKeys(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->internalInitialize()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 479
    const-string v0, "initialize"

    return-object v0
.end method
