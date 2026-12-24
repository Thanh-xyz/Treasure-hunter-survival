.class public final Lcom/unity3d/player/p;
.super Lcom/unity3d/player/a/u;
.source "SourceFile"


# instance fields
.field public d:Landroid/window/OnBackInvokedCallback;

.field public final e:Landroid/window/OnBackInvokedDispatcher;

.field public final f:I


# direct methods
.method public constructor <init>(Landroid/window/OnBackInvokedDispatcher;ILjava/lang/Runnable;)V
    .locals 0

    .line 19
    invoke-direct {p0, p3}, Lcom/unity3d/player/a/u;-><init>(Ljava/lang/Runnable;)V

    const/4 p3, 0x0

    .line 13
    iput-object p3, p0, Lcom/unity3d/player/p;->d:Landroid/window/OnBackInvokedCallback;

    .line 20
    iput p2, p0, Lcom/unity3d/player/p;->f:I

    .line 21
    iput-object p1, p0, Lcom/unity3d/player/p;->e:Landroid/window/OnBackInvokedDispatcher;

    return-void
.end method

.method public static a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/a/u;
    .locals 1

    .line 27
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_0

    instance-of v0, p0, Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 35
    :cond_0
    invoke-static {p0}, Lcom/unity3d/player/a/c;->a(Ljava/lang/Object;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    .line 36
    new-instance v0, Lcom/unity3d/player/p;

    invoke-direct {v0, p0, p1, p2}, Lcom/unity3d/player/p;-><init>(Landroid/window/OnBackInvokedDispatcher;ILjava/lang/Runnable;)V

    goto :goto_0

    .line 40
    :cond_1
    new-instance v0, Lcom/unity3d/player/a/u;

    invoke-direct {v0, p2}, Lcom/unity3d/player/a/u;-><init>(Ljava/lang/Runnable;)V

    .line 48
    :goto_0
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->registerOnBackPressedCallback()V

    return-object v0
.end method


# virtual methods
.method public registerOnBackPressedCallback()V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-super {p0}, Lcom/unity3d/player/a/u;->registerOnBackPressedCallback()V

    .line 60
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_1

    .line 62
    iget-object v0, p0, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    invoke-static {v0}, Lcom/unity3d/player/a/c;->a(Lcom/unity3d/player/a/t;)Landroid/window/OnBackInvokedCallback;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/p;->d:Landroid/window/OnBackInvokedCallback;

    .line 63
    iget-object v1, p0, Lcom/unity3d/player/p;->e:Landroid/window/OnBackInvokedDispatcher;

    iget v2, p0, Lcom/unity3d/player/p;->f:I

    invoke-static {v1, v2, v0}, Lcom/unity3d/player/a/c;->a(Landroid/window/OnBackInvokedDispatcher;ILandroid/window/OnBackInvokedCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public unregisterOnBackPressedCallback()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    if-eqz v0, :cond_1

    .line 73
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/unity3d/player/p;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/unity3d/player/p;->d:Landroid/window/OnBackInvokedCallback;

    invoke-static {v0, v1}, Lcom/unity3d/player/a/c;->a(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/unity3d/player/p;->d:Landroid/window/OnBackInvokedCallback;

    .line 78
    :cond_0
    invoke-super {p0}, Lcom/unity3d/player/a/u;->unregisterOnBackPressedCallback()V

    :cond_1
    return-void
.end method
