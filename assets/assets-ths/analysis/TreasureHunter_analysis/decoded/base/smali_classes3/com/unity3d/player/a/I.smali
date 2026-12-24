.class public final Lcom/unity3d/player/a/I;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static f:Z = false


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/unity3d/player/a/I;->a:Z

    .line 23
    iput-boolean v0, p0, Lcom/unity3d/player/a/I;->b:Z

    const/4 v1, 0x1

    .line 24
    iput-boolean v1, p0, Lcom/unity3d/player/a/I;->c:Z

    .line 25
    iput-boolean v0, p0, Lcom/unity3d/player/a/I;->d:Z

    .line 28
    iput-boolean v0, p0, Lcom/unity3d/player/a/I;->e:Z

    return-void
.end method
