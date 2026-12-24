.class public Lcom/gameanalytics/sdk/GAPlatform;
.super Ljava/lang/Object;
.source "GAPlatform.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gameanalytics/sdk/GAPlatform$FunctionInfo;
    }
.end annotation


# static fields
.field private static activityId:Ljava/lang/String; = ""

.field private static activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static appContext:Landroid/content/Context;

.field private static initialized:Z

.field private static registered:Z

.field private static usedResumed:Z

.field private static usedStopped:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetactivityId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->activityId:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetappContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetregistered()Z
    .locals 1

    sget-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->registered:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetusedResumed()Z
    .locals 1

    sget-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->usedResumed:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetusedStopped()Z
    .locals 1

    sget-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->usedStopped:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputregistered(Z)V
    .locals 0

    sput-boolean p0, Lcom/gameanalytics/sdk/GAPlatform;->registered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputusedResumed(Z)V
    .locals 0

    sput-boolean p0, Lcom/gameanalytics/sdk/GAPlatform;->usedResumed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputusedStopped(Z)V
    .locals 0

    sput-boolean p0, Lcom/gameanalytics/sdk/GAPlatform;->usedStopped:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetConnectionType()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getConnectionType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smonActivityResumed(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lcom/gameanalytics/sdk/GAPlatform;->onActivityResumed(Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonActivityStopped(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lcom/gameanalytics/sdk/GAPlatform;->onActivityStopped(Landroid/app/Activity;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .locals 4

    .line 546
    array-length v0, p0

    if-nez v0, :cond_0

    .line 548
    const-string p0, ""

    return-object p0

    .line 551
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget-byte v1, p0, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%02x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 553
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_1

    .line 555
    aget-byte v3, p0, v1

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 557
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkReadAndWriteExternalPermission(Landroid/content/Context;)Z
    .locals 2

    .line 562
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    .line 563
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static checkReadPhoneStatePermission()Z
    .locals 2

    .line 569
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static checkRootMethod1()Z
    .locals 2

    .line 511
    sget-object v0, Landroid/os/Build;->TAGS:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 512
    const-string v1, "test-keys"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static checkRootMethod2()Z
    .locals 2

    .line 517
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/app/Superuser.apk"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method private static checkRootMethod3()Z
    .locals 7

    const/16 v0, 0x8

    .line 522
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/sbin/su"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "/system/bin/su"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "/system/xbin/su"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "/data/local/xbin/su"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "/data/local/bin/su"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "/system/sd/xbin/su"

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "/system/bin/failsafe/su"

    aput-object v5, v1, v2

    const/4 v2, 0x7

    const-string v5, "/data/local/su"

    aput-object v5, v1, v2

    move v2, v3

    :goto_0
    if-ge v2, v0, :cond_1

    .line 524
    aget-object v5, v1, v2

    .line 525
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method private static checkRootMethod4()Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 533
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "/system/xbin/which"

    aput-object v4, v3, v0

    const-string v4, "su"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 534
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 535
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    if-eqz v1, :cond_0

    .line 540
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_0
    return v5

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_2
    return v0

    :catchall_0
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    :cond_3
    return v0
.end method

.method private static getAppBuild()I
    .locals 3

    const/4 v0, 0x0

    .line 345
    :try_start_0
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 346
    sget-object v2, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 347
    invoke-static {v1}, Lcom/gameanalytics/sdk/GAPlatform;->getVersionCode(Landroid/content/pm/PackageInfo;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v1

    .line 349
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method

.method private static getAppVersion()Ljava/lang/String;
    .locals 3

    .line 333
    :try_start_0
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 334
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 335
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 337
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    .line 57
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method private static getBundleIdentifier()Ljava/lang/String;
    .locals 2

    .line 322
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 323
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 327
    :cond_0
    const-string v0, "unassigned"

    return-object v0
.end method

.method private static getConnectionType()Ljava/lang/String;
    .locals 2

    .line 218
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 220
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getConnectionType28AndAbove()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 224
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getConnectionType23AndAbove()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getConnectionType22AndBelow()Ljava/lang/String;
    .locals 4

    .line 297
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 299
    const-string v1, "offline"

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    .line 301
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v2

    const/4 v3, 0x0

    .line 302
    invoke-virtual {v0, v3}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v2, :cond_0

    .line 304
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 306
    const-string/jumbo v0, "wifi"

    return-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 307
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 309
    const-string/jumbo v0, "wwan"

    return-object v0

    :cond_1
    return-object v1
.end method

.method private static getConnectionType23AndAbove()Ljava/lang/String;
    .locals 7

    .line 268
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_2

    .line 272
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    .line 274
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 276
    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_0

    const/4 v6, 0x1

    .line 277
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 279
    const-string/jumbo v0, "wifi"

    return-object v0

    :cond_0
    if-eqz v5, :cond_1

    .line 282
    invoke-virtual {v5, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 284
    const-string/jumbo v0, "wwan"

    return-object v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 290
    :cond_2
    const-string v0, "offline"

    return-object v0
.end method

.method private static getConnectionType28AndAbove()Ljava/lang/String;
    .locals 7

    .line 238
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_2

    .line 242
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    .line 244
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 246
    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_0

    const/4 v6, 0x1

    .line 247
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 249
    const-string/jumbo v0, "wifi"

    return-object v0

    :cond_0
    if-eqz v5, :cond_1

    .line 252
    invoke-virtual {v5, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 254
    const-string/jumbo v0, "wwan"

    return-object v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 260
    :cond_2
    const-string v0, "offline"

    return-object v0
.end method

.method private static getVersionCode(Landroid/content/pm/PackageInfo;)I
    .locals 2

    .line 356
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 358
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAPlatform;->getVersionCode28AndAbove(Landroid/content/pm/PackageInfo;)I

    move-result p0

    return p0

    .line 362
    :cond_0
    invoke-static {p0}, Lcom/gameanalytics/sdk/GAPlatform;->getVersionCode27AndBelow(Landroid/content/pm/PackageInfo;)I

    move-result p0

    return p0
.end method

.method private static getVersionCode27AndBelow(Landroid/content/pm/PackageInfo;)I
    .locals 0

    .line 376
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    return p0
.end method

.method private static getVersionCode28AndAbove(Landroid/content/pm/PackageInfo;)I
    .locals 2

    .line 369
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public static initialize(Landroid/app/Activity;)V
    .locals 5

    .line 62
    sget-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->initialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p0, :cond_1

    .line 69
    const-string p0, "Cannot initialize as activity is null"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 73
    sput-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->initialized:Z

    .line 74
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gameanalytics/sdk/GAPlatform;->activityId:Ljava/lang/String;

    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    .line 80
    invoke-static {v1}, Lcom/gameanalytics/sdk/GAPlatform;->checkReadAndWriteExternalPermission(Landroid/content/Context;)Z

    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 82
    const-string v1, "Using getExternalCacheDir()"

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 83
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 85
    :cond_2
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 87
    const-string v1, "Using getCacheDir()"

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 88
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 92
    :cond_3
    const-string v1, "Using getFilesDir()"

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 93
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 96
    :goto_0
    invoke-static {v1}, Lcom/gameanalytics/sdk/GameAnalytics;->configureWritableFilePath(Ljava/lang/String;)V

    .line 98
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->isDeviceRooted()Z

    move-result v1

    invoke-static {v1}, Lcom/gameanalytics/sdk/GameAnalytics;->configureIsHacked(Z)V

    .line 100
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->updateAppSignature()V

    .line 101
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->updateChannelId()V

    .line 103
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getConnectionType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gameanalytics/sdk/GameAnalytics;->setConnectionType(Ljava/lang/String;)V

    .line 105
    new-instance v1, Lcom/gameanalytics/sdk/GAPlatform$1;

    invoke-direct {v1}, Lcom/gameanalytics/sdk/GAPlatform$1;-><init>()V

    .line 112
    sget-boolean v2, Lcom/gameanalytics/sdk/GAPlatform;->registered:Z

    if-nez v2, :cond_4

    .line 114
    sget-object v2, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 115
    sput-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->registered:Z

    .line 118
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    new-instance v2, Lcom/gameanalytics/sdk/GAPlatform$2;

    invoke-direct {v2, v1}, Lcom/gameanalytics/sdk/GAPlatform$2;-><init>(Landroid/content/BroadcastReceiver;)V

    invoke-virtual {v0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 177
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getBundleIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->setBundleIdentifier(Ljava/lang/String;)V

    .line 178
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getAppVersion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->setAppVersion(Ljava/lang/String;)V

    .line 179
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getAppBuild()I

    move-result v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/GameAnalytics;->setAppBuild(I)V

    .line 180
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->useErrorReporting()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 182
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/gameanalytics/sdk/errorreporter/ExceptionReporter;->register(Landroid/content/Context;)Lcom/gameanalytics/sdk/errorreporter/ExceptionReporter;

    .line 185
    :cond_5
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gameanalytics/sdk/GAPlatform;->activityRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static isDeviceRooted()Z
    .locals 1

    .line 506
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->checkRootMethod1()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->checkRootMethod2()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->checkRootMethod3()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->checkRootMethod4()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static isInitialized()Z
    .locals 1

    .line 52
    sget-boolean v0, Lcom/gameanalytics/sdk/GAPlatform;->initialized:Z

    return v0
.end method

.method public static isReadPhoneStatePermissionPresentInManifest(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    .line 385
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 386
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x1000

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 390
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 393
    array-length v1, p0

    if-lez v1, :cond_2

    .line 395
    array-length v1, p0

    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 397
    const-string v4, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return v0

    :catch_0
    move-exception p0

    .line 407
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    return v0
.end method

.method private static onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 190
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->useManualSessionHandling()Z

    move-result p0

    if-nez p0, :cond_0

    .line 192
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->onResume()V

    goto :goto_0

    .line 196
    :cond_0
    const/4 p0, 0x0

    sget-object p0, Lcom/google/firebase/encoders/proto/tuA/jMvmBcPM;->vGgpIfAYlGk:Ljava/lang/String;

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    .line 198
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->setInForeground(Z)V

    return-void
.end method

.method private static onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 203
    invoke-static {}, Lcom/gameanalytics/sdk/state/GAState;->useManualSessionHandling()Z

    move-result p0

    if-nez p0, :cond_0

    .line 205
    invoke-static {}, Lcom/gameanalytics/sdk/GameAnalytics;->onStop()V

    goto :goto_0

    .line 209
    :cond_0
    const-string p0, "onActivityStopped: Not calling GameAnalytics.onStop() as using manual session handling"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->i(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    .line 211
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->setInForeground(Z)V

    return-void
.end method

.method static setLimitAdTrackingEnabled(Z)V
    .locals 0

    .line 500
    invoke-static {p0}, Lcom/gameanalytics/sdk/GameAnalytics;->configureIsLimitedAdTracking(Z)V

    return-void
.end method

.method private static updateAppSignature()V
    .locals 2

    .line 415
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 417
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->updateAppSignature28AndAbove()V

    return-void

    .line 421
    :cond_0
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->updateAppSignature27AndBelow()V

    return-void
.end method

.method private static updateAppSignature27AndBelow()V
    .locals 3

    .line 461
    :try_start_0
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 463
    const-string v1, "SHA"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 464
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v2, v0

    if-lez v2, :cond_0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    .line 466
    invoke-virtual {v0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 467
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/gameanalytics/sdk/GAPlatform;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 468
    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setAppSignature(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private static updateAppSignature28AndAbove()V
    .locals 3

    .line 431
    :try_start_0
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x8000000

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 433
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v0

    .line 434
    const-string v1, "SHA"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 435
    array-length v2, v0

    if-lez v2, :cond_0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    .line 437
    invoke-virtual {v0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 438
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/gameanalytics/sdk/GAPlatform;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 439
    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setAppSignature(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private static updateChannelId()V
    .locals 3

    .line 485
    sget-object v0, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 488
    :try_start_0
    sget-object v1, Lcom/gameanalytics/sdk/GAPlatform;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 489
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 490
    invoke-static {v0}, Lcom/gameanalytics/sdk/device/GADevice;->setChannelId(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 494
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
