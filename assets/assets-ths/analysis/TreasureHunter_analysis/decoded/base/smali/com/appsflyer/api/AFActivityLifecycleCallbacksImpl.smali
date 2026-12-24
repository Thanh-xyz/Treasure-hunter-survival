.class public final Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;
.super Ljava/lang/Object;
.source "AFActivityLifecycleCallbacksImpl.kt"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAFActivityLifecycleCallbacksImpl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AFActivityLifecycleCallbacksImpl.kt\ncom/appsflyer/api/AFActivityLifecycleCallbacksImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,66:1\n1#2:67\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u001a\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0018\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u0013H\u0016J\u0010\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;",
        "Landroid/app/Application$ActivityLifecycleCallbacks;",
        "androidLifecycleListener",
        "Lcom/appsflyer/api/AndroidLifecycleListener;",
        "(Lcom/appsflyer/api/AndroidLifecycleListener;)V",
        "backgroundCheckRunnable",
        "Ljava/lang/Runnable;",
        "backgroundHandler",
        "Landroid/os/Handler;",
        "checkBackgroundDelay",
        "",
        "isInForeground",
        "",
        "isPaused",
        "onActivityCreated",
        "",
        "activity",
        "Landroid/app/Activity;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onActivityDestroyed",
        "onActivityPaused",
        "onActivityResumed",
        "onActivitySaveInstanceState",
        "outState",
        "onActivityStarted",
        "onActivityStopped",
        "purchase_prodRelease"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final androidLifecycleListener:Lcom/appsflyer/api/AndroidLifecycleListener;

.field private backgroundCheckRunnable:Ljava/lang/Runnable;

.field private final backgroundHandler:Landroid/os/Handler;

.field private checkBackgroundDelay:J

.field private isInForeground:Z

.field private isPaused:Z


# direct methods
.method public constructor <init>(Lcom/appsflyer/api/AndroidLifecycleListener;)V
    .locals 2

    const-string v0, "androidLifecycleListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->androidLifecycleListener:Lcom/appsflyer/api/AndroidLifecycleListener;

    const-wide/16 v0, 0x1f4

    .line 14
    iput-wide v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->checkBackgroundDelay:J

    .line 15
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method static final onActivityPaused$lambda$2(Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    iget-boolean v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isInForeground:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isPaused:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isInForeground:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    const-string p2, "activity"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    iget-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->androidLifecycleListener:Lcom/appsflyer/api/AndroidLifecycleListener;

    invoke-interface {p1}, Lcom/appsflyer/api/AndroidLifecycleListener;->onActivityOnCreate()V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isPaused:Z

    .line 44
    :try_start_0
    iget-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundCheckRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 47
    :cond_0
    new-instance p1, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl$$ExternalSyntheticLambda0;-><init>(Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;)V

    iput-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundCheckRunnable:Ljava/lang/Runnable;

    .line 54
    iget-object v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundHandler:Landroid/os/Handler;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-wide v1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->checkBackgroundDelay:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 56
    const-string v0, "Background task failed with a throwable: "

    invoke-static {v0, p1}, Lcom/appsflyer/AFLogger;->afErrorLog(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    iget-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundCheckRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 p1, 0x0

    .line 27
    iput-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->backgroundCheckRunnable:Ljava/lang/Runnable;

    .line 29
    iget-boolean p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isInForeground:Z

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 31
    :try_start_0
    iget-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->androidLifecycleListener:Lcom/appsflyer/api/AndroidLifecycleListener;

    invoke-interface {p1}, Lcom/appsflyer/api/AndroidLifecycleListener;->onActivityOnResume()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 33
    const-string v1, "Listener thrown an exception: "

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v1, p1, v0}, Lcom/appsflyer/AFLogger;->afErrorLog(Ljava/lang/String;Ljava/lang/Throwable;Z)V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isPaused:Z

    .line 37
    iput-boolean v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->isInForeground:Z

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "outState"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
