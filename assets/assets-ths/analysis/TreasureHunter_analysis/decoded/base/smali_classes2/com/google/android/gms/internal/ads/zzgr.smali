.class public final Lcom/google/android/gms/internal/ads/zzgr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"


# static fields
.field public static final zza:[B

.field public static final zzb:[F

.field private static final zzc:Ljava/lang/Object;

.field private static zzd:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgr;->zza:[B

    const/16 v0, 0x11

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgr;->zzb:[F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgr;->zzc:Ljava/lang/Object;

    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgr;->zzd:[I

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x400ba2e9
        0x3fe8ba2f
        0x403a2e8c
        0x401b26ca
        0x3fd1745d
        0x3fae8ba3
        0x3ff83e10
        0x3fcede62
        0x3faaaaab
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public static zza([BII[Z)I
    .locals 8

    sub-int v0, p2, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 1
    :goto_0
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzeq;->zzf(Z)V

    if-nez v0, :cond_1

    return p2

    :cond_1
    aget-boolean v3, p3, v1

    if-eqz v3, :cond_2

    .line 2
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgr;->zzf([Z)V

    add-int/lit8 p1, p1, -0x3

    return p1

    :cond_2
    if-le v0, v2, :cond_4

    aget-boolean v3, p3, v2

    if-eqz v3, :cond_4

    .line 3
    aget-byte v3, p0, p1

    if-eq v3, v2, :cond_3

    goto :goto_1

    .line 15
    :cond_3
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgr;->zzf([Z)V

    add-int/lit8 p1, p1, -0x2

    return p1

    :cond_4
    :goto_1
    const/4 v3, 0x2

    if-le v0, v3, :cond_6

    .line 3
    aget-boolean v4, p3, v3

    if-eqz v4, :cond_6

    .line 4
    aget-byte v4, p0, p1

    if-nez v4, :cond_6

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    if-eq v4, v2, :cond_5

    goto :goto_2

    .line 14
    :cond_5
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgr;->zzf([Z)V

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_6
    :goto_2
    add-int/lit8 v4, p2, -0x1

    add-int/2addr p1, v3

    :goto_3
    if-ge p1, v4, :cond_a

    .line 5
    aget-byte v5, p0, p1

    and-int/lit16 v6, v5, 0xfe

    if-nez v6, :cond_9

    add-int/lit8 v6, p1, -0x2

    .line 6
    aget-byte v7, p0, v6

    if-nez v7, :cond_8

    add-int/lit8 p1, p1, -0x1

    aget-byte p1, p0, p1

    if-nez p1, :cond_8

    if-eq v5, v2, :cond_7

    goto :goto_4

    .line 7
    :cond_7
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgr;->zzf([Z)V

    return v6

    :cond_8
    :goto_4
    move p1, v6

    :cond_9
    add-int/lit8 p1, p1, 0x3

    goto :goto_3

    :cond_a
    if-le v0, v3, :cond_c

    add-int/lit8 p1, p2, -0x3

    .line 8
    aget-byte p1, p0, p1

    if-nez p1, :cond_b

    add-int/lit8 p1, p2, -0x2

    aget-byte p1, p0, p1

    if-nez p1, :cond_b

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_b

    goto :goto_5

    :cond_b
    move p1, v1

    goto :goto_6

    :cond_c
    if-ne v0, v3, :cond_d

    .line 12
    aget-boolean p1, p3, v3

    if-eqz p1, :cond_b

    add-int/lit8 p1, p2, -0x2

    .line 9
    aget-byte p1, p0, p1

    if-nez p1, :cond_b

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_b

    goto :goto_5

    :cond_d
    aget-boolean p1, p3, v2

    if-eqz p1, :cond_b

    .line 10
    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_b

    :goto_5
    move p1, v2

    .line 8
    :goto_6
    aput-boolean p1, p3, v1

    if-le v0, v2, :cond_e

    add-int/lit8 p1, p2, -0x2

    .line 11
    aget-byte p1, p0, p1

    if-nez p1, :cond_f

    aget-byte p1, p0, v4

    if-nez p1, :cond_f

    goto :goto_7

    .line 13
    :cond_e
    aget-boolean p1, p3, v3

    if-eqz p1, :cond_f

    .line 12
    aget-byte p1, p0, v4

    if-nez p1, :cond_f

    :goto_7
    move p1, v2

    goto :goto_8

    :cond_f
    move p1, v1

    .line 11
    :goto_8
    aput-boolean p1, p3, v2

    .line 13
    aget-byte p0, p0, v4

    if-nez p0, :cond_10

    move v1, v2

    :cond_10
    aput-boolean v1, p3, v3

    return p2
.end method

.method public static zzb([BI)I
    .locals 8

    .line 5
    sget-object v0, Lcom/google/android/gms/internal/ads/zzgr;->zzc:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_0
    :goto_0
    if-lt v2, p1, :cond_2

    sub-int/2addr p1, v3

    move v2, v1

    move v4, v2

    move v5, v4

    :goto_1
    if-ge v2, v3, :cond_1

    :try_start_0
    sget-object v6, Lcom/google/android/gms/internal/ads/zzgr;->zzd:[I

    aget v6, v6, v2

    sub-int/2addr v6, v4

    .line 6
    invoke-static {p0, v4, p0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v6

    add-int/lit8 v7, v5, 0x1

    .line 7
    aput-byte v1, p0, v5

    add-int/lit8 v5, v5, 0x2

    .line 8
    aput-byte v1, p0, v7

    add-int/lit8 v6, v6, 0x3

    add-int/2addr v4, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    sub-int v1, p1, v5

    .line 9
    invoke-static {p0, v4, p0, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 10
    monitor-exit v0

    return p1

    :cond_2
    :goto_2
    add-int/lit8 v4, p1, -0x2

    if-ge v2, v4, :cond_4

    .line 1
    aget-byte v4, p0, v2

    add-int/lit8 v5, v2, 0x1

    if-nez v4, :cond_3

    aget-byte v4, p0, v5

    if-nez v4, :cond_3

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, p0, v4

    const/4 v6, 0x3

    if-ne v4, v6, :cond_3

    goto :goto_3

    :cond_3
    move v2, v5

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_4
    move v2, p1

    :goto_3
    if-ge v2, p1, :cond_0

    sget-object v4, Lcom/google/android/gms/internal/ads/zzgr;->zzd:[I

    .line 2
    array-length v5, v4

    if-gt v5, v3, :cond_5

    add-int/2addr v5, v5

    .line 3
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    sput-object v4, Lcom/google/android/gms/internal/ads/zzgr;->zzd:[I

    :cond_5
    sget-object v4, Lcom/google/android/gms/internal/ads/zzgr;->zzd:[I

    add-int/lit8 v5, v3, 0x1

    .line 4
    aput v2, v4, v3

    add-int/lit8 v2, v2, 0x3

    move v3, v5

    goto :goto_0

    .line 11
    :goto_4
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static zzc([BII)Lcom/google/android/gms/internal/ads/zzgo;
    .locals 34

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgs;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzgs;-><init>([BII)V

    const/4 v1, 0x4

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    const/4 v2, 0x3

    .line 3
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v3

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    const/4 v4, 0x2

    .line 5
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v6

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v7

    const/4 v5, 0x5

    .line 7
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    const/16 v12, 0x20

    const/4 v13, 0x1

    if-ge v10, v12, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v12

    if-eqz v12, :cond_0

    shl-int v12, v13, v10

    or-int/2addr v11, v12

    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x6

    new-array v12, v10, [I

    const/4 v14, 0x0

    :goto_1
    const/16 v15, 0x8

    if-ge v14, v10, :cond_2

    .line 9
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v15

    aput v15, v12, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 10
    :cond_2
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v14

    move/from16 p0, v5

    const/4 v5, 0x0

    const/4 v9, 0x0

    :goto_2
    if-ge v5, v3, :cond_5

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v16

    if-eqz v16, :cond_3

    add-int/lit8 v9, v9, 0x59

    .line 12
    :cond_3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v16

    if-eqz v16, :cond_4

    add-int/lit8 v9, v9, 0x8

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 13
    :cond_5
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    if-lez v3, :cond_6

    rsub-int/lit8 v5, v3, 0x8

    add-int/2addr v5, v5

    .line 14
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 15
    :cond_6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v5

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v9

    if-ne v9, v2, :cond_7

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    move v9, v2

    .line 18
    :cond_7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v16

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v17

    .line 20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v18

    if-eqz v18, :cond_b

    .line 21
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v18

    .line 22
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v19

    .line 23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v20

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v21

    if-eq v9, v13, :cond_9

    if-ne v9, v4, :cond_8

    move v9, v4

    move/from16 v22, v9

    goto :goto_3

    :cond_8
    move/from16 v22, v13

    goto :goto_3

    :cond_9
    move/from16 v22, v4

    :goto_3
    if-ne v9, v13, :cond_a

    move/from16 v23, v4

    goto :goto_4

    :cond_a
    move/from16 v23, v13

    :goto_4
    add-int v18, v18, v19

    mul-int v22, v22, v18

    sub-int v16, v16, v22

    add-int v20, v20, v21

    mul-int v23, v23, v20

    sub-int v17, v17, v23

    :cond_b
    move/from16 v18, v11

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v11

    move-object/from16 v19, v12

    .line 26
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v12

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v20

    .line 28
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v15

    if-eq v13, v15, :cond_c

    move v15, v3

    goto :goto_5

    :cond_c
    const/4 v15, 0x0

    :goto_5
    if-gt v15, v3, :cond_d

    .line 29
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 31
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    add-int/lit8 v15, v15, 0x1

    goto :goto_5

    .line 32
    :cond_d
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 33
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 34
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 35
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 36
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 37
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 38
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 39
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_13

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_13

    const/4 v15, 0x0

    :goto_7
    if-ge v15, v10, :cond_12

    .line 40
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v21

    if-nez v21, :cond_e

    .line 41
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    goto :goto_9

    :cond_e
    add-int v21, v3, v3

    add-int/lit8 v21, v21, 0x4

    shl-int v1, v13, v21

    const/16 v10, 0x40

    .line 42
    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-le v3, v13, :cond_f

    .line 43
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzb()I

    :cond_f
    const/4 v10, 0x0

    :goto_8
    if-ge v10, v1, :cond_10

    .line 44
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzb()I

    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_10
    :goto_9
    if-ne v3, v2, :cond_11

    move v1, v2

    goto :goto_a

    :cond_11
    move v1, v13

    :goto_a
    add-int/2addr v15, v1

    const/4 v1, 0x4

    const/4 v10, 0x6

    goto :goto_7

    :cond_12
    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x4

    const/4 v10, 0x6

    goto :goto_6

    .line 45
    :cond_13
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 46
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x8

    .line 47
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 48
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 49
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 50
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 51
    :cond_14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    const/4 v3, 0x0

    new-array v10, v3, [I

    new-array v15, v3, [I

    const/16 v21, -0x1

    move/from16 v22, v13

    move/from16 v2, v21

    move v13, v2

    :goto_b
    if-ge v3, v1, :cond_26

    if-eqz v3, :cond_21

    .line 52
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v24

    if-eqz v24, :cond_21

    add-int v4, v13, v2

    .line 61
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v25

    .line 62
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v26

    add-int/lit8 v26, v26, 0x1

    add-int v25, v25, v25

    rsub-int/lit8 v25, v25, 0x1

    move/from16 v27, v1

    add-int/lit8 v1, v4, 0x1

    move/from16 v28, v3

    .line 63
    new-array v3, v1, [Z

    move-object/from16 v29, v3

    const/4 v3, 0x0

    :goto_c
    if-gt v3, v4, :cond_16

    .line 64
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v30

    if-nez v30, :cond_15

    .line 65
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v30

    aput-boolean v30, v29, v3

    goto :goto_d

    .line 66
    :cond_15
    aput-boolean v22, v29, v3

    :goto_d
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_16
    add-int/lit8 v3, v2, -0x1

    move/from16 v30, v3

    .line 67
    new-array v3, v1, [I

    .line 68
    new-array v1, v1, [I

    const/16 v31, 0x0

    :goto_e
    mul-int v32, v25, v26

    if-ltz v30, :cond_18

    .line 69
    aget v33, v15, v30

    add-int v33, v33, v32

    if-gez v33, :cond_17

    add-int v32, v13, v30

    .line 70
    aget-boolean v32, v29, v32

    if-eqz v32, :cond_17

    add-int/lit8 v32, v31, 0x1

    .line 71
    aput v33, v3, v31

    move/from16 v31, v32

    :cond_17
    add-int/lit8 v30, v30, -0x1

    goto :goto_e

    :cond_18
    if-gez v32, :cond_19

    .line 72
    aget-boolean v25, v29, v4

    if-eqz v25, :cond_19

    add-int/lit8 v25, v31, 0x1

    .line 73
    aput v32, v3, v31

    move/from16 v31, v25

    :cond_19
    move/from16 v25, v4

    move/from16 v26, v5

    move/from16 v4, v31

    const/4 v5, 0x0

    :goto_f
    if-ge v5, v13, :cond_1b

    .line 74
    aget v30, v10, v5

    add-int v30, v30, v32

    if-gez v30, :cond_1a

    .line 75
    aget-boolean v31, v29, v5

    if-eqz v31, :cond_1a

    add-int/lit8 v31, v4, 0x1

    .line 76
    aput v30, v3, v4

    move/from16 v4, v31

    :cond_1a
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 77
    :cond_1b
    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    add-int/lit8 v5, v13, -0x1

    const/16 v30, 0x0

    :goto_10
    if-ltz v5, :cond_1d

    .line 78
    aget v31, v10, v5

    add-int v31, v31, v32

    if-lez v31, :cond_1c

    .line 79
    aget-boolean v33, v29, v5

    if-eqz v33, :cond_1c

    add-int/lit8 v33, v30, 0x1

    .line 80
    aput v31, v1, v30

    move/from16 v30, v33

    :cond_1c
    add-int/lit8 v5, v5, -0x1

    goto :goto_10

    :cond_1d
    if-lez v32, :cond_1e

    .line 81
    aget-boolean v5, v29, v25

    if-eqz v5, :cond_1e

    add-int/lit8 v5, v30, 0x1

    .line 82
    aput v32, v1, v30

    move/from16 v30, v5

    :cond_1e
    move/from16 v5, v30

    const/4 v10, 0x0

    :goto_11
    if-ge v10, v2, :cond_20

    .line 83
    aget v25, v15, v10

    add-int v25, v25, v32

    if-lez v25, :cond_1f

    add-int v30, v13, v10

    .line 84
    aget-boolean v30, v29, v30

    if-eqz v30, :cond_1f

    add-int/lit8 v30, v5, 0x1

    .line 85
    aput v25, v1, v5

    move/from16 v5, v30

    :cond_1f
    add-int/lit8 v10, v10, 0x1

    goto :goto_11

    .line 86
    :cond_20
    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    move-object v15, v1

    move v13, v4

    move v2, v5

    goto :goto_16

    :cond_21
    move/from16 v27, v1

    move/from16 v28, v3

    move/from16 v26, v5

    .line 53
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    .line 54
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v2

    .line 55
    new-array v3, v1, [I

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v1, :cond_23

    if-lez v4, :cond_22

    add-int/lit8 v5, v4, -0x1

    .line 56
    aget v5, v3, v5

    goto :goto_13

    :cond_22
    const/4 v5, 0x0

    :goto_13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v10

    add-int/lit8 v10, v10, 0x1

    sub-int/2addr v5, v10

    aput v5, v3, v4

    .line 57
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 58
    :cond_23
    new-array v4, v2, [I

    const/4 v5, 0x0

    :goto_14
    if-ge v5, v2, :cond_25

    if-lez v5, :cond_24

    add-int/lit8 v10, v5, -0x1

    .line 59
    aget v10, v4, v10

    goto :goto_15

    :cond_24
    const/4 v10, 0x0

    :goto_15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v13

    add-int/lit8 v13, v13, 0x1

    add-int/2addr v10, v13

    aput v10, v4, v5

    .line 60
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_25
    move v13, v1

    move-object v15, v4

    :goto_16
    move-object v10, v3

    add-int/lit8 v3, v28, 0x1

    move/from16 v5, v26

    move/from16 v1, v27

    const/4 v4, 0x2

    goto/16 :goto_b

    :cond_26
    move/from16 v26, v5

    .line 87
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 88
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_27

    add-int/lit8 v5, v20, 0x5

    .line 89
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_27
    const/4 v1, 0x2

    .line 90
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 91
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_31

    .line 92
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v2

    if-eqz v2, :cond_2a

    const/16 v2, 0x8

    .line 93
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v4

    const/16 v2, 0xff

    if-ne v4, v2, :cond_28

    const/16 v2, 0x10

    .line 94
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v4

    .line 95
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v2

    if-eqz v4, :cond_2a

    if-eqz v2, :cond_2a

    int-to-float v3, v4

    int-to-float v2, v2

    div-float/2addr v3, v2

    goto :goto_18

    :cond_28
    const/16 v2, 0x11

    if-ge v4, v2, :cond_29

    .line 112
    sget-object v2, Lcom/google/android/gms/internal/ads/zzgr;->zzb:[F

    .line 96
    aget v2, v2, v4

    move v3, v2

    goto :goto_18

    :cond_29
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected aspect_ratio_idc value: "

    .line 97
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "NalUnitUtil"

    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_2a
    :goto_18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 99
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 100
    :cond_2b
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v2

    if-eqz v2, :cond_2e

    const/4 v2, 0x3

    .line 101
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 102
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v2

    move/from16 v4, v22

    if-eq v4, v2, :cond_2c

    move v4, v1

    .line 103
    :cond_2c
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v1

    if-eqz v1, :cond_2d

    const/16 v1, 0x8

    .line 104
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v2

    .line 105
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v5

    .line 106
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 107
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzt;->zza(I)I

    move-result v1

    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)I

    move-result v2

    goto :goto_19

    :cond_2d
    move/from16 v1, v21

    move v2, v1

    :goto_19
    move/from16 v21, v4

    goto :goto_1a

    :cond_2e
    move/from16 v1, v21

    move v2, v1

    .line 108
    :goto_1a
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 109
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 110
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    .line 111
    :cond_2f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 112
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v0

    if-eqz v0, :cond_30

    add-int v17, v17, v17

    :cond_30
    move/from16 v20, v21

    move/from16 v21, v1

    goto :goto_1b

    :cond_31
    move/from16 v2, v21

    move/from16 v20, v2

    :goto_1b
    new-instance v5, Lcom/google/android/gms/internal/ads/zzgo;

    move v10, v9

    move/from16 v9, v18

    move-object/from16 v13, v19

    move/from16 v19, v21

    move/from16 v15, v26

    move/from16 v21, v2

    move/from16 v18, v3

    invoke-direct/range {v5 .. v21}, Lcom/google/android/gms/internal/ads/zzgo;-><init>(IZIIIII[IIIIIFIII)V

    return-object v5
.end method

.method public static zzd([BII)Lcom/google/android/gms/internal/ads/zzgp;
    .locals 1

    .line 1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzgs;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0, p2}, Lcom/google/android/gms/internal/ads/zzgs;-><init>([BII)V

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result p0

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result p2

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 5
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result p1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzgp;

    invoke-direct {v0, p0, p2, p1}, Lcom/google/android/gms/internal/ads/zzgp;-><init>(IIZ)V

    return-object v0
.end method

.method public static zze([BII)Lcom/google/android/gms/internal/ads/zzgq;
    .locals 26

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgs;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzgs;-><init>([BII)V

    const/16 v1, 0x8

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v2

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v5

    .line 4
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v6

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v7

    const/16 v3, 0x64

    const/4 v8, 0x3

    const/4 v10, 0x1

    if-eq v2, v3, :cond_1

    const/16 v3, 0x6e

    if-eq v2, v3, :cond_1

    const/16 v3, 0x7a

    if-eq v2, v3, :cond_1

    const/16 v3, 0xf4

    if-eq v2, v3, :cond_1

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_1

    const/16 v3, 0x53

    if-eq v2, v3, :cond_1

    const/16 v3, 0x56

    if-eq v2, v3, :cond_1

    const/16 v3, 0x76

    if-eq v2, v3, :cond_1

    const/16 v3, 0x80

    if-eq v2, v3, :cond_1

    const/16 v3, 0x8a

    if-ne v2, v3, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v3, v10

    const/16 p1, 0x10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_6

    .line 6
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v3

    if-ne v3, v8, :cond_2

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v11

    move v12, v8

    goto :goto_1

    :cond_2
    move v12, v3

    const/4 v11, 0x0

    .line 8
    :goto_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v13

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v14

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v15

    if-eqz v15, :cond_9

    if-eq v12, v8, :cond_3

    move v12, v1

    goto :goto_2

    :cond_3
    const/16 v12, 0xc

    :goto_2
    const/4 v15, 0x0

    :goto_3
    if-ge v15, v12, :cond_9

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v16

    if-eqz v16, :cond_7

    const/4 v9, 0x6

    if-ge v15, v9, :cond_4

    const/16 v9, 0x10

    goto :goto_4

    :cond_4
    const/16 v9, 0x40

    :goto_4
    move/from16 v16, v1

    move/from16 v17, v16

    const/16 p1, 0x10

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v9, :cond_8

    if-eqz v16, :cond_5

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzb()I

    move-result v16

    add-int v1, v17, v16

    add-int/lit16 v1, v1, 0x100

    rem-int/lit16 v1, v1, 0x100

    move/from16 v16, v1

    :cond_5
    if-eqz v16, :cond_6

    move/from16 v17, v16

    :cond_6
    add-int/lit8 v4, v4, 0x1

    const/16 v1, 0x8

    goto :goto_5

    :cond_7
    const/16 p1, 0x10

    :cond_8
    add-int/lit8 v15, v15, 0x1

    const/16 v1, 0x8

    goto :goto_3

    :cond_9
    const/16 p1, 0x10

    move v12, v13

    move v13, v14

    move v14, v11

    :goto_6
    move v4, v2

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    add-int/lit8 v16, v1, 0x4

    .line 15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    if-nez v1, :cond_a

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    move/from16 v17, v1

    move/from16 v18, v2

    move v15, v10

    :goto_7
    const/16 v19, 0x0

    goto :goto_9

    :cond_a
    if-ne v1, v10, :cond_c

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v1

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzb()I

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzb()I

    .line 20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v2

    move v9, v10

    int-to-long v10, v2

    move v15, v9

    move-wide/from16 v17, v10

    const/4 v2, 0x0

    :goto_8
    int-to-long v9, v2

    cmp-long v9, v9, v17

    if-gez v9, :cond_b

    .line 21
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_b
    move/from16 v19, v1

    move/from16 v17, v15

    const/16 v18, 0x0

    goto :goto_9

    :cond_c
    move v15, v10

    move/from16 v17, v1

    const/16 v18, 0x0

    goto :goto_7

    .line 22
    :goto_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v1

    .line 23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v2

    add-int/2addr v2, v15

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v9

    add-int/2addr v9, v15

    move v10, v15

    .line 26
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v15

    rsub-int/lit8 v11, v15, 0x2

    if-nez v15, :cond_d

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    :cond_d
    mul-int/2addr v9, v11

    .line 28
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    mul-int/lit8 v2, v2, 0x10

    mul-int/lit8 v20, v9, 0x10

    .line 29
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v9

    const/16 v21, 0x2

    if-eqz v9, :cond_11

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v22

    .line 31
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v23

    .line 32
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v24

    .line 33
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzc()I

    move-result v25

    if-nez v3, :cond_e

    goto :goto_c

    :cond_e
    move v9, v10

    if-ne v3, v8, :cond_f

    goto :goto_a

    :cond_f
    move/from16 v10, v21

    :goto_a
    if-ne v3, v9, :cond_10

    move/from16 v3, v21

    goto :goto_b

    :cond_10
    const/4 v3, 0x1

    :goto_b
    mul-int/2addr v11, v3

    :goto_c
    add-int v22, v22, v23

    mul-int v22, v22, v10

    sub-int v2, v2, v22

    add-int v24, v24, v25

    mul-int v24, v24, v11

    sub-int v20, v20, v24

    :cond_11
    move/from16 v10, v20

    .line 34
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    const/16 v20, -0x1

    if-eqz v3, :cond_19

    .line 35
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_14

    const/16 v3, 0x8

    .line 36
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v9

    const/16 v3, 0xff

    if-ne v9, v3, :cond_12

    move/from16 v3, p1

    .line 37
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v9

    .line 38
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v3

    if-eqz v9, :cond_14

    if-eqz v3, :cond_14

    int-to-float v9, v9

    int-to-float v3, v3

    div-float/2addr v9, v3

    move v11, v9

    goto :goto_d

    :cond_12
    const/16 v3, 0x11

    if-ge v9, v3, :cond_13

    .line 50
    sget-object v3, Lcom/google/android/gms/internal/ads/zzgr;->zzb:[F

    .line 39
    aget v3, v3, v9

    move v11, v3

    goto :goto_d

    :cond_13
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "Unexpected aspect_ratio_idc value: "

    .line 40
    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v9, "NalUnitUtil"

    invoke-static {v9, v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    const/high16 v11, 0x3f800000    # 1.0f

    .line 41
    :goto_d
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_15

    .line 42
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzd()V

    .line 43
    :cond_15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_18

    .line 44
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 45
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    const/4 v9, 0x1

    if-eq v9, v3, :cond_16

    goto :goto_e

    :cond_16
    move/from16 v21, v9

    .line 46
    :goto_e
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgs;->zzf()Z

    move-result v3

    if-eqz v3, :cond_17

    const/16 v3, 0x8

    .line 47
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v8

    .line 48
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zza(I)I

    move-result v9

    .line 49
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgs;->zze(I)V

    .line 50
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzt;->zza(I)I

    move-result v20

    invoke-static {v9}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)I

    move-result v0

    move/from16 v22, v0

    goto :goto_f

    :cond_17
    move/from16 v22, v20

    goto :goto_f

    :cond_18
    move/from16 v21, v20

    move/from16 v22, v21

    goto :goto_f

    :cond_19
    move/from16 v21, v20

    move/from16 v22, v21

    const/high16 v11, 0x3f800000    # 1.0f

    :goto_f
    new-instance v3, Lcom/google/android/gms/internal/ads/zzgq;

    move v8, v1

    move v9, v2

    invoke-direct/range {v3 .. v22}, Lcom/google/android/gms/internal/ads/zzgq;-><init>(IIIIIIIFIIZZIIIZIII)V

    return-object v3
.end method

.method public static zzf([Z)V
    .locals 2

    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    const/4 v1, 0x1

    aput-boolean v0, p0, v1

    const/4 v1, 0x2

    aput-boolean v0, p0, v1

    return-void
.end method
