.class public final Lcom/unity3d/player/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lcom/unity3d/player/IAssetPackManagerConfirmationDialogCallback;

.field public final b:Z


# direct methods
.method public constructor <init>(Lcom/unity3d/player/IAssetPackManagerConfirmationDialogCallback;Z)V
    .locals 0

    .line 450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 451
    iput-object p1, p0, Lcom/unity3d/player/a;->a:Lcom/unity3d/player/IAssetPackManagerConfirmationDialogCallback;

    .line 452
    iput-boolean p2, p0, Lcom/unity3d/player/a;->b:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 458
    iget-object v0, p0, Lcom/unity3d/player/a;->a:Lcom/unity3d/player/IAssetPackManagerConfirmationDialogCallback;

    iget-boolean v1, p0, Lcom/unity3d/player/a;->b:Z

    invoke-interface {v0, v1}, Lcom/unity3d/player/IAssetPackManagerConfirmationDialogCallback;->onConfirmationDialogResult(Z)V

    return-void
.end method
