.class public Lcom/gameanalytics/sdk/state/GAState;
.super Ljava/lang/Object;
.source "GAState.java"


# static fields
.field private static final CATEGORY_SDK_ERROR:Ljava/lang/String; = "sdk_error"

.field private static final INSTANCE:Lcom/gameanalytics/sdk/state/GAState;

.field private static final INVALID_SESSION_LENGTH:J = 0x0L

.field private static final MAX_CUSTOM_FIELDS_COUNT:I = 0x32

.field private static final MAX_CUSTOM_FIELDS_KEY_LENGTH:I = 0x40

.field private static final MAX_CUSTOM_FIELDS_VALUE_STRING_LENGTH:I = 0x100

.field private static final MAX_ERROR_COUNT:I = 0xa

.field private static final REMOTE_CONFIG_VALUE:Ljava/lang/String; = "value"

.field private static final countMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final timestampMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Date;",
            ">;"
        }
    .end annotation
.end field

.field private static useManualSessionHandling:Z


# instance fields
.field private abId:Ljava/lang/String;

.field private abVariantId:Ljava/lang/String;

.field private autoDetectAppVersion:Z

.field private availableCustomDimensions01:[Ljava/lang/String;

.field private availableCustomDimensions02:[Ljava/lang/String;

.field private availableCustomDimensions03:[Ljava/lang/String;

.field private availableResourceCurrencies:[Ljava/lang/String;

.field private availableResourceItemTypes:[Ljava/lang/String;

.field private build:Ljava/lang/String;

.field private clientServerTimeOffset:J

.field private configAnnotationsV3:Lorg/json/JSONArray;

.field private configsHash:Ljava/lang/String;

.field private configurations:Lorg/json/JSONObject;

.field private currentCustomDimension01:Ljava/lang/String;

.field private currentCustomDimension02:Ljava/lang/String;

.field private currentCustomDimension03:Ljava/lang/String;

.field private final currentGlobalCustomEventFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private customUserId:Ljava/lang/String;

.field private doSendEvents:Z

.field private enableErrorReporting:Z

.field private enableEventSubmission:Z

.field private externalUserId:Ljava/lang/String;

.field private gameKey:Ljava/lang/String;

.field private idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

.field private identifier:Ljava/lang/String;

.field private inForeground:Z

.field private initAuthorized:Z

.field private isInitialized:Z

.field private newInstall:Z

.field private final progressionTries:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private remoteConfigsIsReady:Z

.field private final remoteConfigsListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/gameanalytics/sdk/IRemoteConfigsListener;",
            ">;"
        }
    .end annotation
.end field

.field private sdkConfig:Lorg/json/JSONObject;

.field private sdkConfigCached:Lorg/json/JSONObject;

.field private final sdkConfigDefault:Lorg/json/JSONObject;

.field private secretKey:Ljava/lang/String;

.field private sessionId:Ljava/lang/String;

.field private sessionNum:I

.field private sessionStart:J

.field private sessionStartTimestamp:J

.field totalSessionTime:J

.field private transactionNum:I

.field private useRandomId:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetcountMap()Ljava/util/HashMap;
    .locals 1

    sget-object v0, Lcom/gameanalytics/sdk/state/GAState;->countMap:Ljava/util/HashMap;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lcom/gameanalytics/sdk/state/GAState;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/state/GAState;-><init>()V

    sput-object v0, Lcom/gameanalytics/sdk/state/GAState;->INSTANCE:Lcom/gameanalytics/sdk/state/GAState;

    .line 126
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gameanalytics/sdk/state/GAState;->countMap:Ljava/util/HashMap;

    .line 127
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gameanalytics/sdk/state/GAState;->timestampMap:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    .line 62
    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    .line 63
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigDefault:Lorg/json/JSONObject;

    .line 64
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    .line 65
    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->configAnnotationsV3:Lorg/json/JSONArray;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 71
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions01:[Ljava/lang/String;

    .line 72
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions02:[Ljava/lang/String;

    .line 73
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions03:[Ljava/lang/String;

    .line 75
    const-string v1, ""

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    .line 76
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    .line 77
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    .line 79
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/gameanalytics/sdk/state/GAState;->currentGlobalCustomEventFields:Ljava/util/Map;

    const/4 v2, 0x1

    .line 81
    iput-boolean v2, p0, Lcom/gameanalytics/sdk/state/GAState;->doSendEvents:Z

    .line 84
    new-array v3, v0, [Ljava/lang/String;

    iput-object v3, p0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceCurrencies:[Ljava/lang/String;

    .line 85
    new-array v3, v0, [Ljava/lang/String;

    iput-object v3, p0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceItemTypes:[Ljava/lang/String;

    .line 88
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->build:Ljava/lang/String;

    .line 91
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->sessionId:Ljava/lang/String;

    const-wide/16 v3, 0x0

    .line 92
    iput-wide v3, p0, Lcom/gameanalytics/sdk/state/GAState;->sessionStartTimestamp:J

    .line 93
    iput-wide v3, p0, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    .line 98
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, p0, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    .line 103
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    .line 104
    sget-object v5, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    iput-object v5, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 105
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->customUserId:Ljava/lang/String;

    .line 106
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->externalUserId:Ljava/lang/String;

    .line 109
    iput-boolean v2, p0, Lcom/gameanalytics/sdk/state/GAState;->enableErrorReporting:Z

    .line 110
    iput-boolean v2, p0, Lcom/gameanalytics/sdk/state/GAState;->enableEventSubmission:Z

    .line 111
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->configsHash:Ljava/lang/String;

    .line 112
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    .line 113
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    .line 114
    iput-boolean v0, p0, Lcom/gameanalytics/sdk/state/GAState;->autoDetectAppVersion:Z

    .line 115
    iput-boolean v2, p0, Lcom/gameanalytics/sdk/state/GAState;->inForeground:Z

    .line 118
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->gameKey:Ljava/lang/String;

    .line 119
    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->secretKey:Ljava/lang/String;

    .line 129
    iput-wide v3, p0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    return-void
.end method

.method private static addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V
    .locals 9

    .line 1697
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEventSubmissionEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1702
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 1703
    sget-object v1, Lcom/gameanalytics/sdk/state/GAState;->timestampMap:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1705
    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1707
    :cond_1
    sget-object v2, Lcom/gameanalytics/sdk/state/GAState;->countMap:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    .line 1709
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1711
    :cond_2
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Date;

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    .line 1712
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide v5

    const-wide/16 v7, 0x3c

    cmp-long v3, v5, v7

    if-ltz v3, :cond_3

    .line 1715
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1716
    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1719
    :cond_3
    invoke-virtual {v2, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_4

    :goto_0
    return-void

    .line 1724
    :cond_4
    new-instance v0, Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;-><init>()V

    .line 1726
    new-instance v1, Lcom/gameanalytics/sdk/state/GAState$1;

    invoke-direct {v1, p1, p2, v0, p0}, Lcom/gameanalytics/sdk/state/GAState$1;-><init>(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/gameanalytics/sdk/threading/GAThreading;->performTaskOnGAThread(Lcom/gameanalytics/sdk/threading/IBlock;)V

    return-void
.end method

.method private addRemoteConfigsAnnotations(Lorg/json/JSONObject;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1228
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->configAnnotationsV3:Lorg/json/JSONArray;

    invoke-static {v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->IsEmptyJson(Lorg/json/JSONArray;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1230
    const-string v1, "configurations_v3"

    iget-object v2, p0, Lcom/gameanalytics/sdk/state/GAState;->configAnnotationsV3:Lorg/json/JSONArray;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :catch_0
    return v0
.end method

.method public static addRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V
    .locals 1

    .line 1001
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1003
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static calculateServerTimeOffset(J)J
    .locals 2

    .line 914
    invoke-static {}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->timeIntervalSince1970()J

    move-result-wide v0

    sub-long/2addr p0, v0

    return-wide p0
.end method

.method private checkLegacyUserId()V
    .locals 2

    .line 1487
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    sget-object v1, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    invoke-virtual {v0, v1}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getIsLimitedAdTracking()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1489
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGAID()Ljava/lang/String;

    move-result-object v0

    .line 1490
    iget-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1492
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->LegacyGaid:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 1493
    const-string v0, "Using legacy user id"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static clearProgressionTries(Ljava/lang/String;)V
    .locals 2

    .line 427
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    .line 428
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 430
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 435
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    const-string p0, "DELETE FROM ga_progression WHERE progression = ?;"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/store/GAStore;->executeQuerySync(Ljava/lang/String;Ljava/util/ArrayList;)Lorg/json/JSONArray;

    return-void
.end method

.method public static doSendEvents()Z
    .locals 1

    .line 352
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->doSendEvents:Z

    return v0
.end method

.method public static endSessionAndStopQueue()V
    .locals 3

    .line 939
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 941
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->sessionIsStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 943
    const-string v0, "Ending session."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 944
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->stopEventQueue()V

    .line 946
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->addHealthEvent()V

    .line 947
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->addSessionEndEvent()V

    .line 949
    invoke-static {}, Lcom/gameanalytics/sdk/threading/GAThreading;->stop()V

    .line 951
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedTotalSessionTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->setLastTotalSessionTime(J)V

    .line 953
    sget-object v0, Lcom/gameanalytics/sdk/state/GAState;->INSTANCE:Lcom/gameanalytics/sdk/state/GAState;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    .line 954
    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    :cond_0
    return-void
.end method

.method private static ensurePersistedStates()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 143
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 144
    const-string v1, "SELECT * FROM ga_state;"

    invoke-static {v1}, Lcom/gameanalytics/sdk/store/GAStore;->executeQuerySync(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 146
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    .line 148
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 150
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 151
    const-string v5, "key"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "value"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 156
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    .line 158
    const-string v3, "session_num"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v1, Lcom/gameanalytics/sdk/state/GAState;->sessionNum:I

    if-nez v3, :cond_1

    .line 164
    const-string v3, "ga_session_num"

    const-wide/16 v4, 0x0

    invoke-static {v3, v4, v5}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentValue(Ljava/lang/String;J)J

    move-result-wide v3

    long-to-int v3, v3

    iput v3, v1, Lcom/gameanalytics/sdk/state/GAState;->sessionNum:I

    .line 167
    :cond_1
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    const-string v4, "ga_ab_id"

    invoke-static {v4, v3}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    .line 168
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    const-string v5, "ga_ab_variant_id"

    invoke-static {v5, v3}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    .line 170
    const-string v3, "transaction_num"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v1, Lcom/gameanalytics/sdk/state/GAState;->transactionNum:I

    .line 172
    const-string v3, "new_install"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    .line 174
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v1, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    .line 175
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 177
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "new_install found in DB: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v6, v1, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 182
    :cond_2
    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 184
    iput-boolean v7, v1, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    .line 185
    const-string v3, "new_install not found in DB initializing value to \'true\'"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 189
    :cond_3
    const-string v3, "Failed to set value for key=\'new_install\' in DB"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 193
    :cond_4
    :goto_1
    const-string v3, "use_random_id"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 195
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v1, Lcom/gameanalytics/sdk/state/GAState;->useRandomId:Z

    .line 198
    :cond_5
    iget-boolean v6, v1, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    if-eqz v6, :cond_7

    .line 200
    invoke-static {v7}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 202
    iput-boolean v7, v1, Lcom/gameanalytics/sdk/state/GAState;->useRandomId:Z

    .line 203
    const-string v3, "use_random_id not found in DB initializing value to \'true\'"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    goto :goto_2

    .line 207
    :cond_6
    const-string v3, "Failed to set value for key=\'use_random_id\' in DB"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 211
    :cond_7
    :goto_2
    iget-boolean v3, v1, Lcom/gameanalytics/sdk/state/GAState;->useRandomId:Z

    if-eqz v3, :cond_8

    .line 213
    const-string v3, "Using random generated id as user_id"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 217
    :cond_8
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v6, "dimension01"

    const-string v7, ""

    if-nez v3, :cond_9

    .line 219
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    invoke-static {v6, v3}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_3

    .line 223
    :cond_9
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    .line 224
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_a

    .line 226
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Dimension01 found in cache: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 230
    :cond_a
    :goto_3
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v6, "dimension02"

    if-nez v3, :cond_b

    .line 232
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    invoke-static {v6, v3}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_4

    .line 236
    :cond_b
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    .line 237
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_c

    .line 239
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Dimension02 found cache: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 243
    :cond_c
    :goto_4
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v6, "dimension03"

    if-nez v3, :cond_d

    .line 245
    iget-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    invoke-static {v6, v3}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_5

    .line 249
    :cond_d
    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    .line 250
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_e

    .line 252
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Dimension03 found in cache: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 257
    :cond_e
    :goto_5
    const-string v3, "sdk_config_cached"

    invoke-virtual {v0, v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 258
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const-string v6, "configs_hash"

    if-eqz v3, :cond_10

    .line 261
    invoke-static {v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->dictionary(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 262
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-eqz v3, :cond_10

    .line 264
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getLastUsedIdentifier()Ljava/lang/String;

    move-result-object v3

    .line 265
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getIdentifier()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 267
    const-string v3, "New identifier spotted compared to last one used, clearing cached configs hash!!"

    invoke-static {v3}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 268
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 270
    :cond_f
    iput-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    .line 274
    :cond_10
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/gameanalytics/sdk/state/GAState;->configsHash:Ljava/lang/String;

    .line 275
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v3

    const-string v6, "ab_id"

    iget-object v7, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    .line 276
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v3

    const-string v6, "ab_variant_id"

    iget-object v7, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    .line 278
    iget-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 279
    iget-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-static {v4, v0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    .line 281
    :cond_11
    iget-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 282
    iget-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-static {v5, v0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    .line 284
    :cond_12
    const-string v0, "SELECT * FROM ga_progression;"

    invoke-static {v0}, Lcom/gameanalytics/sdk/store/GAStore;->executeQuerySync(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 286
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_13

    .line 288
    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_13

    .line 290
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 291
    iget-object v4, v1, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    const-string v5, "progression"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "tries"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_13
    return-void
.end method

.method private generateRandomId()Ljava/lang/String;
    .locals 3

    .line 1475
    const-string v0, "ga_random_user_id"

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1476
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1478
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1479
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-object v1
.end method

.method public static getABTestingId()Ljava/lang/String;
    .locals 1

    .line 1129
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    return-object v0
.end method

.method public static getABTestingVariantId()Ljava/lang/String;
    .locals 1

    .line 1134
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    return-object v0
.end method

.method private static getBuild()Ljava/lang/String;
    .locals 1

    .line 1153
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->build:Ljava/lang/String;

    return-object v0
.end method

.method public static getClientTsAdjusted()J
    .locals 5

    .line 1168
    invoke-static {}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->timeIntervalSince1970()J

    move-result-wide v0

    .line 1169
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-wide v2, v2, Lcom/gameanalytics/sdk/state/GAState;->clientServerTimeOffset:J

    add-long/2addr v2, v0

    .line 1171
    invoke-static {v2, v3}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateClientTs(J)Z

    move-result v4

    if-eqz v4, :cond_0

    return-wide v2

    :cond_0
    return-wide v0
.end method

.method private static getConfigsHash()Ljava/lang/String;
    .locals 1

    .line 1022
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->configsHash:Ljava/lang/String;

    return-object v0
.end method

.method public static getCustomUserId()Ljava/lang/String;
    .locals 1

    .line 1027
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->customUserId:Ljava/lang/String;

    return-object v0
.end method

.method public static getDimension01()Ljava/lang/String;
    .locals 1

    .line 1792
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    return-object v0
.end method

.method public static getDimension02()Ljava/lang/String;
    .locals 1

    .line 1797
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    return-object v0
.end method

.method public static getDimension03()Ljava/lang/String;
    .locals 1

    .line 1802
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    return-object v0
.end method

.method public static getElapsedSessionTime(Ljava/util/concurrent/TimeUnit;)J
    .locals 4

    .line 384
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-wide v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-wide v2

    .line 389
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-wide v2, v2, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    sub-long/2addr v0, v2

    .line 390
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getElapsedTotalSessionTime()J
    .locals 4

    .line 395
    sget-object v0, Lcom/gameanalytics/sdk/state/GAState;->INSTANCE:Lcom/gameanalytics/sdk/state/GAState;

    iget-wide v0, v0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v2}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedSessionTime(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public static getEventAnnotations()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1243
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1248
    const-string/jumbo v1, "v"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1250
    const-string/jumbo v1, "user_id"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1253
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "event_uuid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1255
    sget-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->doTrackGAID:Z

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getIsLimitedAdTracking()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1257
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGAID()Ljava/lang/String;

    move-result-object v1

    .line 1258
    invoke-static {v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->isZeroId(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1260
    const-string v2, "google_aid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1263
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAdIdSource()Ljava/lang/String;

    move-result-object v1

    .line 1264
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1266
    const-string v2, "google_aid_src"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1269
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getOAID()Ljava/lang/String;

    move-result-object v1

    .line 1270
    invoke-static {v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->isZeroId(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1272
    const-string v2, "oaid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1276
    :cond_2
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppSetId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1278
    const-string v1, "android_app_set_id"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppSetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1282
    :cond_3
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    invoke-direct {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->addRemoteConfigsAnnotations(Lorg/json/JSONObject;)Z

    .line 1285
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1287
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    const-string v2, "ab_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1289
    :cond_4
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1291
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    const-string v2, "ab_variant_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1295
    :cond_5
    const-string v1, "client_ts"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getClientTsAdjusted()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1297
    const-string v1, "sdk_version"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getRelevantSdkVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1299
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getOSVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "os_version"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1301
    const-string v1, "manufacturer"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getDeviceManufacturer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1303
    const-string v1, "device"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getDeviceModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1305
    const-string v1, "platform"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1307
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->sessionId:Ljava/lang/String;

    const-string v2, "session_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1309
    const-string v1, "session_num"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSessionNum()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1311
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedSessionTime(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    const-string v3, "current_session_length"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1313
    const-string v1, "lifetime_session_length"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getElapsedTotalSessionTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1316
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getConnectionType()Ljava/lang/String;

    move-result-object v1

    .line 1317
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateConnectionType(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1319
    const-string v2, "connection_type"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1324
    :cond_6
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBundleIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 1325
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateBundleID(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1327
    const-string v2, "android_bundle_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1330
    :cond_7
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppVersion()Ljava/lang/String;

    move-result-object v1

    .line 1331
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAppVersion(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1333
    const-string v2, "android_app_version"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1336
    :cond_8
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppBuild()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1337
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAppBuild(Ljava/lang/Integer;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1339
    const-string v2, "android_app_build"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1342
    :cond_9
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppSignature()Ljava/lang/String;

    move-result-object v1

    .line 1343
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAppSignature(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1345
    const-string v2, "android_app_signature"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1348
    :cond_a
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getChannelId()Ljava/lang/String;

    move-result-object v1

    .line 1349
    invoke-static {v1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateChannelId(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1351
    const-string v2, "android_channel_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1354
    :cond_b
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGameEngineVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 1356
    const-string v1, "engine_version"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGameEngineVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1359
    :cond_c
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getExternalUserId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 1361
    const-string/jumbo v1, "user_id_ext"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getExternalUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1367
    :cond_d
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getIsHacked()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    .line 1369
    const-string v1, "jailbroken"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1372
    :cond_e
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getIsLimitedAdTracking()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1374
    const-string v1, "limited_ad_tracking"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1378
    :cond_f
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getBuild()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_10

    .line 1380
    const/4 v1, 0x0

    sget-object v1, Lcom/google/errorprone/annotations/YwHS/OINeyCiQxi;->KfvZOJiQBdnTu:Ljava/lang/String;

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getBuild()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_10
    return-object v0
.end method

.method public static getExternalUserId()Ljava/lang/String;
    .locals 1

    .line 400
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->externalUserId:Ljava/lang/String;

    return-object v0
.end method

.method public static getGameKey()Ljava/lang/String;
    .locals 1

    .line 1163
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->gameKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getGlobalCustomEventFields()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1807
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentGlobalCustomEventFields:Ljava/util/Map;

    return-object v0
.end method

.method public static getIdentifier()Ljava/lang/String;
    .locals 1

    .line 1538
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1540
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-direct {v0}, Lcom/gameanalytics/sdk/state/GAState;->initIdentifier()V

    .line 1543
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    return-object v0
.end method

.method public static getInitAnnotations()Lorg/json/JSONObject;
    .locals 9

    .line 1429
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1433
    :try_start_0
    const-string/jumbo v0, "user_id"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEventSubmissionEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1436
    const-string v0, "sdk_version"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getRelevantSdkVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1438
    const-string v0, "os_version"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getOSVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1441
    const-string v0, "platform"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1443
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getBuild()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "build"

    if-nez v0, :cond_1

    .line 1445
    :try_start_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getBuild()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 1449
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1452
    :goto_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1454
    const/4 v0, 0x0

    sget-object v0, Lcom/google/common/reflect/WE/zvHoaiKpeXUf;->tuYB:Ljava/lang/String;

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1457
    :cond_2
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1459
    const-string v0, "ab_variant_id"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1461
    :cond_3
    const-string v0, "session_num"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSessionNum()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1462
    const-string v0, "random_salt"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSessionNum()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 1466
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1467
    invoke-static {}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->getInstance()Lcom/gameanalytics/sdk/http/GAHTTPApi;

    move-result-object v2

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->Json:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->InitRequest:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonDecode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getGameKey()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSecretKey()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {v2 .. v8}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->sendSdkErrorEvent(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static getInstance()Lcom/gameanalytics/sdk/state/GAState;
    .locals 1

    .line 137
    sget-object v0, Lcom/gameanalytics/sdk/state/GAState;->INSTANCE:Lcom/gameanalytics/sdk/state/GAState;

    return-object v0
.end method

.method private static getLastIdentifierType()Lcom/gameanalytics/sdk/state/EGAIdentifierType;
    .locals 2

    .line 1670
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->Unknown:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    invoke-virtual {v0}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ga_user_id_type"

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1671
    invoke-static {v0}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->fromString(Ljava/lang/String;)Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    return-object v0
.end method

.method private static getLastTotalSessionTime()J
    .locals 2

    .line 1692
    const-string v0, "ga_total_session_time"

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentValue(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static getLastUsedIdentifier()Ljava/lang/String;
    .locals 1

    .line 1676
    const-string v0, "ga_last_used_identifier"

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPersistentString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1548
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1558
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1562
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v1, Landroidx/datastore/datastore/itUG/QiAuUPxlfBeefy;->kmREI:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1565
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 1570
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    :cond_0
    return-object p1
.end method

.method public static getPersistentValue(Ljava/lang/String;)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 1553
    invoke-static {p0, v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentValue(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getPersistentValue(Ljava/lang/String;J)J
    .locals 4

    .line 1579
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 1584
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "GameAnalytics"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1587
    invoke-interface {v0, p0, p1, p2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    move-exception p0

    .line 1599
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    if-eqz v0, :cond_0

    long-to-int p1, p1

    .line 1594
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    :cond_0
    :goto_0
    return-wide p1
.end method

.method public static getProgressionTries(Ljava/lang/String;)I
    .locals 1

    .line 1780
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1782
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private getRemoteConfigAnnotation(Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;)Lorg/json/JSONArray;
    .locals 8

    .line 1183
    const-string v0, "id"

    const-string/jumbo v1, "vsn"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 1187
    :try_start_0
    iget-object v3, p0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->IsEmptyJson(Lorg/json/JSONObject;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 1190
    :cond_0
    iget-object v3, p0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1192
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1194
    iget-object v5, p0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 1195
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1197
    sget-object v7, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V3:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    invoke-virtual {p1, v7}, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->Equals(Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1199
    const-string v7, "key"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v4, 0x1

    .line 1200
    invoke-virtual {v5, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v6, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1201
    const-string v4, ""

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1205
    :cond_2
    const-string/jumbo v7, "value"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1208
    :goto_1
    invoke-static {v6}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->IsEmptyJson(Lorg/json/JSONObject;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1209
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_3
    :goto_2
    return-object v2

    :catch_0
    move-exception p1

    .line 1214
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to add remote configs annotation to event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    return-object v2
.end method

.method public static getRemoteConfigsContentAsJson()Lorg/json/JSONObject;
    .locals 6

    .line 1107
    const-string/jumbo v0, "value"

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1108
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1110
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1111
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v4

    iget-object v4, v4, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 1112
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1114
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-object v1

    :catch_0
    move-exception v0

    .line 1122
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse remote configs: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getRemoteConfigsContentAsString()Ljava/lang/String;
    .locals 3

    .line 1093
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsContentAsJson()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x4

    .line 1094
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1098
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse remote configs: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 1099
    const-string v0, ""

    return-object v0
.end method

.method public static getRemoteConfigsJsonValue(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 977
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigsStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 978
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 982
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 987
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to parse remote config as json: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getRemoteConfigsStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 966
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 969
    const-string/jumbo v0, "value"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method private static getSdkConfig()Lorg/json/JSONObject;
    .locals 1

    .line 1139
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 1141
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    return-object v0

    .line 1143
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    .line 1145
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    return-object v0

    .line 1148
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigDefault:Lorg/json/JSONObject;

    return-object v0
.end method

.method public static getSdkErrorEventAnnotations()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1388
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1393
    const-string/jumbo v1, "v"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1396
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "event_uuid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1399
    const-string v1, "category"

    const-string v2, "sdk_error"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1401
    const-string v1, "sdk_version"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getRelevantSdkVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1403
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getOSVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "os_version"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1405
    const-string v1, "manufacturer"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getDeviceManufacturer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1407
    const-string v1, "device"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getDeviceModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1409
    const-string v1, "platform"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getBuildPlatform()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1411
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGameEngineVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 1413
    const-string v1, "engine_version"

    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getGameEngineVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1419
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getIsHacked()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1421
    const-string v1, "jailbroken"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_1
    return-object v0
.end method

.method public static getSecretKey()Ljava/lang/String;
    .locals 1

    .line 1158
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->secretKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getSessionId()Ljava/lang/String;
    .locals 1

    .line 1017
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionId:Ljava/lang/String;

    return-object v0
.end method

.method public static getSessionNum()I
    .locals 1

    .line 1770
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionNum:I

    return v0
.end method

.method public static getSessionStartTimestamp()J
    .locals 2

    .line 961
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-wide v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStartTimestamp:J

    return-wide v0
.end method

.method public static getTransactionNum()I
    .locals 1

    .line 1775
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget v0, v0, Lcom/gameanalytics/sdk/state/GAState;->transactionNum:I

    return v0
.end method

.method public static getUserId()Ljava/lang/String;
    .locals 1

    .line 1533
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    return-object v0
.end method

.method public static hasAvailableCustomDimensions01(Ljava/lang/String;)Z
    .locals 1

    .line 1745
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions01:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringArrayContainsString([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasAvailableCustomDimensions02(Ljava/lang/String;)Z
    .locals 1

    .line 1750
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions02:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringArrayContainsString([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasAvailableCustomDimensions03(Ljava/lang/String;)Z
    .locals 1

    .line 1755
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions03:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringArrayContainsString([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasAvailableResourceCurrency(Ljava/lang/String;)Z
    .locals 1

    .line 1760
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceCurrencies:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringArrayContainsString([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasAvailableResourceItemType(Ljava/lang/String;)Z
    .locals 1

    .line 1765
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceItemTypes:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringArrayContainsString([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static incrementProgressionTries(Ljava/lang/String;)V
    .locals 3

    .line 415
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->getProgressionTries(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 416
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->progressionTries:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 420
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 421
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    const-string p0, "INSERT OR REPLACE INTO ga_progression (progression, tries) VALUES(?, ?);"

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/store/GAStore;->executeQuerySync(Ljava/lang/String;Ljava/util/ArrayList;)Lorg/json/JSONArray;

    return-void
.end method

.method public static incrementSessionNum()V
    .locals 2

    .line 405
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSessionNum()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionNum:I

    return-void
.end method

.method public static incrementTransactionNum()V
    .locals 2

    .line 410
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getTransactionNum()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/gameanalytics/sdk/state/GAState;->transactionNum:I

    return-void
.end method

.method private initIdentifier()V
    .locals 1

    .line 1503
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getCustomUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    .line 1504
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1506
    const-string v0, "getIdentifier: Using custom user id"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 1507
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->CustomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    goto :goto_0

    .line 1512
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getLastUsedIdentifier()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    .line 1513
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getLastIdentifierType()Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    move-result-object v0

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 1515
    invoke-direct {p0}, Lcom/gameanalytics/sdk/state/GAState;->checkLegacyUserId()V

    .line 1517
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1520
    invoke-direct {p0}, Lcom/gameanalytics/sdk/state/GAState;->generateRandomId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    .line 1521
    sget-object v0, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->RandomId:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    iput-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    .line 1523
    const-string v0, "getIdentifier: Using a random user id"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 1527
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->identifier:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->updateLastUsedIdentifier(Ljava/lang/String;)V

    .line 1528
    iget-object v0, p0, Lcom/gameanalytics/sdk/state/GAState;->idType:Lcom/gameanalytics/sdk/state/EGAIdentifierType;

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->updateLastUsedIdentifierType(Lcom/gameanalytics/sdk/state/EGAIdentifierType;)V

    return-void
.end method

.method public static internalInitialize()V
    .locals 9

    .line 1813
    invoke-static {}, Lcom/gameanalytics/sdk/store/GAStore;->getTableReady()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1821
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->ensurePersistedStates()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1825
    const-string v1, "internalInitialize: error creating json in ensurePersistedStates()"

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 1826
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1827
    invoke-static {}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->getInstance()Lcom/gameanalytics/sdk/http/GAHTTPApi;

    move-result-object v2

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->Json:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->InitialInit:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->FailHttpJsonDecode:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getGameKey()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSecretKey()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {v2 .. v8}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->sendSdkErrorEvent(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x1

    .line 1830
    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->setInitialized(Z)V

    .line 1831
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->startNewSession()V

    .line 1833
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1835
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->addSdkInitEvent()V

    .line 1836
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->ensureEventQueueIsRunning()V

    :cond_1
    :goto_1
    return-void
.end method

.method public static isAutoDetectAppVersionEnabled()Z
    .locals 1

    .line 357
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->autoDetectAppVersion:Z

    return v0
.end method

.method public static isEnabled()Z
    .locals 1

    .line 714
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->initAuthorized:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isEventSubmissionEnabled()Z
    .locals 1

    .line 347
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->enableEventSubmission:Z

    return v0
.end method

.method public static isInForeground()Z
    .locals 1

    .line 303
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->inForeground:Z

    return v0
.end method

.method public static isInitialized()Z
    .locals 1

    .line 1037
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->isInitialized:Z

    return v0
.end method

.method public static isNewInstall()Z
    .locals 1

    .line 1032
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    return v0
.end method

.method public static isRemoteConfigsReady()Z
    .locals 1

    .line 996
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsIsReady:Z

    return v0
.end method

.method private static populateConfigurations(Lorg/json/JSONObject;)V
    .locals 11

    .line 1042
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    monitor-enter v0

    .line 1044
    :try_start_0
    const-string v1, "configs"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1048
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, v1, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 1050
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1052
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1056
    const-string v3, "key"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1057
    const-string/jumbo v4, "value"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 1058
    const-string v5, "start_ts"

    const-wide/32 v6, -0x80000000

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 1059
    const-string v7, "end_ts"

    const-wide/32 v8, 0x7fffffff

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 1061
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getClientTsAdjusted()J

    move-result-wide v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    cmp-long v4, v9, v5

    if-lez v4, :cond_0

    cmp-long v4, v9, v7

    if-gez v4, :cond_0

    .line 1067
    :try_start_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v4

    iget-object v4, v4, Lcom/gameanalytics/sdk/state/GAState;->configurations:Lorg/json/JSONObject;

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1068
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "configuration added: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 1072
    :catch_0
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "populateConfigurations failed - unable to add configuration \'"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1079
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    sget-object v2, Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;->V3:Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;

    invoke-direct {v1, v2}, Lcom/gameanalytics/sdk/state/GAState;->getRemoteConfigAnnotation(Lcom/gameanalytics/sdk/state/EGARemoteConfigsVersion;)Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, p0, Lcom/gameanalytics/sdk/state/GAState;->configAnnotationsV3:Lorg/json/JSONArray;

    .line 1081
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsIsReady:Z

    .line 1082
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    iget-object p0, p0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gameanalytics/sdk/IRemoteConfigsListener;

    .line 1084
    invoke-interface {v1}, Lcom/gameanalytics/sdk/IRemoteConfigsListener;->onRemoteConfigsUpdated()V

    goto :goto_2

    .line 1086
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static removeRemoteConfigsListener(Lcom/gameanalytics/sdk/IRemoteConfigsListener;)V
    .locals 1

    .line 1009
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1011
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->remoteConfigsListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static resumeSessionAndStartQueue()V
    .locals 1

    .line 925
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 929
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->sessionIsStarted()Z

    move-result v0

    if-nez v0, :cond_1

    .line 931
    const-string v0, "Resuming session."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 932
    invoke-static {}, Lcom/gameanalytics/sdk/threading/GAThreading;->start()V

    .line 933
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->startNewSession()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static sessionIsStarted()Z
    .locals 4

    .line 920
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-wide v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    long-to-double v0, v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static setAutoDetectAppVersion(Z)V
    .locals 1

    .line 329
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->autoDetectAppVersion:Z

    if-eqz p0, :cond_0

    .line 332
    const-string p0, "Enabled auto detect app version for build field"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 336
    :cond_0
    const-string p0, "Disabled auto detect app version for build field"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static varargs setAvailableCustomDimensions01([Ljava/lang/String;)V
    .locals 2

    .line 442
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateCustomDimensions([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 446
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions01:[Ljava/lang/String;

    .line 449
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->validateAndFixCurrentDimensions()V

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set available custom01 dimension values: ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->joinStringArray([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static varargs setAvailableCustomDimensions02([Ljava/lang/String;)V
    .locals 2

    .line 457
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateCustomDimensions([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 461
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions02:[Ljava/lang/String;

    .line 464
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->validateAndFixCurrentDimensions()V

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set available custom02 dimension values: ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->joinStringArray([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static varargs setAvailableCustomDimensions03([Ljava/lang/String;)V
    .locals 2

    .line 472
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateCustomDimensions([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 476
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableCustomDimensions03:[Ljava/lang/String;

    .line 479
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->validateAndFixCurrentDimensions()V

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set available custom03 dimension values: ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->joinStringArray([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static varargs setAvailableResourceCurrencies([Ljava/lang/String;)V
    .locals 2

    .line 487
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateResourceCurrencies([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 491
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceCurrencies:[Ljava/lang/String;

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set available resource currencies: ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->joinStringArray([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static varargs setAvailableResourceItemTypes([Ljava/lang/String;)V
    .locals 2

    .line 499
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateResourceItemTypes([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 503
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->availableResourceItemTypes:[Ljava/lang/String;

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set available resource item types: ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->joinStringArray([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setBuild(Ljava/lang/String;)V
    .locals 2

    .line 373
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->build:Ljava/lang/String;

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set build version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setCustomDimension01(Ljava/lang/String;)V
    .locals 2

    .line 510
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    .line 511
    invoke-static {}, Lcom/gameanalytics/sdk/store/GAStore;->getTableReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 513
    const-string v0, "dimension01"

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    .line 515
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set custom01 dimension value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setCustomDimension02(Ljava/lang/String;)V
    .locals 2

    .line 520
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    .line 521
    invoke-static {}, Lcom/gameanalytics/sdk/store/GAStore;->getTableReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 523
    const-string v0, "dimension02"

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    .line 525
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set custom02 dimension value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setCustomDimension03(Ljava/lang/String;)V
    .locals 2

    .line 530
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    .line 531
    invoke-static {}, Lcom/gameanalytics/sdk/store/GAStore;->getTableReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 533
    const-string v0, "dimension03"

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    .line 535
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set custom03 dimension value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setEnableErrorReporting(Z)V
    .locals 2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setEnableErrorReporting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 314
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->enableErrorReporting:Z

    return-void
.end method

.method public static setEnableEventSubmission(ZZ)V
    .locals 1

    .line 319
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->doSendEvents:Z

    if-eqz p0, :cond_0

    .line 322
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/gameanalytics/sdk/state/GAState;->enableEventSubmission:Z

    return-void

    .line 324
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/gameanalytics/sdk/state/GAState;->enableEventSubmission:Z

    return-void
.end method

.method public static setExternalUserId(Ljava/lang/String;)V
    .locals 1

    .line 379
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->externalUserId:Ljava/lang/String;

    return-void
.end method

.method public static setGlobalCustomEventFields(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 540
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 546
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentGlobalCustomEventFields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 547
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentGlobalCustomEventFields:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set global custom event fields: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void

    .line 542
    :cond_1
    :goto_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    iget-object p0, p0, Lcom/gameanalytics/sdk/state/GAState;->currentGlobalCustomEventFields:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public static setInForeground(Z)V
    .locals 1

    .line 298
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->inForeground:Z

    return-void
.end method

.method public static setInitialized(Z)V
    .locals 1

    .line 308
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->isInitialized:Z

    return-void
.end method

.method public static setKeys(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 367
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->gameKey:Ljava/lang/String;

    .line 368
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object p0

    iput-object p1, p0, Lcom/gameanalytics/sdk/state/GAState;->secretKey:Ljava/lang/String;

    return-void
.end method

.method private static setLastTotalSessionTime(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    .line 1683
    const-string v0, "ga_total_session_time"

    invoke-static {v0, p0, p1}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentValue(Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1685
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateTotalSessionTime: value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setManualSessionHandling(Z)V
    .locals 2

    .line 674
    sput-boolean p0, Lcom/gameanalytics/sdk/state/GAState;->useManualSessionHandling:Z

    .line 675
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Use manual session handling: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static setNewInstall(Z)V
    .locals 1

    .line 362
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean p0, v0, Lcom/gameanalytics/sdk/state/GAState;->newInstall:Z

    return-void
.end method

.method public static setUserId(Ljava/lang/String;)V
    .locals 1

    .line 707
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    iput-object p0, v0, Lcom/gameanalytics/sdk/state/GAState;->customUserId:Ljava/lang/String;

    .line 709
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Set user id: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->customUserId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static startNewSession()V
    .locals 15

    .line 730
    const-string v0, "configs"

    const-string v1, "startNewSession: error creating json"

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEventSubmissionEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 732
    const-string v2, "Starting a new session."

    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 736
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->validateAndFixCurrentDimensions()V

    .line 738
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isAutoDetectAppVersionEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 740
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getAppVersion()Ljava/lang/String;

    move-result-object v2

    .line 741
    invoke-static {v2}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAppVersion(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 743
    invoke-static {v2}, Lcom/gameanalytics/sdk/state/GAState;->setBuild(Ljava/lang/String;)V

    .line 744
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Auto detecting app version and setting build field to: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 748
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/health/GAHealth;->onSessionStart()V

    .line 751
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->reloadAdId()V

    .line 752
    invoke-static {}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->getInstance()Lcom/gameanalytics/sdk/http/GAHTTPApi;

    move-result-object v2

    .line 753
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v3

    iget-object v3, v3, Lcom/gameanalytics/sdk/state/GAState;->configsHash:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/gameanalytics/sdk/http/GAHTTPApi;->requestInitReturningDict(Ljava/lang/String;)Lcom/gameanalytics/sdk/http/GAHTTPApi$GAHTTPApiResponseJSONObjectPair;

    move-result-object v2

    .line 754
    iget-object v3, v2, Lcom/gameanalytics/sdk/http/GAHTTPApi$GAHTTPApiResponseJSONObjectPair;->response:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    .line 755
    iget-object v2, v2, Lcom/gameanalytics/sdk/http/GAHTTPApi$GAHTTPApiResponseJSONObjectPair;->json:Lorg/json/JSONObject;

    .line 758
    sget-object v4, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->Ok:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    const/4 v5, 0x1

    const-string v6, "time_offset"

    const-wide/16 v7, 0x0

    if-eq v3, v4, :cond_2

    sget-object v4, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->Created:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-ne v3, v4, :cond_5

    :cond_2
    if-eqz v2, :cond_5

    .line 760
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "init response dict:"

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 764
    const-string v4, "server_ts"

    const-wide/16 v9, -0x1

    invoke-virtual {v2, v4, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    long-to-double v11, v11

    const-wide/16 v13, 0x0

    cmpl-double v11, v11, v13

    if-lez v11, :cond_3

    .line 766
    invoke-virtual {v2, v4, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 767
    invoke-static {v9, v10}, Lcom/gameanalytics/sdk/state/GAState;->calculateServerTimeOffset(J)J

    move-result-wide v9

    goto :goto_0

    :cond_3
    move-wide v9, v7

    .line 773
    :goto_0
    :try_start_0
    invoke-virtual {v2, v6, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 777
    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 778
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    .line 781
    :goto_1
    sget-object v4, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->Created:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    const-string v9, "ab_variant_id"

    const-string v10, "ab_id"

    const-string v11, "configs_hash"

    const-string v12, ""

    if-eq v3, v4, :cond_4

    .line 786
    :try_start_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 787
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 788
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 789
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 793
    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 794
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 798
    :cond_4
    :goto_2
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-virtual {v2, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gameanalytics/sdk/state/GAState;->configsHash:Ljava/lang/String;

    .line 799
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-virtual {v2, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    .line 800
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-virtual {v2, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    .line 802
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abId:Ljava/lang/String;

    const-string v1, "ga_ab_id"

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    .line 803
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->abVariantId:Ljava/lang/String;

    const-string v1, "ga_ab_variant_id"

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    .line 806
    const-string v0, "sdk_config_cached"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/store/GAStore;->setState(Ljava/lang/String;Ljava/lang/String;)Z

    .line 809
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object v2, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    .line 810
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-object v2, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    .line 812
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean v5, v0, Lcom/gameanalytics/sdk/state/GAState;->initAuthorized:Z

    goto/16 :goto_7

    .line 814
    :cond_5
    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->Unauthorized:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-ne v3, v0, :cond_6

    .line 816
    const-string v0, "Initialize SDK failed - Unauthorized"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 817
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gameanalytics/sdk/state/GAState;->initAuthorized:Z

    goto/16 :goto_7

    .line 822
    :cond_6
    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->NoResponse:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-eq v3, v0, :cond_b

    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->RequestTimeout:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-ne v3, v0, :cond_7

    goto :goto_4

    .line 826
    :cond_7
    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->BadResponse:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-eq v3, v0, :cond_a

    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->JsonEncodeFailed:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-eq v3, v0, :cond_a

    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->JsonDecodeFailed:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-ne v3, v0, :cond_8

    goto :goto_3

    .line 830
    :cond_8
    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->BadRequest:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-eq v3, v0, :cond_9

    sget-object v0, Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;->UnknownResponseCode:Lcom/gameanalytics/sdk/http/EGAHTTPApiResponse;

    if-ne v3, v0, :cond_c

    .line 832
    :cond_9
    const/4 v0, 0x0

    sget-object v0, Lcom/google/android/datatransport/cct/internal/hq/rxQAjuipsbre;->ghhSNNUHGNFHMb:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    goto :goto_5

    .line 828
    :cond_a
    :goto_3
    const-string v0, "Init call (session start) failed - bad response. Could be bad response from proxy or GA servers."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    goto :goto_5

    .line 824
    :cond_b
    :goto_4
    const/4 v0, 0x0

    sget-object v0, Lcom/google/android/gms/internal/tasks/vnx/WiRYIaSAHO;->rlXJvY:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 836
    :cond_c
    :goto_5
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    const-string v1, "Init call (session start) failed - using cached init values."

    if-nez v0, :cond_e

    .line 838
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    if-eqz v0, :cond_d

    .line 840
    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 842
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigCached:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    goto :goto_6

    .line 846
    :cond_d
    const-string v0, "Init call (session start) failed - using default init values."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 848
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iget-object v1, v1, Lcom/gameanalytics/sdk/state/GAState;->sdkConfigDefault:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sdkConfig:Lorg/json/JSONObject;

    goto :goto_6

    .line 853
    :cond_e
    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    .line 855
    :goto_6
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iput-boolean v5, v0, Lcom/gameanalytics/sdk/state/GAState;->initAuthorized:Z

    .line 859
    :goto_7
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->clientServerTimeOffset:J

    .line 862
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getSdkConfig()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/state/GAState;->populateConfigurations(Lorg/json/JSONObject;)V

    .line 865
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_f

    .line 867
    const-string v0, "Could not start session: SDK is disabled."

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 870
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->stopEventQueue()V

    return-void

    .line 875
    :cond_f
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->ensureEventQueueIsRunning()V

    .line 879
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 880
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 883
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v1

    iput-object v0, v1, Lcom/gameanalytics/sdk/state/GAState;->sessionId:Ljava/lang/String;

    .line 886
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStart:J

    .line 887
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->timeIntervalSince1970()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->sessionStartTimestamp:J

    .line 890
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getLastTotalSessionTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    .line 892
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    invoke-direct {v0}, Lcom/gameanalytics/sdk/state/GAState;->updateLastUsedSDKVersion()V

    .line 895
    invoke-static {}, Lcom/gameanalytics/sdk/events/GAEvents;->addSessionStartEvent()V

    return-void
.end method

.method public static storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1608
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "GameAnalytics"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1611
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz p1, :cond_0

    .line 1613
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1614
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1615
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v2
.end method

.method public static storePersistentValue(Ljava/lang/String;J)Z
    .locals 3

    .line 1625
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "GameAnalytics"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1628
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1630
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1631
    invoke-interface {v0, p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1632
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v2
.end method

.method private static updateLastUsedIdentifier(Ljava/lang/String;)V
    .locals 2

    .line 1642
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getLastUsedIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1644
    const-string v0, "ga_last_used_identifier"

    invoke-static {v0, p0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1646
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateLastUsedIdentifier: newId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static updateLastUsedIdentifierType(Lcom/gameanalytics/sdk/state/EGAIdentifierType;)V
    .locals 2

    .line 1653
    const-string v0, "ga_user_id_type"

    invoke-virtual {p0}, Lcom/gameanalytics/sdk/state/EGAIdentifierType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateLastUsedIdentifierType: type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private updateLastUsedSDKVersion()V
    .locals 4

    .line 900
    const-string v0, ""

    const-string v1, "ga_sdk_version"

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->getPersistentString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 901
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getRelevantSdkVersion()Ljava/lang/String;

    move-result-object v2

    .line 903
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 905
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 907
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/device/GADevice;->getRelevantSdkVersion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/gameanalytics/sdk/state/GAState;->storePersistentString(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method public static useErrorReporting()Z
    .locals 1

    .line 342
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gameanalytics/sdk/state/GAState;->enableErrorReporting:Z

    return v0
.end method

.method public static useManualSessionHandling()Z
    .locals 1

    .line 680
    sget-boolean v0, Lcom/gameanalytics/sdk/state/GAState;->useManualSessionHandling:Z

    return v0
.end method

.method public static validateAndCleanCustomFields(Ljava/util/Map;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 553
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :cond_9

    .line 559
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 561
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v3, 0x32

    if-ge v1, v3, :cond_7

    .line 570
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "^[a-zA-Z0-9_]{1,64}$"

    invoke-static {v3, v4}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 572
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Character;

    const-string/jumbo v4, "validateAndCleanCustomFields: entry with key=%s, value=%s has been omitted because its value is an empty string or exceeds the max number of characters (256)"

    const/16 v5, 0x100

    const-string/jumbo v6, "validateAndCleanCustomFields: entry with key=%s, value=%s could not be added as JSON"

    if-eqz v3, :cond_2

    .line 574
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 576
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v7, v5, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    .line 580
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 586
    :catch_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 587
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 588
    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v6, v3, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto :goto_0

    .line 594
    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 595
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 596
    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v4, v3, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 599
    :cond_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 601
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 603
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v7, v5, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 607
    :try_start_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 613
    :catch_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 614
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 615
    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v6, v3, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 621
    :cond_3
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 622
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 623
    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v4, v3, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 626
    :cond_4
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Number;

    if-eqz v3, :cond_5

    .line 628
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    .line 632
    :try_start_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_1

    .line 638
    :catch_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 639
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 640
    sget-object v3, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v6, v3, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 646
    :cond_5
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string/jumbo v3, "validateAndCleanCustomFields: entry with key=%s, value=%s has been omitted because its value is not a string or number"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 647
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 648
    sget-object v4, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v3, v4, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 654
    :cond_6
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string/jumbo v3, "validateAndCleanCustomFields: entry with key=%s, value=%s has been omitted because its key contains illegal character, is empty or exceeds the max number of characters (64)"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 655
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 656
    sget-object v4, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v3, v4, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 662
    :cond_7
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string/jumbo v3, "validateAndCleanCustomFields: entry with key=%s, value=%s has been omitted because it exceeds the max number of custom fields (50)"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 663
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 664
    sget-object v4, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v3, v4, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 564
    :cond_8
    :goto_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string/jumbo v3, "validateAndCleanCustomFields: entry with key=%s, value=%s has been omitted because its key or value is null"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 565
    invoke-static {v2}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 566
    sget-object v4, Lcom/gameanalytics/sdk/GAErrorSeverity;->Warning:Lcom/gameanalytics/sdk/GAErrorSeverity;

    invoke-static {v3, v4, v2}, Lcom/gameanalytics/sdk/state/GAState;->addErrorEvent(Ljava/lang/String;Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_9
    return-object v0
.end method

.method private static validateAndFixCurrentDimensions()V
    .locals 3

    .line 686
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateDimension01(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    .line 688
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid dimension01 found in variable. Setting to nil. Invalid dimension: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension01:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 689
    invoke-static {v1}, Lcom/gameanalytics/sdk/state/GAState;->setCustomDimension01(Ljava/lang/String;)V

    .line 692
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateDimension02(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid dimension02 found in variable. Setting to nil. Invalid dimension: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension02:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 695
    invoke-static {v1}, Lcom/gameanalytics/sdk/state/GAState;->setCustomDimension02(Ljava/lang/String;)V

    .line 698
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v0

    iget-object v0, v0, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateDimension03(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 700
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid dimension03 found in variable. Setting to nil. Invalid dimension: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->getInstance()Lcom/gameanalytics/sdk/state/GAState;

    move-result-object v2

    iget-object v2, v2, Lcom/gameanalytics/sdk/state/GAState;->currentCustomDimension03:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 701
    invoke-static {v1}, Lcom/gameanalytics/sdk/state/GAState;->setCustomDimension03(Ljava/lang/String;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public updateTotalSessionTime(J)V
    .locals 2

    .line 1661
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->sessionIsStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1663
    iget-wide v0, p0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gameanalytics/sdk/state/GAState;->totalSessionTime:J

    .line 1664
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/state/GAState;->setLastTotalSessionTime(J)V

    :cond_0
    return-void
.end method
