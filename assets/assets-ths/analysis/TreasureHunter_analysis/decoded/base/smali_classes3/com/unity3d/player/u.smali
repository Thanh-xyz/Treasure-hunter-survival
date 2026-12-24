.class public abstract Lcom/unity3d/player/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Lcom/unity3d/player/a/o;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final c:Landroid/widget/EditText;

.field public d:Z

.field public e:Z

.field public f:Lcom/unity3d/player/a/w;

.field public g:Lcom/unity3d/player/a/x;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lcom/unity3d/player/u;->a:Landroid/content/Context;

    .line 109
    iput-object p2, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    .line 110
    invoke-virtual {p0, p0}, Lcom/unity3d/player/u;->createEditText(Lcom/unity3d/player/u;)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public synthetic a(Landroid/content/DialogInterface;)V
    .locals 0

    .line 297
    invoke-virtual {p0}, Lcom/unity3d/player/u;->invokeOnClose()V

    return-void
.end method

.method public final a(Lcom/unity3d/player/a/w;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/unity3d/player/u;->f:Lcom/unity3d/player/a/w;

    return-void
.end method

.method public final a(Lcom/unity3d/player/a/x;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/unity3d/player/u;->g:Lcom/unity3d/player/a/x;

    return-void
.end method

.method public a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 0

    .line 118
    iput-boolean p10, p0, Lcom/unity3d/player/u;->e:Z

    .line 119
    invoke-virtual/range {p0 .. p8}, Lcom/unity3d/player/u;->setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V

    move-object p1, p0

    .line 121
    invoke-virtual {p0, p9}, Lcom/unity3d/player/u;->setHideInputField(Z)V

    return-void
.end method

.method public final a(Ljava/lang/String;Z)V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/EditText;->setSelection(II)V

    .line 214
    iget-object v0, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    return-void
.end method

.method public final synthetic a(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    const/4 p3, 0x0

    if-ne p2, p1, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/unity3d/player/u;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/unity3d/player/u;->a(Ljava/lang/String;Z)V

    :cond_0
    return p3
.end method

.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    .line 196
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p1

    .line 197
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    sub-int/2addr v0, p1

    .line 239
    iget-object v1, p0, Lcom/unity3d/player/u;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v1, p1, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputSelection(II)V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 247
    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public final c()V
    .locals 3

    .line 231
    iget-object v0, p0, Lcom/unity3d/player/u;->a:Landroid/content/Context;

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 232
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method public abstract createEditText(Lcom/unity3d/player/u;)Landroid/widget/EditText;
.end method

.method public invokeOnClose()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/unity3d/player/u;->g:Lcom/unity3d/player/a/x;

    if-eqz v0, :cond_0

    .line 140
    invoke-interface {v0}, Lcom/unity3d/player/a/x;->a()V

    :cond_0
    return-void
.end method

.method public isConsumeOutsideTouchesEnabled()Z
    .locals 1

    .line 185
    iget-boolean v0, p0, Lcom/unity3d/player/u;->e:Z

    return v0
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public final setCharacterLimit(I)V
    .locals 3

    .line 311
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    .line 314
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/text/InputFilter;

    aput-object v2, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-void

    .line 316
    :cond_0
    new-array p1, v1, [Landroid/text/InputFilter;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    :cond_1
    return-void
.end method

.method public abstract setHideInputField(Z)V
.end method

.method public final setSelection(II)V
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr p2, p1

    if-lt v0, p2, :cond_0

    .line 323
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0, p1, p2}, Landroid/widget/EditText;->setSelection(II)V

    :cond_0
    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .locals 6

    .line 252
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 258
    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    .line 268
    :cond_1
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    .line 269
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    .line 273
    iget-object v2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 276
    :try_start_0
    iget-object v2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 277
    invoke-static {v2}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    .line 282
    :goto_0
    iget-object v2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 290
    :cond_3
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-interface {v2, v3, v4, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    :goto_1
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 300
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    goto :goto_2

    :cond_4
    move p1, v3

    :goto_2
    if-ltz v0, :cond_5

    if-ltz v1, :cond_5

    .line 303
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 304
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 305
    iget-object v1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0, p1}, Landroid/widget/EditText;->setSelection(II)V

    :cond_5
    :goto_3
    return-void

    :catchall_0
    move-exception p1

    .line 295
    iget-object v0, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 296
    throw p1
.end method

.method public setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V
    .locals 1

    .line 161
    iget-object p6, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    new-instance v0, Lcom/unity3d/player/u$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/unity3d/player/u$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/u;)V

    invoke-virtual {p6, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 166
    iget-object p6, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v0, -0x1

    invoke-virtual {p6, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 167
    iget-object p6, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/4 v0, 0x6

    invoke-virtual {p6, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 168
    iget-object p6, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p1, p7}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 170
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/high16 p6, 0x61000000

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 171
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    if-eqz p3, :cond_0

    const p3, 0x8000

    goto :goto_0

    :cond_0
    const/high16 p3, 0x80000

    :goto_0
    const/4 p6, 0x0

    if-eqz p4, :cond_1

    const/high16 p4, 0x20000

    goto :goto_1

    :cond_1
    move p4, p6

    :goto_1
    or-int/2addr p3, p4

    if-eqz p5, :cond_2

    const/16 p4, 0x80

    goto :goto_2

    :cond_2
    move p4, p6

    :goto_2
    or-int/2addr p3, p4

    if-ltz p2, :cond_6

    const/16 p4, 0xb

    if-le p2, p4, :cond_3

    goto :goto_4

    :cond_3
    const/16 p4, 0xc

    .line 27
    new-array p4, p4, [I

    fill-array-data p4, :array_0

    .line 85
    aget p2, p4, p2

    and-int/lit8 p4, p2, 0x2

    if-eqz p4, :cond_5

    if-eqz p5, :cond_4

    const/16 p3, 0x10

    goto :goto_3

    :cond_4
    move p3, p6

    :goto_3
    or-int/2addr p3, p2

    goto :goto_4

    :cond_5
    or-int/2addr p3, p2

    .line 171
    :cond_6
    :goto_4
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 172
    iget-object p1, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    const/high16 p2, 0x2000000

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    const/4 p1, 0x1

    if-lez p8, :cond_7

    .line 175
    iget-object p2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    new-instance p3, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {p3, p8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    new-array p4, p1, [Landroid/text/InputFilter;

    aput-object p3, p4, p6

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 177
    :cond_7
    iget-object p2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 178
    iget-object p2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSelection(I)V

    .line 180
    iget-object p2, p0, Lcom/unity3d/player/u;->c:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/view/View;->setClickable(Z)V

    return-void

    :array_0
    .array-data 4
        0x1
        0x4001
        0x3002
        0x11
        0x2
        0x3
        0x2061
        0x21
        0x1
        0x4021
        0x11
        0x2002
    .end array-data
.end method
