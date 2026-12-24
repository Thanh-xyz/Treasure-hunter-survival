.class public abstract Lcom/unity3d/player/a/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Z = false


# direct methods
.method public static Log(ILjava/lang/String;)V
    .locals 2

    .line 34
    sget-boolean v0, Lcom/unity3d/player/a/q;->a:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    const-string v1, "Unity"

    if-ne p0, v0, :cond_1

    .line 36
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v0, 0x5

    if-ne p0, v0, :cond_2

    .line 37
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static logDebug(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    .line 60
    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public static logError(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x6

    .line 45
    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public static logInfo(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x4

    .line 55
    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public static logVerbose(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    .line 65
    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public static logWarning(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x5

    .line 50
    invoke-static {v0, p0}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V

    return-void
.end method
