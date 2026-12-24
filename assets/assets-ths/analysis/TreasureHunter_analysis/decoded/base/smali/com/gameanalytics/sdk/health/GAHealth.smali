.class public Lcom/gameanalytics/sdk/health/GAHealth;
.super Ljava/lang/Object;
.source "GAHealth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;,
        Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;,
        Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;
    }
.end annotation


# static fields
.field private static final INVALID_BOOT_TIME_VALUE:J = -0x1L

.field private static final cpuFreq:Ljava/lang/String; = "/sys/devices/system/cpu/cpu%d/cpufreq/scaling_cur_freq"

.field private static final cpuinfo:Ljava/lang/String; = "/proc/cpuinfo"

.field public static final fpsTableLength:I = 0x79

.field public static final instance:Lcom/gameanalytics/sdk/health/GAHealth;

.field private static final maliGpu:Ljava/lang/String; = "/sys/class/misc/mali0/device/utilization"

.field public static final maxFpsValue:I = 0x78

.field private static final meminfo:Ljava/lang/String; = "/proc/meminfo"

.field public static final percentTableSize:I = 0x65

.field private static final qualcommClock:Ljava/lang/String; = "/sys/class/kgsl/kgsl-3d0/max_gpuclk"

.field private static final qualcommGpu:Ljava/lang/String; = "/sys/class/kgsl/kgsl-3d0/gpu_busy_percentage"

.field private static final qualcommGpuModel:Ljava/lang/String; = "/sys/class/kgsl/kgsl-3d0/gpu_model"

.field private static final stat:Ljava/lang/String; = "/proc/stat"


# instance fields
.field private appCpuUsage:J

.field private appMemoryReadings:[J

.field private appUptime:J

.field private availableDeviceStorage:D

.field private availableExternalStorage:D

.field private cpuLoad:J

.field private cpuName:Ljava/lang/String;

.field private customFPSTracker:Lcom/gameanalytics/sdk/health/IFpsTracker;

.field private enableExternalStorageTracking:Z

.field public enableFPSTracking:Z

.field private enableGpuTracking:Z

.field public enableHardwareTracking:Z

.field public enableMemoryHistograms:Z

.field public enableMemoryTracking:Z

.field private enableStorageTracking:Z

.field private final fpsSampleFrequency:J

.field private fpsTable:[J

.field private gpuClockMhz:J

.field private gpuLoad:J

.field private gpuModel:Ljava/lang/String;

.field private hardware:Ljava/lang/String;

.field private healthEventErrorFlag:Z

.field private isFirstTimeRunning:Z

.field private isLowMemory:Z

.field private lastMemSampleTimestamp:J

.field private maxAppMemoryReading:D

.field private maxSysMemoryReading:D

.field private memAvailable:D

.field private memFree:D

.field private memInfo:Landroid/app/ActivityManager$MemoryInfo;

.field private final memSampleFrequency:J

.field private memTotal:D

.field private numCores:I

.field private screenHeight:I

.field private screenWidth:I

.field private sysMemoryReadings:[J

.field private totalDeviceStorage:D

.field private totalExternalStorage:D

.field public useExternalFPSData:Z

.field private wasInitialized:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetcustomFPSTracker(Lcom/gameanalytics/sdk/health/GAHealth;)Lcom/gameanalytics/sdk/health/IFpsTracker;
    .locals 0

    iget-object p0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->customFPSTracker:Lcom/gameanalytics/sdk/health/IFpsTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfpsTable(Lcom/gameanalytics/sdk/health/GAHealth;)[J
    .locals 0

    iget-object p0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 117
    new-instance v0, Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-direct {v0}, Lcom/gameanalytics/sdk/health/GAHealth;-><init>()V

    sput-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuName:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->hardware:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuModel:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 51
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->lastMemSampleTimestamp:J

    const/4 v3, 0x1

    .line 52
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->isFirstTimeRunning:Z

    const-wide/16 v3, 0x3e8

    .line 55
    iput-wide v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsSampleFrequency:J

    const-wide/16 v3, 0x1388

    .line 58
    iput-wide v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memSampleFrequency:J

    const/4 v3, 0x0

    .line 60
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->healthEventErrorFlag:Z

    const/16 v4, 0x79

    .line 66
    new-array v4, v4, [J

    iput-object v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    const/16 v4, 0x65

    .line 68
    new-array v5, v4, [J

    iput-object v5, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appMemoryReadings:[J

    .line 69
    new-array v4, v4, [J

    iput-object v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->sysMemoryReadings:[J

    const-wide/16 v4, 0x0

    .line 71
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxAppMemoryReading:D

    .line 72
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxSysMemoryReading:D

    .line 75
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableHardwareTracking:Z

    .line 76
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

    .line 77
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryTracking:Z

    .line 78
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryHistograms:Z

    .line 80
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->useExternalFPSData:Z

    .line 83
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableStorageTracking:Z

    .line 84
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableExternalStorageTracking:Z

    .line 85
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableGpuTracking:Z

    .line 87
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->wasInitialized:Z

    .line 90
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memFree:D

    .line 91
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    .line 92
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    .line 93
    iput-boolean v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->isLowMemory:Z

    .line 95
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->totalDeviceStorage:D

    .line 96
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->availableDeviceStorage:D

    .line 98
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->totalExternalStorage:D

    .line 99
    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->availableExternalStorage:D

    .line 101
    iput v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenWidth:I

    .line 102
    iput v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenHeight:I

    .line 104
    iput v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->numCores:I

    .line 105
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J

    .line 106
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuLoad:J

    .line 107
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuClockMhz:J

    .line 108
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appCpuUsage:J

    const-wide/16 v1, -0x1

    .line 111
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    .line 113
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    iput-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    .line 115
    iput-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->customFPSTracker:Lcom/gameanalytics/sdk/health/IFpsTracker;

    return-void
.end method

.method private static GetStringParam(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 265
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    const-string p0, "unknown"

    :cond_0
    return-object p0
.end method

.method private GetTotalDeviceStorage()V
    .locals 5

    .line 597
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    .line 598
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 599
    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    .line 601
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 602
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 610
    invoke-static {}, Lcom/gameanalytics/sdk/health/GAHealth;->IsSdcardPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 614
    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v3

    .line 615
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    long-to-double v3, v3

    .line 623
    invoke-static {v3, v4}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToGB(D)D

    move-result-wide v3

    double-to-long v3, v3

    long-to-double v3, v3

    iput-wide v3, p0, Lcom/gameanalytics/sdk/health/GAHealth;->totalExternalStorage:D

    long-to-double v0, v0

    .line 624
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToGB(D)D

    move-result-wide v0

    double-to-long v0, v0

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->availableExternalStorage:D

    .line 632
    :cond_0
    invoke-virtual {v2}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v0

    .line 633
    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    long-to-double v0, v0

    .line 640
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToGB(D)D

    move-result-wide v0

    double-to-long v0, v0

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->totalDeviceStorage:D

    long-to-double v0, v2

    .line 641
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToGB(D)D

    move-result-wide v0

    double-to-long v0, v0

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->availableDeviceStorage:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 645
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static IsSdcardPresent()Z
    .locals 4

    .line 585
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getExternalFilesDirs(Landroid/content/Context;Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    .line 586
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    .line 587
    aget-object v1, v0, v2

    if-eqz v1, :cond_0

    aget-object v0, v0, v3

    if-eqz v0, :cond_0

    return v3

    :cond_0
    return v2
.end method

.method private static IsValidPercent(I)Z
    .locals 1

    if-ltz p0, :cond_0

    const/16 v0, 0x64

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private ReadDeviceResolution()V
    .locals 3

    .line 571
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 572
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 574
    const-string/jumbo v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    .line 577
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 578
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenWidth:I

    .line 579
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenHeight:I

    :cond_0
    return-void
.end method

.method private ReadSystemMemoryFromMemInfo()V
    .locals 7

    .line 455
    :try_start_0
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_4

    .line 457
    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/proc/meminfo"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 458
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 459
    const-string v2, "MemTotal"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    const-string v4, "\\s+"

    if-eqz v2, :cond_2

    .line 460
    :try_start_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    long-to-double v5, v5

    iput-wide v5, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    .line 463
    :cond_2
    const-string v2, "MemFree"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 464
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    long-to-double v5, v5

    iput-wide v5, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memFree:D

    .line 467
    :cond_3
    const-string v2, "MemAvailable"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 468
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    long-to-double v1, v1

    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 479
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :catch_0
    move-exception v0

    .line 475
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method public static initialize()V
    .locals 2

    .line 301
    :try_start_0
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-virtual {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->OnInitialize()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 305
    const-string v1, "Failed to initialize GAHealth! Performance tracking will not be available."

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 306
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static onSessionStart()V
    .locals 2

    .line 314
    :try_start_0
    sget-object v0, Lcom/gameanalytics/sdk/health/GAHealth;->instance:Lcom/gameanalytics/sdk/health/GAHealth;

    invoke-virtual {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->OnSessionStart()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 318
    const-string v1, "Failed to initialize GAHealth! Performance tracking will not be available."

    invoke-static {v1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 319
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public AvailableMemory()D
    .locals 2

    .line 234
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    return-wide v0
.end method

.method public FreeMemory()D
    .locals 2

    .line 239
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memFree:D

    return-wide v0
.end method

.method public final GetAppMemoryPercentage()[J
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appMemoryReadings:[J

    return-object v0
.end method

.method public GetAppMemoryUsage()D
    .locals 5

    .line 428
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 429
    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-double v0, v1

    .line 430
    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToMB(D)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public GetAppUptime()J
    .locals 4

    .line 534
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 538
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/Process;->getStartUptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    .line 566
    :cond_0
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    return-wide v0
.end method

.method public GetCpuName()Ljava/lang/String;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuName:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetStringParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final GetFpsData()[J
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    return-object v0
.end method

.method public GetGpuName()Ljava/lang/String;
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuModel:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetStringParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public GetHardware()Ljava/lang/String;
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->hardware:Ljava/lang/String;

    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetStringParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public GetResolution()Ljava/lang/String;
    .locals 3

    .line 275
    iget v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenHeight:I

    if-lez v0, :cond_0

    if-lez v0, :cond_0

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 278
    iget v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->screenHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 282
    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public final GetSysMemoryPercentage()[J
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->sysMemoryReadings:[J

    return-object v0
.end method

.method public GetSystemMemoryUsage()D
    .locals 4

    .line 440
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 441
    iget-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 443
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v0, v0

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToMB(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    .line 444
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    long-to-double v0, v0

    invoke-static {v0, v1}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToMB(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    .line 445
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    iget-boolean v0, v0, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    iput-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->isLowMemory:Z

    .line 447
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    iget-wide v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public IsLowMemory()Z
    .locals 1

    .line 249
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->isLowMemory:Z

    return v0
.end method

.method public IsPerformanceEventEnabled()Z
    .locals 1

    .line 421
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryHistograms:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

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

.method public MaxAppMemoryUsage()D
    .locals 2

    .line 259
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxAppMemoryReading:D

    return-wide v0
.end method

.method public MaxSysMemoryUsage()D
    .locals 2

    .line 254
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxSysMemoryReading:D

    return-wide v0
.end method

.method public NumCpuCores()I
    .locals 1

    .line 244
    iget v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->numCores:I

    return v0
.end method

.method public OnInitialize()V
    .locals 4

    .line 325
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->wasInitialized:Z

    if-eqz v0, :cond_0

    return-void

    .line 330
    :cond_0
    sget-boolean v0, Lcom/gameanalytics/sdk/events/GAEvents;->isSdkInitEventEnabled:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 332
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetAppUptime()J

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Calculated application boot time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appUptime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->d(Ljava/lang/String;)V

    .line 336
    :cond_1
    invoke-direct {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->ReadDeviceResolution()V

    .line 338
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableHardwareTracking:Z

    if-eqz v0, :cond_2

    .line 340
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->ReadHardwareInfo()V

    .line 343
    :cond_2
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableStorageTracking:Z

    if-eqz v0, :cond_3

    .line 345
    invoke-direct {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetTotalDeviceStorage()V

    .line 348
    :cond_3
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryHistograms:Z

    if-eqz v0, :cond_4

    .line 350
    new-instance v0, Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;

    invoke-direct {v0, p0, p0}, Lcom/gameanalytics/sdk/health/GAHealth$MemorySampleTask;-><init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V

    const-wide/16 v1, 0x1388

    invoke-static {v1, v2, v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->queueTimedTask(JLcom/gameanalytics/sdk/threading/IBlock;)V

    .line 353
    :cond_4
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

    if-eqz v0, :cond_6

    .line 355
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->customFPSTracker:Lcom/gameanalytics/sdk/health/IFpsTracker;

    if-eqz v0, :cond_5

    .line 357
    new-instance v0, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;

    invoke-direct {v0, p0, p0}, Lcom/gameanalytics/sdk/health/GAHealth$FPSSampleTask;-><init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V

    const-wide/16 v1, 0x3e8

    invoke-static {v1, v2, v0}, Lcom/gameanalytics/sdk/threading/GAThreading;->queueTimedTask(JLcom/gameanalytics/sdk/threading/IBlock;)V

    goto :goto_0

    .line 359
    :cond_5
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->useExternalFPSData:Z

    if-nez v0, :cond_6

    .line 361
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    new-instance v1, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;

    invoke-direct {v1, p0, p0}, Lcom/gameanalytics/sdk/health/GAHealth$FrameCallback;-><init>(Lcom/gameanalytics/sdk/health/GAHealth;Lcom/gameanalytics/sdk/health/GAHealth;)V

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_6
    :goto_0
    const/4 v0, 0x1

    .line 365
    iput-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->wasInitialized:Z

    return-void
.end method

.method public OnSessionStart()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 370
    :goto_0
    iget-object v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    array-length v3, v2

    const-wide/16 v4, 0x0

    if-ge v1, v3, :cond_0

    .line 371
    aput-wide v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 373
    :goto_1
    iget-object v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appMemoryReadings:[J

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 374
    aput-wide v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v0

    .line 376
    :goto_2
    iget-object v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->sysMemoryReadings:[J

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 377
    aput-wide v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0x0

    .line 379
    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxSysMemoryReading:D

    iput-wide v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxAppMemoryReading:D

    .line 381
    iput-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->isLowMemory:Z

    return-void
.end method

.method public ReadHardwareInfo()V
    .locals 10

    .line 652
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/proc/cpuinfo"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 654
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    .line 655
    iget-object v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuName:Ljava/lang/String;

    if-nez v4, :cond_1

    const-string v4, "Processor"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 656
    const-string v3, "\\s+"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuName:Ljava/lang/String;

    goto :goto_0

    .line 660
    :cond_1
    iget-object v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->hardware:Ljava/lang/String;

    if-nez v4, :cond_2

    const-string v4, "Hardware"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 661
    const-string v3, "\\s+"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->hardware:Ljava/lang/String;

    goto :goto_0

    .line 665
    :cond_2
    const-string v2, "processor"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 666
    iget v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->numCores:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->numCores:I

    goto :goto_0

    :cond_3
    const-wide/16 v0, 0x0

    .line 685
    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v4, 0x0

    move v5, v4

    .line 709
    :goto_1
    :try_start_1
    iget v6, p0, Lcom/gameanalytics/sdk/health/GAHealth;->numCores:I

    if-ge v5, v6, :cond_4

    .line 710
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/FileReader;

    const-string v8, "/sys/devices/system/cpu/cpu%d/cpufreq/scaling_cur_freq"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 711
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 712
    iget-wide v8, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J

    add-long/2addr v8, v6

    iput-wide v8, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 715
    :cond_4
    iget-wide v7, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J

    cmp-long v0, v7, v0

    if-lez v0, :cond_5

    int-to-long v0, v6

    .line 716
    div-long/2addr v7, v0

    iput-wide v7, p0, Lcom/gameanalytics/sdk/health/GAHealth;->cpuLoad:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 720
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 727
    :cond_5
    :goto_2
    :try_start_3
    invoke-static {}, Lcom/gameanalytics/sdk/GAPlatform;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 729
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "top"

    aput-object v6, v5, v4

    const-string v4, "-n"

    aput-object v4, v5, v3

    const-string v4, "1"

    aput-object v4, v5, v2

    invoke-direct {v1, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 730
    invoke-virtual {v1, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 731
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 734
    monitor-enter v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 736
    :try_start_4
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v3, v4, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    .line 740
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 742
    :try_start_5
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 744
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 746
    :cond_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 748
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 749
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 753
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x9

    aget-object v0, v0, v1

    .line 754
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appCpuUsage:J
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    .line 740
    :goto_3
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 766
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4

    :catch_0
    move-exception v0

    .line 762
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 770
    :cond_7
    :goto_4
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/misc/mali0/device/utilization"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 772
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 773
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuLoad:J

    goto :goto_5

    .line 775
    :cond_8
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/kgsl/kgsl-3d0/gpu_busy_percentage"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 777
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x25

    const/16 v2, 0x20

    .line 778
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuLoad:J

    .line 780
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/class/kgsl/kgsl-3d0/max_gpuclk"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 781
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuClockMhz:J

    .line 783
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/class/kgsl/kgsl-3d0/gpu_model"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->gpuModel:Ljava/lang/String;
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    .line 792
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5

    :catch_1
    move-exception v0

    .line 788
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_9
    :goto_5
    return-void
.end method

.method public SampleMemoryUsage()Z
    .locals 8

    .line 500
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryTracking:Z

    if-eqz v0, :cond_2

    .line 502
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetAppMemoryUsage()D

    move-result-wide v0

    .line 503
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/health/GAHealth;->GetSystemMemoryUsage()D

    move-result-wide v2

    .line 505
    iget-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxAppMemoryReading:D

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxAppMemoryReading:D

    .line 506
    iget-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxSysMemoryReading:D

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->maxSysMemoryReading:D

    .line 508
    iget-boolean v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryHistograms:Z

    if-eqz v4, :cond_1

    .line 510
    iget-object v4, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memInfo:Landroid/app/ActivityManager$MemoryInfo;

    iget-wide v4, v4, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->ConvertBytesToMB(D)D

    move-result-wide v4

    div-double/2addr v0, v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v6

    double-to-int v0, v0

    div-double/2addr v2, v4

    mul-double/2addr v2, v6

    double-to-int v1, v2

    .line 515
    invoke-static {v0}, Lcom/gameanalytics/sdk/health/GAHealth;->IsValidPercent(I)Z

    move-result v2

    const-wide/16 v3, 0x1

    if-eqz v2, :cond_0

    .line 516
    iget-object v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->appMemoryReadings:[J

    aget-wide v5, v2, v0

    add-long/2addr v5, v3

    aput-wide v5, v2, v0

    .line 518
    :cond_0
    invoke-static {v1}, Lcom/gameanalytics/sdk/health/GAHealth;->IsValidPercent(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 519
    iget-object v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->sysMemoryReadings:[J

    aget-wide v5, v0, v1

    add-long/2addr v5, v3

    aput-wide v5, v0, v1

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public SetCustomFPSTracker(Lcom/gameanalytics/sdk/health/IFpsTracker;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 388
    iput-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

    .line 389
    iput-object p1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->customFPSTracker:Lcom/gameanalytics/sdk/health/IFpsTracker;

    :cond_0
    return-void
.end method

.method public SetExternalFPSData([J)V
    .locals 4

    .line 395
    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableFPSTracking:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->useExternalFPSData:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 400
    :cond_0
    array-length v0, p1

    iget-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    array-length v1, v1

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    .line 402
    :goto_0
    iget-object v1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->fpsTable:[J

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 403
    aget-wide v2, p1, v0

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public TotalMemory()D
    .locals 2

    .line 229
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    return-wide v0
.end method

.method public UsedSysMemory()D
    .locals 4

    .line 529
    iget-wide v0, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memTotal:D

    iget-wide v2, p0, Lcom/gameanalytics/sdk/health/GAHealth;->memAvailable:D

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public enableMemorySampling(Z)V
    .locals 0

    .line 485
    iput-boolean p1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryHistograms:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 489
    iput-boolean p1, p0, Lcom/gameanalytics/sdk/health/GAHealth;->enableMemoryTracking:Z

    :cond_0
    return-void
.end method
