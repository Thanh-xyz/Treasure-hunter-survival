.class public Lcom/gameanalytics/sdk/health/NativeFpsTracker;
.super Ljava/lang/Object;
.source "NativeFpsTracker.java"

# interfaces
.implements Lcom/gameanalytics/sdk/health/IFpsTracker;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native getFPSNative()F
.end method


# virtual methods
.method public getFPS()F
    .locals 1

    .line 15
    :try_start_0
    invoke-direct {p0}, Lcom/gameanalytics/sdk/health/NativeFpsTracker;->getFPSNative()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 19
    :catchall_0
    const-string v0, "Failed to find the native FPS tracker implementation!"

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method
