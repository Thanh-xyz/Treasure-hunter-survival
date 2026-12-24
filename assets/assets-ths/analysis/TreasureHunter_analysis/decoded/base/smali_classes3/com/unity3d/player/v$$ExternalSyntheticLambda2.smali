.class public final synthetic Lcom/unity3d/player/v$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/v;

.field public final synthetic f$1:Lcom/unity3d/player/v;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/v;Lcom/unity3d/player/v;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;->f$0:Lcom/unity3d/player/v;

    iput-object p2, p0, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;->f$1:Lcom/unity3d/player/v;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;->f$0:Lcom/unity3d/player/v;

    iget-object v1, p0, Lcom/unity3d/player/v$$ExternalSyntheticLambda2;->f$1:Lcom/unity3d/player/v;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/v;->a(Lcom/unity3d/player/v;)V

    return-void
.end method
