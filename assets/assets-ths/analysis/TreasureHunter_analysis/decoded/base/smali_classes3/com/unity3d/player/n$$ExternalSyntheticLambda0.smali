.class public final synthetic Lcom/unity3d/player/n$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/n;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/n;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/n$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/n;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/n$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/n;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/n;->a(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
