.class public final synthetic Lcom/unity3d/player/u$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/u;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/u;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/u$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/u;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/unity3d/player/u$$ExternalSyntheticLambda0;->f$0:Lcom/unity3d/player/u;

    invoke-virtual {v0, p1, p2, p3}, Lcom/unity3d/player/u;->a(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
