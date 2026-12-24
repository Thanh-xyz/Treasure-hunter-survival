.class public Lcom/gameanalytics/sdk/device/GADevice;
.super Ljava/lang/Object;
.source "GADevice.java"


# static fields
.field private static _adIdSource:Ljava/lang/String; = null

.field private static _appBuild:I = 0x0

.field private static _appSetId:Ljava/lang/String; = null

.field private static _appSignature:Ljava/lang/String; = null

.field private static _appVersion:Ljava/lang/String; = null

.field private static final _buildPlatform:Ljava/lang/String; = "android"

.field private static _bundleIdentifier:Ljava/lang/String; = null

.field private static _channelId:Ljava/lang/String; = null

.field private static _connectionType:Ljava/lang/String; = null

.field private static final _deviceManufacturer:Ljava/lang/String;

.field private static final _deviceModel:Ljava/lang/String;

.field private static _gaid:Ljava/lang/String; = null

.field private static _gameEngineVersion:Ljava/lang/String; = ""

.field private static _isHacked:Z = false

.field private static _isLimitedAdTracking:Z = false

.field private static _lazySetAppSetId:Z = false

.field private static _lazySetGAID:Z = false

.field private static _lazySetOAID:Z = false

.field private static _oaid:Ljava/lang/String; = null

.field private static final _osVersion:Ljava/lang/String;

.field private static _sdkGameEngineVersion:Ljava/lang/String; = ""

.field private static final _sdkWrapperVersion:Ljava/lang/String; = "android 7.2.0"

.field private static _writablepath:Ljava/lang/String; = null

.field public static doTrackGAID:Z = false

.field private static final emptyGAID:Ljava/lang/String; = "00000000-0000-0000-0000-000000000000"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 58
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->fixOSVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_osVersion:Ljava/lang/String;

    .line 59
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->fixDeviceModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_deviceModel:Ljava/lang/String;

    .line 60
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_deviceManufacturer:Ljava/lang/String;

    .line 62
    const-string v0, ""

    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    .line 63
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    const/4 v1, 0x1

    .line 64
    sput-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetGAID:Z

    .line 65
    sput-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetOAID:Z

    .line 66
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_writablepath:Ljava/lang/String;

    .line 68
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_connectionType:Ljava/lang/String;

    .line 69
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_bundleIdentifier:Ljava/lang/String;

    .line 70
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appVersion:Ljava/lang/String;

    const/4 v2, 0x0

    .line 71
    sput v2, Lcom/gameanalytics/sdk/device/GADevice;->_appBuild:I

    .line 72
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appSignature:Ljava/lang/String;

    .line 73
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_channelId:Ljava/lang/String;

    .line 74
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_adIdSource:Ljava/lang/String;

    .line 75
    sput-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appSetId:Ljava/lang/String;

    .line 76
    sput-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetAppSetId:Z

    .line 78
    sput-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->doTrackGAID:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fixDeviceModel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 405
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    .line 407
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static fixOSVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 373
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 375
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 377
    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const/16 v3, 0x2e

    if-ne v2, v3, :cond_1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 387
    :cond_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 392
    :cond_2
    const-string v0, "^(\\d){0,5}(\\.(\\d){0,5}){0,2}$"

    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 394
    const-string p0, "0.0.0"

    :cond_3
    return-object p0
.end method

.method public static getAdIdSource()Ljava/lang/String;
    .locals 1

    .line 366
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_adIdSource:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppBuild()I
    .locals 1

    .line 360
    sget v0, Lcom/gameanalytics/sdk/device/GADevice;->_appBuild:I

    return v0
.end method

.method public static getAppSetId()Ljava/lang/String;
    .locals 3

    .line 307
    const-string v0, ""

    sget-object v1, Lcom/gameanalytics/sdk/device/GADevice;->_appSetId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetAppSetId:Z

    if-eqz v1, :cond_0

    .line 311
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/appset/AppSet;->getClient(Landroid/content/Context;)Lcom/google/android/gms/appset/AppSetIdClient;

    move-result-object v1

    .line 312
    invoke-interface {v1}, Lcom/google/android/gms/appset/AppSetIdClient;->getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object v1

    .line 313
    invoke-static {v1}, Lcom/google/android/gms/tasks/Tasks;->await(Lcom/google/android/gms/tasks/Task;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/appset/AppSetIdInfo;

    .line 314
    invoke-virtual {v1}, Lcom/google/android/gms/appset/AppSetIdInfo;->getId()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gameanalytics/sdk/device/GADevice;->_appSetId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 328
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 329
    invoke-virtual {v1}, Ljava/lang/NoClassDefFoundError;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 323
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 324
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception v1

    .line 318
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 331
    sput-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetAppSetId:Z

    .line 333
    :cond_0
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appSetId:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppSignature()Ljava/lang/String;
    .locals 1

    .line 338
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appSignature:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppVersion()Ljava/lang/String;
    .locals 1

    .line 358
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_appVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static getBuildPlatform()Ljava/lang/String;
    .locals 1

    .line 170
    const-string v0, "android"

    return-object v0
.end method

.method public static getBundleIdentifier()Ljava/lang/String;
    .locals 1

    .line 356
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_bundleIdentifier:Ljava/lang/String;

    return-object v0
.end method

.method public static getChannelId()Ljava/lang/String;
    .locals 1

    .line 362
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_channelId:Ljava/lang/String;

    return-object v0
.end method

.method public static getConnectionType()Ljava/lang/String;
    .locals 1

    .line 353
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_connectionType:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeviceManufacturer()Ljava/lang/String;
    .locals 1

    .line 185
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_deviceManufacturer:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeviceModel()Ljava/lang/String;
    .locals 1

    .line 180
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_deviceModel:Ljava/lang/String;

    return-object v0
.end method

.method public static getGAID()Ljava/lang/String;
    .locals 5

    .line 195
    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->doTrackGAID:Z

    const-string v1, "00000000-0000-0000-0000-000000000000"

    if-nez v0, :cond_0

    return-object v1

    .line 198
    :cond_0
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetGAID:Z

    if-eqz v0, :cond_7

    .line 200
    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3

    .line 205
    :try_start_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gameanalytics/sdk/GooglePlayServicesClient;->getGooglePlayServicesInfo(Landroid/content/Context;)Lcom/gameanalytics/sdk/GooglePlayServicesClient$GooglePlayServicesInfo;

    move-result-object v4

    .line 206
    invoke-virtual {v4}, Lcom/gameanalytics/sdk/GooglePlayServicesClient$GooglePlayServicesInfo;->getGpsAdid()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    if-eqz v4, :cond_1

    .line 209
    invoke-static {v4}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v4

    .line 210
    invoke-virtual {v4, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 212
    const-string v4, "service"

    invoke-static {v4}, Lcom/gameanalytics/sdk/device/GADevice;->setAdIdSource(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 221
    :catch_0
    :cond_1
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->getGAID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    if-eqz v4, :cond_2

    .line 224
    invoke-static {v4}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v4

    .line 225
    invoke-virtual {v4, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 227
    const-string v0, "library"

    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setAdIdSource(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    move v0, v1

    :goto_2
    if-ge v0, v3, :cond_6

    .line 237
    :try_start_1
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/gameanalytics/sdk/GooglePlayServicesClient;->getGooglePlayServicesInfo(Landroid/content/Context;)Lcom/gameanalytics/sdk/GooglePlayServicesClient$GooglePlayServicesInfo;

    move-result-object v2

    .line 238
    invoke-virtual {v2}, Lcom/gameanalytics/sdk/GooglePlayServicesClient$GooglePlayServicesInfo;->isLimitAdTrackingEnabled()Ljava/lang/Boolean;

    move-result-object v4

    .line 239
    invoke-virtual {v2}, Lcom/gameanalytics/sdk/GooglePlayServicesClient$GooglePlayServicesInfo;->isLimitAdTrackingEnabled()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-static {v2}, Lcom/gameanalytics/sdk/device/GADevice;->setIsLimitedAdTracking(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v4, :cond_4

    goto :goto_3

    .line 248
    :catch_1
    :cond_4
    const-string v2, "com.google.android.gms.ads.identifier"

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->isLimitAdTrackingEnabled(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 251
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setIsLimitedAdTracking(Z)V

    goto :goto_3

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 255
    :cond_6
    :goto_3
    sput-boolean v1, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetGAID:Z

    .line 258
    :cond_7
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    return-object v0
.end method

.method public static getGameEngineVersion()Ljava/lang/String;
    .locals 1

    .line 156
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_gameEngineVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static getIsHacked()Z
    .locals 1

    .line 190
    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_isHacked:Z

    return v0
.end method

.method public static getIsLimitedAdTracking()Z
    .locals 1

    .line 348
    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_isLimitedAdTracking:Z

    return v0
.end method

.method public static getOAID()Ljava/lang/String;
    .locals 5

    .line 263
    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->doTrackGAID:Z

    const-string v1, "00000000-0000-0000-0000-000000000000"

    if-nez v0, :cond_0

    return-object v1

    .line 266
    :cond_0
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetOAID:Z

    if-eqz v0, :cond_6

    .line 268
    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    .line 270
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    .line 272
    sput-object v1, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    goto :goto_3

    :cond_1
    move v1, v4

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_3

    .line 278
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->getOAID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 282
    invoke-static {v3}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    .line 283
    invoke-virtual {v3, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    move v0, v4

    :goto_2
    if-ge v0, v2, :cond_5

    .line 291
    const-string v1, "com.huawei.hms.ads.identifier"

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->isLimitAdTrackingEnabled(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 294
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setIsLimitedAdTracking(Z)V

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 299
    :cond_5
    :goto_3
    sput-boolean v4, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetOAID:Z

    .line 302
    :cond_6
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    return-object v0
.end method

.method public static getOSVersion()Ljava/lang/String;
    .locals 1

    .line 175
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_osVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static getRelevantSdkVersion()Ljava/lang/String;
    .locals 1

    .line 161
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_sdkGameEngineVersion:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_sdkGameEngineVersion:Ljava/lang/String;

    return-object v0

    .line 165
    :cond_0
    const-string v0, "android 7.2.0"

    return-object v0
.end method

.method public static getWritableFilePath()Ljava/lang/String;
    .locals 1

    .line 343
    sget-object v0, Lcom/gameanalytics/sdk/device/GADevice;->_writablepath:Ljava/lang/String;

    return-object v0
.end method

.method public static reloadAdId()V
    .locals 2

    const/4 v0, 0x1

    .line 84
    sput-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetGAID:Z

    .line 85
    const-string v1, ""

    sput-object v1, Lcom/gameanalytics/sdk/device/GADevice;->_gaid:Ljava/lang/String;

    .line 86
    sput-boolean v0, Lcom/gameanalytics/sdk/device/GADevice;->_lazySetOAID:Z

    .line 87
    sput-object v1, Lcom/gameanalytics/sdk/device/GADevice;->_oaid:Ljava/lang/String;

    return-void
.end method

.method public static setAdIdSource(Ljava/lang/String;)V
    .locals 0

    .line 150
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_adIdSource:Ljava/lang/String;

    return-void
.end method

.method public static setAppBuild(I)V
    .locals 0

    .line 134
    sput p0, Lcom/gameanalytics/sdk/device/GADevice;->_appBuild:I

    return-void
.end method

.method public static setAppSignature(Ljava/lang/String;)V
    .locals 0

    .line 139
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_appSignature:Ljava/lang/String;

    return-void
.end method

.method public static setAppVersion(Ljava/lang/String;)V
    .locals 0

    .line 129
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_appVersion:Ljava/lang/String;

    return-void
.end method

.method public static setBundleId(Ljava/lang/String;)V
    .locals 0

    .line 124
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_bundleIdentifier:Ljava/lang/String;

    return-void
.end method

.method public static setChannelId(Ljava/lang/String;)V
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting channel id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 145
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_channelId:Ljava/lang/String;

    return-void
.end method

.method public static setConnectionType(Ljava/lang/String;)V
    .locals 0

    .line 119
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_connectionType:Ljava/lang/String;

    return-void
.end method

.method public static setGameEngineVersion(Ljava/lang/String;)V
    .locals 0

    .line 98
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_gameEngineVersion:Ljava/lang/String;

    return-void
.end method

.method public static setIsHacked(Z)V
    .locals 0

    .line 103
    sput-boolean p0, Lcom/gameanalytics/sdk/device/GADevice;->_isHacked:Z

    return-void
.end method

.method public static setIsLimitedAdTracking(Z)V
    .locals 0

    .line 114
    sput-boolean p0, Lcom/gameanalytics/sdk/device/GADevice;->_isLimitedAdTracking:Z

    return-void
.end method

.method public static setSdkGameEngineVersion(Ljava/lang/String;)V
    .locals 0

    .line 93
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_sdkGameEngineVersion:Ljava/lang/String;

    return-void
.end method

.method public static setWritableFilePath(Ljava/lang/String;)V
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Writable path set to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 109
    sput-object p0, Lcom/gameanalytics/sdk/device/GADevice;->_writablepath:Ljava/lang/String;

    return-void
.end method
