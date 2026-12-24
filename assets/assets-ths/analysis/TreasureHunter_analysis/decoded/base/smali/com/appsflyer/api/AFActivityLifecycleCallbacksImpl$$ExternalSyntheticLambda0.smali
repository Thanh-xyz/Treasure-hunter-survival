.class public final synthetic Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl$$ExternalSyntheticLambda0;->f$0:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl$$ExternalSyntheticLambda0;->f$0:Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;

    invoke-static {v0}, Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;->onActivityPaused$lambda$2(Lcom/appsflyer/api/AFActivityLifecycleCallbacksImpl;)V

    return-void
.end method
