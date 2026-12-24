.class public final Lcom/unity3d/player/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public final a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

.field public final b:Lcom/unity3d/player/UnityPlayer;

.field public final c:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;[Ljava/lang/String;)V
    .locals 0

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/unity3d/player/g;->b:Lcom/unity3d/player/UnityPlayer;

    .line 273
    iput-object p2, p0, Lcom/unity3d/player/g;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    .line 274
    iput-object p3, p0, Lcom/unity3d/player/g;->c:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 18

    move-object/from16 v1, p0

    .line 280
    iget-object v0, v1, Lcom/unity3d/player/g;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 286
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/play/core/assetpacks/AssetPackStates;
    :try_end_0
    .catch Lcom/google/android/gms/tasks/RuntimeExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 322
    invoke-virtual {v0}, Lcom/google/android/play/core/assetpacks/AssetPackStates;->packStates()Ljava/util/Map;

    move-result-object v4

    .line 324
    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v5

    .line 325
    new-array v10, v5, [Ljava/lang/String;

    .line 326
    new-array v11, v5, [I

    .line 327
    new-array v12, v5, [I

    .line 329
    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/play/core/assetpacks/AssetPackState;

    .line 331
    invoke-virtual {v5}, Lcom/google/android/play/core/assetpacks/AssetPackState;->name()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v10, v3

    .line 332
    invoke-virtual {v5}, Lcom/google/android/play/core/assetpacks/AssetPackState;->status()I

    move-result v6

    aput v6, v11, v3

    .line 333
    invoke-virtual {v5}, Lcom/google/android/play/core/assetpacks/AssetPackState;->errorCode()I

    move-result v5

    aput v5, v12, v3

    add-int/2addr v3, v2

    goto :goto_0

    .line 337
    :cond_1
    iget-object v2, v1, Lcom/unity3d/player/g;->b:Lcom/unity3d/player/UnityPlayer;

    new-instance v6, Lcom/unity3d/player/f;

    iget-object v7, v1, Lcom/unity3d/player/g;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    .line 339
    invoke-virtual {v0}, Lcom/google/android/play/core/assetpacks/AssetPackStates;->totalBytes()J

    move-result-wide v8

    invoke-direct/range {v6 .. v12}, Lcom/unity3d/player/f;-><init>(Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;J[Ljava/lang/String;[I[I)V

    .line 337
    invoke-virtual {v2, v6}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    .line 291
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 292
    iget-object v5, v1, Lcom/unity3d/player/g;->c:[Ljava/lang/String;

    array-length v6, v5

    move v7, v3

    :goto_1
    const/16 v8, -0x64

    if-ge v7, v6, :cond_5

    aget-object v9, v5, v7

    .line 294
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 296
    iget-object v10, v1, Lcom/unity3d/player/g;->b:Lcom/unity3d/player/UnityPlayer;

    new-instance v11, Lcom/unity3d/player/f;

    iget-object v12, v1, Lcom/unity3d/player/g;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    new-array v15, v2, [Ljava/lang/String;

    aput-object v9, v15, v3

    filled-new-array {v3}, [I

    move-result-object v16

    .line 158
    :cond_2
    instance-of v2, v0, Lcom/google/android/play/core/assetpacks/AssetPackException;

    if-eqz v2, :cond_3

    .line 160
    check-cast v0, Lcom/google/android/play/core/assetpacks/AssetPackException;

    .line 161
    invoke-virtual {v0}, Lcom/google/android/play/core/assetpacks/AssetPackException;->getErrorCode()I

    move-result v8

    goto :goto_2

    .line 164
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_2

    .line 301
    :goto_2
    filled-new-array {v8}, [I

    move-result-object v17

    const-wide/16 v13, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/unity3d/player/f;-><init>(Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;J[Ljava/lang/String;[I[I)V

    .line 296
    invoke-virtual {v10, v11}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 310
    :cond_5
    iget-object v2, v1, Lcom/unity3d/player/g;->c:[Ljava/lang/String;

    array-length v4, v2

    new-array v14, v4, [I

    .line 311
    array-length v2, v2

    new-array v15, v2, [I

    move v2, v3

    .line 312
    :goto_3
    iget-object v13, v1, Lcom/unity3d/player/g;->c:[Ljava/lang/String;

    array-length v4, v13

    if-ge v2, v4, :cond_8

    .line 314
    aput v3, v14, v2

    move-object v4, v0

    .line 158
    :cond_6
    instance-of v5, v4, Lcom/google/android/play/core/assetpacks/AssetPackException;

    if-eqz v5, :cond_7

    .line 160
    check-cast v4, Lcom/google/android/play/core/assetpacks/AssetPackException;

    .line 161
    invoke-virtual {v4}, Lcom/google/android/play/core/assetpacks/AssetPackException;->getErrorCode()I

    move-result v4

    goto :goto_4

    .line 164
    :cond_7
    invoke-virtual {v4}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    if-nez v4, :cond_6

    move v4, v8

    .line 315
    :goto_4
    aput v4, v15, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 317
    :cond_8
    iget-object v0, v1, Lcom/unity3d/player/g;->b:Lcom/unity3d/player/UnityPlayer;

    new-instance v9, Lcom/unity3d/player/f;

    iget-object v10, v1, Lcom/unity3d/player/g;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    const-wide/16 v11, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/unity3d/player/f;-><init>(Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;J[Ljava/lang/String;[I[I)V

    invoke-virtual {v0, v9}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method
