.class public final Lcom/unity3d/player/a/y;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public a:Landroid/graphics/Bitmap;

.field public final synthetic b:Lcom/unity3d/player/a/z;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/a/z;Landroid/content/Context;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/unity3d/player/a/y;->b:Lcom/unity3d/player/a/z;

    .line 48
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final synthetic a()V
    .locals 5

    .line 66
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v1, -0x1000000

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 67
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/a/y;->a:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 68
    new-instance v2, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final a(Landroid/view/SurfaceView;)V
    .locals 6

    .line 55
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/a/y;->a:Landroid/graphics/Bitmap;

    .line 57
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "PlaceHolderView"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 59
    new-instance v1, Ljava/util/concurrent/Semaphore;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 60
    iget-object v2, p0, Lcom/unity3d/player/a/y;->a:Landroid/graphics/Bitmap;

    new-instance v3, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/a/y;Ljava/util/concurrent/Semaphore;)V

    new-instance v4, Landroid/os/Handler;

    .line 71
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 60
    invoke-static {p1, v2, v3, v4}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V

    .line 75
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v2, v3, p1}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 77
    const-string p1, "Timeout while copying surface view."

    const/4 v1, 0x5

    invoke-static {v1, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x6

    invoke-static {v1, p1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    .line 84
    :cond_0
    :goto_0
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method public final synthetic a(Ljava/util/concurrent/Semaphore;I)V
    .locals 0

    .line 62
    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    if-nez p2, :cond_0

    .line 63
    iget-object p1, p0, Lcom/unity3d/player/a/y;->b:Lcom/unity3d/player/a/z;

    iget-object p1, p1, Lcom/unity3d/player/a/z;->a:Landroid/content/Context;

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_0

    .line 65
    check-cast p1, Landroid/app/Activity;

    new-instance p2, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/unity3d/player/a/y$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/a/y;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
