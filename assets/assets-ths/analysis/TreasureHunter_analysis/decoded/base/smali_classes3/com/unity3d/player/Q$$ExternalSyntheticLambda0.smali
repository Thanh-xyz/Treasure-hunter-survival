.class public final synthetic Lcom/unity3d/player/Q$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/Q;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/Q;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/Q$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/Q;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/Q$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/Q;

    invoke-virtual {v0, p1, p2}, Lcom/unity3d/player/Q;->a(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
