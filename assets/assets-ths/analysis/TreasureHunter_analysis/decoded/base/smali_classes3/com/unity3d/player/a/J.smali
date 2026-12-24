.class public final Lcom/unity3d/player/a/J;
.super Lcom/unity3d/player/Q;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Lcom/unity3d/player/Q;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    .line 20
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method public final a(I)V
    .locals 4

    .line 181
    iget v0, p0, Lcom/unity3d/player/Q;->c:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/unity3d/player/Q;->c:I

    .line 44
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x400

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    or-int/lit8 v1, v1, 0x4

    :cond_0
    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1

    or-int/lit8 v1, v1, 0x2

    :cond_1
    and-int/lit16 p1, v1, -0x701

    and-int/lit8 v2, v1, 0x4

    if-nez v2, :cond_3

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    and-int/lit16 p1, v1, -0x1701

    goto :goto_1

    :cond_3
    :goto_0
    or-int/lit16 p1, p1, 0x1000

    .line 80
    :goto_1
    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public final c()Landroid/graphics/Point;
    .locals 3

    .line 85
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getParent()Lcom/unity3d/player/UnityPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 86
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 87
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 88
    new-instance v0, Landroid/graphics/Point;

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {v0, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final c(I)V
    .locals 4

    .line 176
    iget v0, p0, Lcom/unity3d/player/Q;->c:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/unity3d/player/Q;->c:I

    .line 26
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 27
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_0

    .line 30
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x400

    invoke-virtual {v2, v3}, Landroid/view/Window;->clearFlags(I)V

    and-int/lit8 v1, v1, -0x5

    :cond_0
    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1

    and-int/lit8 v1, v1, -0x3

    :cond_1
    and-int/lit16 p1, v1, -0x701

    and-int/lit8 v2, v1, 0x4

    if-nez v2, :cond_3

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    and-int/lit16 p1, v1, -0x1701

    goto :goto_1

    :cond_3
    :goto_0
    or-int/lit16 p1, p1, 0x1000

    .line 80
    :goto_1
    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public final e()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public final f()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
