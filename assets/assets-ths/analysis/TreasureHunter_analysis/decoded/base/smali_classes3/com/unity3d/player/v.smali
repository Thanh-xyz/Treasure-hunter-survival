.class public final Lcom/unity3d/player/v;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public c:Lcom/unity3d/player/a/B;

.field public d:Lcom/unity3d/player/z;

.field public e:Lcom/unity3d/player/a/u;

.field public f:Landroid/view/View$OnLayoutChangeListener;

.field public g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 1

    .line 138
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 130
    iput-object v0, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    .line 131
    iput-object v0, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    .line 132
    iput-object v0, p0, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    const/4 v0, 0x0

    .line 134
    iput v0, p0, Lcom/unity3d/player/v;->g:I

    .line 139
    iput-object p1, p0, Lcom/unity3d/player/v;->a:Landroid/content/Context;

    .line 140
    iput-object p2, p0, Lcom/unity3d/player/v;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    return-void
.end method


# virtual methods
.method public final synthetic a()V
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    invoke-virtual {v0}, Lcom/unity3d/player/u;->b()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/unity3d/player/u;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public final a(Lcom/unity3d/player/v;)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 145
    iget v1, p1, Lcom/unity3d/player/v;->g:I

    if-ne v1, v0, :cond_0

    return-void

    .line 149
    :cond_0
    iput v0, p1, Lcom/unity3d/player/v;->g:I

    .line 152
    iget-object p1, p1, Lcom/unity3d/player/v;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputFieldHeight(I)V

    return-void
.end method

.method public final synthetic a(Lcom/unity3d/player/v;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 174
    iget-object p2, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    new-instance p3, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1}, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/player/v;Lcom/unity3d/player/v;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a(Lcom/unity3d/player/z;ZZ)V
    .locals 2

    .line 157
    iput-object p1, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    .line 158
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x1

    .line 160
    invoke-virtual {p1, v0}, Landroid/view/Window;->requestFeature(I)Z

    .line 161
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x50

    .line 162
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v1, 0x0

    .line 163
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 164
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 165
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 169
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 170
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 171
    iget-object v0, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    .line 128
    iget-object v0, v0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    .line 171
    invoke-virtual {p0, v0}, Lcom/unity3d/player/v;->createSoftInputView(Landroid/widget/EditText;)Lcom/unity3d/player/a/B;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    .line 173
    new-instance v0, Lcom/unity3d/player/v$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p0}, Lcom/unity3d/player/v$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/v;Lcom/unity3d/player/v;)V

    iput-object v0, p0, Lcom/unity3d/player/v;->f:Landroid/view/View$OnLayoutChangeListener;

    .line 175
    iget-object v1, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    const/4 v0, -0x1

    const/4 v1, -0x2

    .line 177
    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    const/4 v0, 0x2

    .line 180
    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    if-nez p3, :cond_0

    const/16 p3, 0x20

    .line 184
    invoke-virtual {p1, p3}, Landroid/view/Window;->addFlags(I)V

    const/high16 p3, 0x40000

    .line 185
    invoke-virtual {p1, p3}, Landroid/view/Window;->addFlags(I)V

    .line 204
    :cond_0
    invoke-virtual {p0, p2}, Lcom/unity3d/player/v;->a(Z)V

    .line 206
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 208
    new-instance p1, Lcom/unity3d/player/v$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/unity3d/player/v$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/player/v;)V

    const p2, 0xf4240

    .line 210
    invoke-static {p0, p2, p1}, Lcom/unity3d/player/p;->a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/a/u;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    return-void
.end method

.method public final a(Z)V
    .locals 5

    .line 225
    iget-object v0, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 56
    iget-object p1, v0, Lcom/unity3d/player/a/B;->b:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x1

    .line 57
    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 58
    iget-object v3, v0, Lcom/unity3d/player/a/B;->b:Landroid/widget/EditText;

    invoke-virtual {v3, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    iget-object p1, v0, Lcom/unity3d/player/a/B;->a:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 60
    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 61
    iget-object v2, v0, Lcom/unity3d/player/a/B;->a:Landroid/widget/Button;

    invoke-virtual {v2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    iget-object p1, v0, Lcom/unity3d/player/a/B;->e:Landroid/graphics/Rect;

    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, v2, v3, v4, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 67
    iget-object p1, v0, Lcom/unity3d/player/a/B;->b:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 74
    iget-object p1, v0, Lcom/unity3d/player/a/B;->d:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 75
    iget-object p1, v0, Lcom/unity3d/player/a/B;->b:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    .line 76
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 77
    iget-object v2, v0, Lcom/unity3d/player/a/B;->b:Landroid/widget/EditText;

    invoke-virtual {v2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object p1, v0, Lcom/unity3d/player/a/B;->a:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 79
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 80
    iget-object v1, v0, Lcom/unity3d/player/a/B;->a:Landroid/widget/Button;

    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 86
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public createSoftInputView(Landroid/widget/EditText;)Lcom/unity3d/player/a/B;
    .locals 2

    .line 274
    new-instance v0, Lcom/unity3d/player/a/B;

    iget-object v1, p0, Lcom/unity3d/player/v;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/unity3d/player/a/B;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    .line 91
    iget-object p1, v0, Lcom/unity3d/player/a/B;->a:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-object v0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    .line 185
    iget-boolean v0, v0, Lcom/unity3d/player/u;->e:Z

    if-nez v0, :cond_1

    .line 266
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    .line 190
    iget-boolean v0, v0, Lcom/unity3d/player/u;->d:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    .line 269
    :cond_1
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final onBackPressed()V
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, v0, Lcom/unity3d/player/a/u;->a:Lcom/unity3d/player/a/t;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, v0, Lcom/unity3d/player/a/t;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 75
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 231
    iget-object p1, p0, Lcom/unity3d/player/v;->d:Lcom/unity3d/player/z;

    invoke-virtual {p1}, Lcom/unity3d/player/u;->b()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/unity3d/player/u;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public final onStop()V
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/unity3d/player/v;->f:Landroid/view/View$OnLayoutChangeListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/unity3d/player/v;->c:Lcom/unity3d/player/a/B;

    if-eqz v2, :cond_0

    .line 250
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 251
    iput-object v1, p0, Lcom/unity3d/player/v;->f:Landroid/view/View$OnLayoutChangeListener;

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    if-eqz v0, :cond_1

    .line 65
    invoke-virtual {v0}, Lcom/unity3d/player/a/u;->unregisterOnBackPressedCallback()V

    .line 257
    iput-object v1, p0, Lcom/unity3d/player/v;->e:Lcom/unity3d/player/a/u;

    .line 259
    :cond_1
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method
