.class public final Lcom/unity3d/player/z;
.super Lcom/unity3d/player/u;
.source "SourceFile"


# instance fields
.field public h:Lcom/unity3d/player/v;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    .line 286
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/u;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public final a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 3

    .line 295
    new-instance v0, Lcom/unity3d/player/v;

    iget-object v1, p0, Lcom/unity3d/player/u;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/v;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    iput-object v0, p0, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    .line 296
    invoke-virtual {v0, p0, p9, p10}, Lcom/unity3d/player/v;->a(Lcom/unity3d/player/z;ZZ)V

    .line 297
    iget-object v0, p0, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    new-instance v1, Lcom/unity3d/player/z$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/unity3d/player/z$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/z;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 118
    iput-boolean p10, p0, Lcom/unity3d/player/u;->e:Z

    .line 119
    invoke-virtual/range {p0 .. p8}, Lcom/unity3d/player/u;->setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V

    move-object p1, p0

    .line 121
    invoke-virtual {p0, p9}, Lcom/unity3d/player/z;->setHideInputField(Z)V

    .line 128
    iget-object p2, p1, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    .line 301
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    .line 302
    iget-object p2, p1, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    new-instance p3, Lcom/unity3d/player/z$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/unity3d/player/z$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/z;)V

    invoke-virtual {p2, p3}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method public final b(Landroid/content/DialogInterface;)V
    .locals 0

    .line 133
    iget-object p1, p0, Lcom/unity3d/player/u;->f:Lcom/unity3d/player/a/w;

    if-eqz p1, :cond_0

    .line 134
    invoke-interface {p1}, Lcom/unity3d/player/a/w;->a()V

    :cond_0
    return-void
.end method

.method public createEditText(Lcom/unity3d/player/u;)Landroid/widget/EditText;
    .locals 2

    .line 328
    new-instance v0, Lcom/unity3d/player/y;

    iget-object v1, p0, Lcom/unity3d/player/u;->a:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1}, Lcom/unity3d/player/y;-><init>(Lcom/unity3d/player/z;Landroid/content/Context;Lcom/unity3d/player/u;)V

    return-object v0
.end method

.method public final hide()V
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public final setHideInputField(Z)V
    .locals 1

    .line 328
    iput-boolean p1, p0, Lcom/unity3d/player/u;->d:Z

    .line 321
    iget-object v0, p0, Lcom/unity3d/player/z;->h:Lcom/unity3d/player/v;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/v;->a(Z)V

    return-void
.end method
