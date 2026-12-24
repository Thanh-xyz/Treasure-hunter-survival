.class public abstract Lcom/unity3d/player/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/UnityPlayer;

.field public final b:Landroid/view/Window;

.field public c:I


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    .line 60
    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/Q;->b:Landroid/view/Window;

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lcom/unity3d/player/Q;->c:I

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public final synthetic a(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 66
    invoke-virtual {p0, p1, p2}, Lcom/unity3d/player/Q;->handleOnApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method public abstract a(I)V
.end method

.method public b()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public b(I)V
    .locals 2

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setSystemBarsBehavior "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WindowSupport: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unity3d/player/a/q;->logVerbose(Ljava/lang/String;)V

    return-void
.end method

.method public abstract c()Landroid/graphics/Point;
.end method

.method public abstract c(I)V
.end method

.method public final d()V
    .locals 10

    const-string v0, "-force-requested-visible-insets="

    .line 65
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v1

    new-instance v2, Lcom/unity3d/player/Q$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/unity3d/player/Q$$ExternalSyntheticLambda0;-><init>(Lcom/unity3d/player/Q;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 76
    iget-object v1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "android.intent.extra.VR_LAUNCH"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v4, 0x0

    if-nez v1, :cond_b

    .line 88
    :try_start_0
    iget-object v1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v5, "unity"

    invoke-virtual {v1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v4

    :goto_1
    if-eqz v1, :cond_3

    .line 89
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 91
    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/16 v5, 0x20

    add-int/2addr v0, v5

    .line 92
    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    .line 94
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    .line 95
    :cond_2
    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v4

    :goto_2
    if-nez v0, :cond_4

    .line 100
    iget-object v0, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    const-string v1, "unity.requested-visible-insets"

    invoke-virtual {v0, v1, v4, v3}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_4
    if-nez v0, :cond_5

    .line 104
    const-string v0, "Failed to find unity.requested-visible-insets in AndroidManifest.xml, assuming all insets are hidden."

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logError(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 106
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 108
    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 109
    array-length v1, v0

    move v5, v3

    move v6, v5

    :goto_3
    if-ge v5, v1, :cond_c

    aget-object v7, v0, v5

    .line 111
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 112
    const-string v8, "statusBars"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 113
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->f()I

    move-result v7

    goto :goto_4

    .line 114
    :cond_6
    const-string v8, "navigationBars"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 115
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->e()I

    move-result v7

    goto :goto_4

    .line 116
    :cond_7
    const-string v8, "captionBar"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 117
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->a()I

    move-result v7

    goto :goto_4

    .line 118
    :cond_8
    const-string v8, "allBars"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 35
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->f()I

    move-result v6

    invoke-virtual {p0}, Lcom/unity3d/player/Q;->e()I

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p0}, Lcom/unity3d/player/Q;->a()I

    move-result v7

    :goto_4
    or-int/2addr v6, v7

    goto :goto_5

    .line 120
    :cond_9
    const-string v8, "none"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    move v6, v3

    goto :goto_5

    .line 124
    :cond_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "unity.requested-visible-insets in AndroidManifest.xml contains unknown value: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/unity3d/player/a/q;->logWarning(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :catch_0
    move-exception v0

    .line 133
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logError(Ljava/lang/String;)V

    :cond_b
    :goto_6
    move v6, v3

    .line 35
    :cond_c
    invoke-virtual {p0}, Lcom/unity3d/player/Q;->f()I

    move-result v0

    invoke-virtual {p0}, Lcom/unity3d/player/Q;->e()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/unity3d/player/Q;->a()I

    move-result v1

    or-int/2addr v0, v1

    not-int v1, v6

    and-int/2addr v0, v1

    .line 140
    invoke-virtual {p0, v6}, Lcom/unity3d/player/Q;->c(I)V

    .line 141
    invoke-virtual {p0, v0}, Lcom/unity3d/player/Q;->a(I)V

    .line 145
    const-string v0, "unity.system-bars-behavior in AndroidManifest.xml contains unknown value: "

    const/4 v1, 0x2

    .line 148
    :try_start_1
    iget-object v5, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    const-string v6, "unity.system-bars-behavior"

    invoke-virtual {v5, v6, v4, v3}, Lcom/unity3d/player/UnityPlayer;->getMetaDataValue(Ljava/lang/String;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v3, :cond_f

    .line 151
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 153
    const-string v5, "Default"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    goto :goto_9

    .line 155
    :cond_d
    const-string v2, "ShowTransientBarsBySwipe"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_7

    .line 159
    :cond_e
    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logWarning(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    move-object v4, v3

    goto :goto_8

    :cond_f
    :goto_7
    move v2, v1

    goto :goto_9

    :catch_2
    move-exception v0

    .line 165
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logError(Ljava/lang/String;)V

    move v2, v1

    move-object v3, v4

    :goto_9
    if-nez v3, :cond_10

    .line 169
    const-string v0, "Failed to find unity.system-bars-behavior in AndroidManifest.xml, assuming behavior is ShowTransientBarsBySwipe"

    invoke-static {v0}, Lcom/unity3d/player/a/q;->logError(Ljava/lang/String;)V

    .line 171
    :cond_10
    invoke-virtual {p0, v2}, Lcom/unity3d/player/Q;->b(I)V

    .line 71
    iget-object v0, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/player/DisplayCutoutSupport;->setLayoutCutoutMode(Landroid/app/Activity;)V

    return-void
.end method

.method public abstract e()I
.end method

.method public abstract f()I
.end method

.method public getFrameLayout()Landroid/widget/FrameLayout;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getParent()Lcom/unity3d/player/UnityPlayer;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    return-object v0
.end method

.method public getRequestedVisibleInsets()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/unity3d/player/Q;->c:I

    return v0
.end method

.method public getWindow()Landroid/view/Window;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/unity3d/player/Q;->b:Landroid/view/Window;

    return-object v0
.end method

.method public handleOnApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 30
    iget-object p1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->dispatchOnApplyWindowInsets(Landroid/view/WindowInsets;)V

    return-object p2
.end method
