.class Lcom/unity3d/player/UnityFoldingFeaturesWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;


# instance fields
.field private m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;


# direct methods
.method private constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    .line 15
    sget-object v0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    if-nez v0, :cond_0

    .line 21
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "com.unity3d.player.FoldingFeaturesWrapper"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 22
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/unity3d/player/IFoldingFeaturesWrapper;

    iput-object p1, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "UnityFoldingFeaturesWrapper should be created only once. Use getInstance() instead."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static declared-synchronized getInstance()Lcom/unity3d/player/UnityFoldingFeaturesWrapper;
    .locals 4

    const-class v0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    monitor-enter v0

    .line 32
    :goto_0
    :try_start_0
    sget-object v1, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 36
    :try_start_1
    const-class v1, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 40
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/unity3d/player/a/q;->Log(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    monitor-exit v0

    return-object v1

    .line 45
    :cond_1
    :try_start_3
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "UnityFoldingFeaturesWrapper is not yet initialized."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method public static declared-synchronized init(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/UnityFoldingFeaturesWrapper;
    .locals 2

    const-class v0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    if-nez v1, :cond_0

    .line 55
    new-instance v1, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    invoke-direct {v1, p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    sput-object v1, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    .line 56
    const-class p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 57
    sget-object p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->s_UnityFoldingFeaturesWrapper:Lcom/unity3d/player/UnityFoldingFeaturesWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 53
    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "UnityFoldingFeaturesWrapper.init() should be called only once. Use getInstance() instead."

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public currentFoldingFeaturesJson()Ljava/lang/String;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->windowManagerApiMissing()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "{\"m_FoldingFeatures\":[]}"

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    invoke-interface {v0}, Lcom/unity3d/player/IFoldingFeaturesWrapper;->currentFoldingFeaturesJson()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onStart(Landroid/app/Activity;)V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->windowManagerApiMissing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    invoke-interface {v0, p1}, Lcom/unity3d/player/IFoldingFeaturesWrapper;->onStart(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->windowManagerApiMissing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    invoke-interface {v0}, Lcom/unity3d/player/IFoldingFeaturesWrapper;->onStop()V

    :cond_0
    return-void
.end method

.method public registerFoldingFeaturesUpdatedListener(Lcom/unity3d/player/IFoldingFeaturesUpdatedCallback;)V
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->windowManagerApiMissing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    invoke-interface {v0, p1}, Lcom/unity3d/player/IFoldingFeaturesWrapper;->registerFoldingFeaturesUpdatedListener(Lcom/unity3d/player/IFoldingFeaturesUpdatedCallback;)V

    :cond_0
    return-void
.end method

.method public windowManagerApiMissing()Z
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/unity3d/player/UnityFoldingFeaturesWrapper;->m_FoldingFeaturesWrapper:Lcom/unity3d/player/IFoldingFeaturesWrapper;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
