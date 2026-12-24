.class public final Lcom/unity3d/player/y;
.super Landroid/widget/EditText;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/u;

.field public final synthetic b:Lcom/unity3d/player/z;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/z;Landroid/content/Context;Lcom/unity3d/player/u;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/unity3d/player/y;->b:Lcom/unity3d/player/z;

    iput-object p3, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/u;

    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 337
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_0

    .line 338
    iget-object p1, p0, Lcom/unity3d/player/y;->b:Lcom/unity3d/player/z;

    iget-object p1, p1, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    .line 238
    iget-object p1, p1, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    if-eqz p1, :cond_0

    .line 48
    iget-object p1, p1, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    if-eqz p1, :cond_0

    .line 74
    iget-object p1, p1, Lcom/unity3d/player/a/t;->a:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 75
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return v1

    :cond_1
    const/16 v0, 0x54

    if-ne p1, v0, :cond_2

    return v1

    :cond_2
    const/16 v0, 0x42

    if-ne p1, v0, :cond_3

    .line 345
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    .line 346
    invoke-virtual {p0}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    const/high16 v2, 0x20000

    and-int/2addr v0, v2

    if-nez v0, :cond_3

    .line 348
    iget-object p1, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/u;

    const/4 p2, 0x0

    .line 219
    invoke-virtual {p1}, Lcom/unity3d/player/u;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/unity3d/player/u;->a(Ljava/lang/String;Z)V

    return v1

    :cond_3
    const/16 v0, 0x6f

    if-ne p1, v0, :cond_4

    .line 352
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    .line 354
    iget-object p1, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/u;

    .line 219
    invoke-virtual {p1}, Lcom/unity3d/player/u;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/unity3d/player/u;->a(Ljava/lang/String;Z)V

    return v1

    .line 358
    :cond_4
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onSelectionChanged(II)V
    .locals 1

    .line 381
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onSelectionChanged(II)V

    .line 382
    iget-object v0, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/u;

    sub-int/2addr p2, p1

    .line 239
    iget-object v0, v0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputSelection(II)V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    .line 364
    invoke-super {p0, p1}, Landroid/widget/EditText;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 373
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 374
    iget-object p1, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/u;

    invoke-virtual {p1}, Lcom/unity3d/player/u;->c()V

    :cond_0
    return-void
.end method
