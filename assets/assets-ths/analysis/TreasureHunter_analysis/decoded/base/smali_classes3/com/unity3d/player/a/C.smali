.class public final Lcom/unity3d/player/a/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/a/o;


# instance fields
.field public a:Lcom/unity3d/player/a/x;

.field public b:Lcom/unity3d/player/ISoftInputListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final a(Lcom/unity3d/player/a/w;)V
    .locals 0

    return-void
.end method

.method public final a(Lcom/unity3d/player/a/x;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/unity3d/player/a/C;->a:Lcom/unity3d/player/a/x;

    return-void
.end method

.method public final a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 11

    .line 141
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    .line 143
    invoke-interface/range {v0 .. v10}, Lcom/unity3d/player/ISoftInputListener;->show(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V

    return-void

    :cond_0
    const/4 p1, 0x6

    .line 147
    const-string p2, "Soft input listener is not set, cannot setup soft input"

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final hide()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_1

    .line 47
    invoke-interface {v0}, Lcom/unity3d/player/ISoftInputListener;->hide()V

    .line 115
    iget-object v0, p0, Lcom/unity3d/player/a/C;->a:Lcom/unity3d/player/a/x;

    if-eqz v0, :cond_0

    .line 117
    invoke-interface {v0}, Lcom/unity3d/player/a/x;->a()V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x6

    .line 52
    const-string v1, "Soft input listener is not set, cannot hide soft input"

    invoke-static {v0, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final isConsumeOutsideTouchesEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final setCharacterLimit(I)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v0, p1}, Lcom/unity3d/player/ISoftInputListener;->setCharacterLimit(I)V

    return-void

    :cond_0
    const/4 p1, 0x6

    .line 81
    const-string v0, "Soft input listener is not set, cannot set soft input character limit"

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final setHideInputField(Z)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v0, p1}, Lcom/unity3d/player/ISoftInputListener;->setHideInputField(Z)V

    return-void

    :cond_0
    const/4 p1, 0x6

    .line 95
    const-string v0, "Soft input listener is not set, cannot set soft input field hidden"

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final setSelection(II)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_0

    .line 105
    invoke-interface {v0, p1, p2}, Lcom/unity3d/player/ISoftInputListener;->setSelection(II)V

    return-void

    :cond_0
    const/4 p1, 0x6

    .line 109
    const-string p2, "Soft input listener is not set, cannot set soft input selection"

    invoke-static {p1, p2}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/ISoftInputListener;

    if-eqz v0, :cond_0

    .line 62
    invoke-interface {v0, p1}, Lcom/unity3d/player/ISoftInputListener;->setText(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x6

    .line 66
    const-string v0, "Soft input listener is not set, cannot set soft input text"

    invoke-static {p1, v0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method
