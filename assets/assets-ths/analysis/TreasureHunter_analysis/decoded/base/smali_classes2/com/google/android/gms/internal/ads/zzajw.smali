.class final Lcom/google/android/gms/internal/ads/zzajw;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"


# static fields
.field private static final zza:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget v0, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    const-string v0, "OpusHead"

    .line 2
    sget-object v1, Lcom/google/android/gms/internal/ads/zzfxs;->zzc:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzajw;->zza:[B

    return-void
.end method

.method public static zza(Lcom/google/android/gms/internal/ads/zzajm;)Lcom/google/android/gms/internal/ads/zzcd;
    .locals 12

    const v0, 0x68646c72    # 4.3148E24f

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v0

    const v1, 0x6b657973

    .line 2
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v1

    const v2, 0x696c7374

    .line 3
    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object p0

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_7

    if-eqz p0, :cond_7

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    .line 4
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzajw;->zzg(Lcom/google/android/gms/internal/ads/zzfu;)I

    move-result v0

    const v3, 0x6d647461

    if-eq v0, v3, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v1, 0xc

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v1

    .line 7
    new-array v3, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v6

    const/4 v7, 0x4

    .line 9
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    add-int/lit8 v6, v6, -0x8

    .line 10
    sget-object v7, Lcom/google/android/gms/internal/ads/zzfxs;->zzc:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzA(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v6

    .line 11
    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v0, 0x8

    .line 12
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    new-instance v5, Ljava/util/ArrayList;

    .line 13
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v6

    if-le v6, v0, :cond_6

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v6

    .line 14
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    add-int/2addr v6, v7

    .line 15
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ltz v7, :cond_4

    if-ge v7, v1, :cond_4

    .line 17
    aget-object v7, v3, v7

    .line 18
    sget v8, Lcom/google/android/gms/internal/ads/zzakf;->zzb:I

    :goto_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v8

    if-ge v8, v6, :cond_3

    .line 19
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v9

    .line 20
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v10

    const v11, 0x64617461

    if-ne v10, v11, :cond_2

    .line 22
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v8

    .line 23
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v10

    add-int/lit8 v9, v9, -0x10

    .line 24
    new-array v11, v9, [B

    .line 25
    invoke-virtual {p0, v11, v4, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    new-instance v9, Lcom/google/android/gms/internal/ads/zzgh;

    invoke-direct {v9, v7, v11, v10, v8}, Lcom/google/android/gms/internal/ads/zzgh;-><init>(Ljava/lang/String;[BII)V

    goto :goto_3

    :cond_2
    add-int/2addr v8, v9

    .line 21
    invoke-virtual {p0, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto :goto_2

    :cond_3
    move-object v9, v2

    :goto_3
    if-eqz v9, :cond_5

    .line 26
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 21
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Skipped metadata with unknown key index: "

    .line 16
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "AtomParsers"

    invoke-static {v8, v7}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_5
    :goto_4
    invoke-virtual {p0, v6}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto :goto_1

    .line 28
    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_7

    new-instance p0, Lcom/google/android/gms/internal/ads/zzcd;

    invoke-direct {p0, v5}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(Ljava/util/List;)V

    return-object p0

    :cond_7
    :goto_5
    return-object v2
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzajn;)Lcom/google/android/gms/internal/ads/zzcd;
    .locals 14

    .line 1
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    new-instance v1, Lcom/google/android/gms/internal/ads/zzcd;

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/google/android/gms/internal/ads/zzcc;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v3

    if-lt v3, v0, :cond_15

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v3

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v6

    add-int/2addr v6, v3

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    const v8, 0x6d657461

    const/4 v9, 0x0

    if-ne v7, v8, :cond_5

    .line 4
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 5
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 6
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzajw;->zze(Lcom/google/android/gms/internal/ads/zzfu;)V

    :goto_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v3

    if-ge v3, v6, :cond_4

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v3

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    add-int/2addr v7, v3

    .line 8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v8

    const v10, 0x696c7374

    if-ne v8, v10, :cond_3

    .line 10
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 11
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    new-instance v3, Ljava/util/ArrayList;

    .line 12
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    :goto_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v8

    if-ge v8, v7, :cond_1

    .line 13
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzakf;->zza(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzcc;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 14
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 15
    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    .line 30
    :cond_2
    new-instance v9, Lcom/google/android/gms/internal/ads/zzcd;

    .line 15
    invoke-direct {v9, v3}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(Ljava/util/List;)V

    goto :goto_3

    .line 9
    :cond_3
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto :goto_1

    .line 16
    :cond_4
    :goto_3
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzcd;->zzd(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v1

    goto/16 :goto_a

    :cond_5
    const v8, 0x736d7461

    if-ne v7, v8, :cond_13

    .line 17
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/16 v3, 0xc

    .line 18
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :goto_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v7

    if-ge v7, v6, :cond_12

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v7

    .line 19
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v8

    .line 20
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v10

    const v11, 0x73617574

    if-ne v10, v11, :cond_11

    const/16 v7, 0x10

    if-ge v8, v7, :cond_6

    goto/16 :goto_9

    :cond_6
    const/4 v7, 0x4

    .line 22
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    const/4 v7, -0x1

    move v8, v2

    move v10, v8

    :goto_5
    const/4 v11, 0x2

    const/4 v12, 0x1

    if-ge v8, v11, :cond_9

    .line 23
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v11

    .line 24
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v13

    if-nez v11, :cond_7

    move v7, v13

    goto :goto_6

    :cond_7
    if-ne v11, v12, :cond_8

    move v10, v13

    :cond_8
    :goto_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_9
    const v8, -0x7fffffff

    if-ne v7, v3, :cond_a

    const/16 v3, 0xf0

    goto :goto_8

    :cond_a
    const/16 v11, 0xd

    if-ne v7, v11, :cond_b

    const/16 v3, 0x78

    goto :goto_8

    :cond_b
    const/16 v11, 0x15

    if-eq v7, v11, :cond_d

    :cond_c
    :goto_7
    move v3, v8

    goto :goto_8

    :cond_d
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v7

    if-lt v7, v0, :cond_c

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v7

    add-int/2addr v7, v0

    if-le v7, v6, :cond_e

    goto :goto_7

    .line 25
    :cond_e
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    .line 26
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v11

    if-lt v7, v3, :cond_c

    const v3, 0x73726672

    if-eq v11, v3, :cond_f

    goto :goto_7

    .line 27
    :cond_f
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzn()I

    move-result v3

    :goto_8
    if-ne v3, v8, :cond_10

    goto :goto_9

    .line 24
    :cond_10
    new-instance v9, Lcom/google/android/gms/internal/ads/zzcd;

    new-array v7, v12, [Lcom/google/android/gms/internal/ads/zzcc;

    new-instance v8, Lcom/google/android/gms/internal/ads/zzaim;

    int-to-float v3, v3

    invoke-direct {v8, v3, v10}, Lcom/google/android/gms/internal/ads/zzaim;-><init>(FI)V

    aput-object v8, v7, v2

    invoke-direct {v9, v4, v5, v7}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V

    goto :goto_9

    :cond_11
    add-int/2addr v7, v8

    .line 21
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto/16 :goto_4

    .line 28
    :cond_12
    :goto_9
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzcd;->zzd(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v1

    goto :goto_a

    :cond_13
    const v3, -0x56878686

    if-ne v7, v3, :cond_14

    .line 29
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzajw;->zzi(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzcd;->zzd(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v1

    .line 30
    :cond_14
    :goto_a
    invoke-virtual {p0, v6}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto/16 :goto_0

    :cond_15
    return-object v1
.end method

.method public static zzc(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzgn;
    .locals 11

    const/16 v0, 0x8

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzajo;->zze(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v0

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v2

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzt()J

    move-result-wide v0

    .line 6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzt()J

    move-result-wide v2

    :goto_0
    move-wide v5, v0

    move-wide v7, v2

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v9

    new-instance v4, Lcom/google/android/gms/internal/ads/zzgn;

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzgn;-><init>(JJJ)V

    return-object v4
.end method

.method public static zzd(Lcom/google/android/gms/internal/ads/zzajm;Lcom/google/android/gms/internal/ads/zzaej;JLcom/google/android/gms/internal/ads/zzae;ZZLcom/google/android/gms/internal/ads/zzfxu;)Ljava/util/List;
    .locals 59
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzch;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x0

    .line 2
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzajm;->zzc:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v13, v1, :cond_80

    .line 3
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzajm;->zzc:Ljava/util/List;

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/google/android/gms/internal/ads/zzajm;

    .line 4
    iget v1, v14, Lcom/google/android/gms/internal/ads/zzajm;->zzd:I

    const v2, 0x7472616b

    if-eq v1, v2, :cond_0

    move-object/from16 v3, p1

    move-object/from16 v0, p7

    move-object v2, v11

    move/from16 v32, v13

    const/16 v31, 0x0

    goto/16 :goto_4f

    :cond_0
    const v1, 0x6d766864

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v1

    .line 262
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x6d646961

    .line 6
    invoke-virtual {v14, v2}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v2

    .line 261
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v3, 0x68646c72    # 4.3148E24f

    .line 7
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v3

    .line 260
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzajw;->zzg(Lcom/google/android/gms/internal/ads/zzfu;)I

    move-result v3

    const v4, 0x736f756e

    const/4 v6, -0x1

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_2

    :cond_1
    const v4, 0x76696465

    if-ne v3, v4, :cond_2

    const/4 v3, 0x2

    goto :goto_2

    :cond_2
    const v4, 0x74657874

    if-eq v3, v4, :cond_5

    const v4, 0x7362746c

    if-eq v3, v4, :cond_5

    const v4, 0x73756274

    if-eq v3, v4, :cond_5

    const v4, 0x636c6370

    if-ne v3, v4, :cond_3

    goto :goto_1

    :cond_3
    const v4, 0x6d657461

    if-ne v3, v4, :cond_4

    const/4 v3, 0x5

    goto :goto_2

    :cond_4
    move v3, v6

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v3, 0x3

    :goto_2
    if-ne v3, v6, :cond_6

    move-object/from16 v0, p7

    move-object/from16 v33, v11

    move/from16 v32, v13

    move-object v1, v14

    const/4 v4, 0x0

    const/16 v31, 0x0

    goto/16 :goto_4e

    :cond_6
    const v9, 0x746b6864

    .line 8
    invoke-virtual {v14, v9}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v9

    .line 259
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v10, 0x8

    .line 9
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 10
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v16

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzajo;->zze(I)I

    move-result v16

    const/16 v15, 0x10

    if-nez v16, :cond_7

    move v4, v10

    goto :goto_3

    :cond_7
    move v4, v15

    .line 11
    :goto_3
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 12
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    const/4 v8, 0x4

    .line 13
    invoke-virtual {v9, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v20

    const/4 v5, 0x0

    :goto_4
    if-nez v16, :cond_8

    move v7, v8

    goto :goto_5

    :cond_8
    move v7, v10

    :goto_5
    const-wide v23, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v5, v7, :cond_c

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v7

    add-int v25, v20, v5

    .line 14
    aget-byte v7, v7, v25

    if-eq v7, v6, :cond_b

    if-nez v16, :cond_9

    .line 16
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v25

    goto :goto_6

    :cond_9
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzv()J

    move-result-wide v25

    :goto_6
    const-wide/16 v27, 0x0

    cmp-long v5, v25, v27

    if-nez v5, :cond_a

    goto :goto_7

    :cond_a
    move-wide/from16 v6, v25

    goto :goto_8

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 15
    :cond_c
    invoke-virtual {v9, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :goto_7
    move-wide/from16 v6, v23

    .line 17
    :goto_8
    invoke-virtual {v9, v15}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 18
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v16

    .line 19
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v5

    .line 20
    invoke-virtual {v9, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 21
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v8

    .line 22
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v9

    const/high16 v15, 0x10000

    const/high16 v12, -0x10000

    if-nez v16, :cond_10

    if-ne v5, v15, :cond_f

    if-ne v8, v12, :cond_e

    if-nez v9, :cond_d

    const/16 v5, 0x5a

    goto :goto_b

    :cond_d
    move v8, v12

    :cond_e
    move v5, v15

    :cond_f
    const/16 v16, 0x0

    :cond_10
    if-nez v16, :cond_14

    if-ne v5, v12, :cond_13

    if-ne v8, v15, :cond_11

    if-nez v9, :cond_12

    const/16 v5, 0x10e

    goto :goto_b

    :cond_11
    move v15, v8

    :cond_12
    move v5, v12

    goto :goto_9

    :cond_13
    move v15, v8

    :goto_9
    const/4 v8, 0x0

    goto :goto_a

    :cond_14
    move v15, v8

    move/from16 v8, v16

    :goto_a
    if-ne v8, v12, :cond_15

    if-nez v5, :cond_15

    if-nez v15, :cond_15

    if-ne v9, v12, :cond_15

    const/16 v5, 0xb4

    goto :goto_b

    :cond_15
    const/4 v5, 0x0

    :goto_b
    new-instance v12, Lcom/google/android/gms/internal/ads/zzajv;

    invoke-direct {v12, v4, v6, v7, v5}, Lcom/google/android/gms/internal/ads/zzajv;-><init>(IJI)V

    cmp-long v4, p2, v23

    if-nez v4, :cond_16

    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzajv;->zzc(Lcom/google/android/gms/internal/ads/zzajv;)J

    move-result-wide v4

    move-wide/from16 v32, v4

    goto :goto_c

    :cond_16
    move-wide/from16 v32, p2

    :goto_c
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    .line 23
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzajw;->zzc(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzgn;

    move-result-object v1

    iget-wide v4, v1, Lcom/google/android/gms/internal/ads/zzgn;->zzc:J

    cmp-long v1, v32, v23

    if-nez v1, :cond_17

    move-wide/from16 v36, v4

    goto :goto_d

    :cond_17
    const-wide/32 v34, 0xf4240

    .line 24
    sget-object v38, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    move-wide/from16 v36, v4

    .line 25
    invoke-static/range {v32 .. v38}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v23

    :goto_d
    const v1, 0x6d696e66

    .line 26
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v1

    .line 258
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v4, 0x7374626c

    .line 27
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v1

    .line 257
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v4, 0x6d646864

    .line 28
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v2

    .line 256
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    .line 29
    invoke-virtual {v2, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 30
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzajo;->zze(I)I

    move-result v4

    if-nez v4, :cond_18

    move v5, v10

    goto :goto_e

    :cond_18
    const/16 v5, 0x10

    .line 31
    :goto_e
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    if-nez v4, :cond_19

    const/4 v4, 0x4

    goto :goto_f

    :cond_19
    move v4, v10

    .line 32
    :goto_f
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v5

    .line 33
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 34
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v2

    shr-int/lit8 v4, v2, 0xa

    shr-int/lit8 v7, v2, 0x5

    and-int/lit8 v2, v2, 0x1f

    new-instance v8, Ljava/lang/StringBuilder;

    .line 35
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit8 v4, v4, 0x1f

    add-int/lit8 v4, v4, 0x60

    int-to-char v4, v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v4, v7, 0x1f

    add-int/lit8 v4, v4, 0x60

    int-to-char v4, v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x60

    int-to-char v2, v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v15

    const v2, 0x73747364

    .line 37
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v1

    if-eqz v1, :cond_7f

    .line 251
    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzajv;->zza(Lcom/google/android/gms/internal/ads/zzajv;)I

    move-result v5

    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzajv;->zzb(Lcom/google/android/gms/internal/ads/zzajv;)I

    move-result v2

    .line 38
    iget-object v4, v15, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v4, 0xc

    .line 39
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 40
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    new-instance v9, Lcom/google/android/gms/internal/ads/zzajs;

    .line 41
    invoke-direct {v9, v7}, Lcom/google/android/gms/internal/ads/zzajs;-><init>(I)V

    move v8, v10

    const/4 v10, 0x0

    :goto_10
    if-ge v10, v7, :cond_75

    move/from16 v16, v3

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v3

    move/from16 v27, v4

    .line 42
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    if-lez v4, :cond_1a

    const/4 v8, 0x1

    goto :goto_11

    :cond_1a
    const/4 v8, 0x0

    :goto_11
    const-string v0, "childAtomSize must be positive"

    .line 43
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    move v0, v2

    .line 44
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v2

    const v8, 0x61766331

    move/from16 v29, v0

    const v0, 0x656e6376

    if-eq v2, v8, :cond_26

    const v8, 0x61766333

    if-eq v2, v8, :cond_26

    if-eq v2, v0, :cond_26

    const v8, 0x6d317620

    if-eq v2, v8, :cond_26

    const v8, 0x6d703476

    if-eq v2, v8, :cond_26

    const v8, 0x68766331

    if-eq v2, v8, :cond_26

    const v8, 0x68657631

    if-eq v2, v8, :cond_26

    const v8, 0x73323633

    if-eq v2, v8, :cond_26

    const v8, 0x48323633

    if-eq v2, v8, :cond_26

    const v8, 0x76703038

    if-eq v2, v8, :cond_26

    const v8, 0x76703039

    if-eq v2, v8, :cond_26

    const v8, 0x61763031

    if-eq v2, v8, :cond_26

    const v8, 0x64766176

    if-eq v2, v8, :cond_26

    const v8, 0x64766131

    if-eq v2, v8, :cond_26

    const v8, 0x64766865

    if-eq v2, v8, :cond_26

    const v8, 0x64766831

    if-ne v2, v8, :cond_1b

    goto/16 :goto_19

    :cond_1b
    const v0, 0x6d703461

    if-eq v2, v0, :cond_25

    const v0, 0x656e6361

    if-eq v2, v0, :cond_25

    const v0, 0x61632d33

    if-eq v2, v0, :cond_25

    const v0, 0x65632d33

    if-eq v2, v0, :cond_25

    const v0, 0x61632d34

    if-eq v2, v0, :cond_25

    const v0, 0x6d6c7061

    if-eq v2, v0, :cond_25

    const v0, 0x64747363

    if-eq v2, v0, :cond_25

    const v0, 0x64747365

    if-eq v2, v0, :cond_25

    const v0, 0x64747368

    if-eq v2, v0, :cond_25

    const v0, 0x6474736c

    if-eq v2, v0, :cond_25

    const v0, 0x64747378

    if-eq v2, v0, :cond_25

    const v0, 0x73616d72

    if-eq v2, v0, :cond_25

    const v0, 0x73617762

    if-eq v2, v0, :cond_25

    const v0, 0x6c70636d

    if-eq v2, v0, :cond_25

    const v0, 0x736f7774

    if-eq v2, v0, :cond_25

    const v0, 0x74776f73

    if-eq v2, v0, :cond_25

    const v0, 0x2e6d7032

    if-eq v2, v0, :cond_25

    const v0, 0x2e6d7033

    if-eq v2, v0, :cond_25

    const v0, 0x6d686131

    if-eq v2, v0, :cond_25

    const v0, 0x6d686d31

    if-eq v2, v0, :cond_25

    const v0, 0x616c6163

    if-eq v2, v0, :cond_25

    const v0, 0x616c6177

    if-eq v2, v0, :cond_25

    const v0, 0x756c6177

    if-eq v2, v0, :cond_25

    const v0, 0x4f707573

    if-eq v2, v0, :cond_25

    const v0, 0x664c6143

    if-ne v2, v0, :cond_1c

    goto/16 :goto_18

    :cond_1c
    const v0, 0x54544d4c

    if-eq v2, v0, :cond_20

    const v0, 0x74783367

    if-eq v2, v0, :cond_20

    const v0, 0x77767474

    if-eq v2, v0, :cond_20

    const v0, 0x73747070

    if-eq v2, v0, :cond_20

    const v0, 0x63363038

    if-ne v2, v0, :cond_1d

    goto :goto_13

    :cond_1d
    const v0, 0x6d657474

    if-ne v2, v0, :cond_1e

    add-int/lit8 v0, v3, 0x10

    .line 222
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v0, 0x0

    .line 223
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzx(C)Ljava/lang/String;

    .line 224
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzx(C)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1f

    new-instance v0, Lcom/google/android/gms/internal/ads/zzal;

    .line 225
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v0

    iput-object v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    goto :goto_12

    :cond_1e
    const v0, 0x63616d6d

    if-ne v2, v0, :cond_1f

    new-instance v0, Lcom/google/android/gms/internal/ads/zzal;

    .line 226
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 227
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    const-string v2, "application/x-camera-motion"

    .line 228
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 229
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v0

    iput-object v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    :cond_1f
    :goto_12
    move/from16 v18, v3

    move/from16 v45, v4

    move-object/from16 v19, v6

    move/from16 v25, v7

    move/from16 v20, v10

    move-object/from16 v33, v11

    move-object/from16 v21, v12

    move/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v28, v15

    move/from16 v7, v29

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v17, 0x5

    const/16 v31, 0x0

    const/16 v39, 0x4

    goto/16 :goto_48

    :cond_20
    :goto_13
    add-int/lit8 v0, v3, 0x10

    .line 211
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const v0, 0x54544d4c

    const-wide v32, 0x7fffffffffffffffL

    if-ne v2, v0, :cond_21

    const-string v0, "application/ttml+xml"

    :goto_14
    move-object v2, v0

    :goto_15
    move-object/from16 v31, v9

    move-wide/from16 v8, v32

    const/4 v0, 0x0

    :goto_16
    move-object/from16 v32, v1

    goto :goto_17

    :cond_21
    const v0, 0x74783367

    if-ne v2, v0, :cond_22

    add-int/lit8 v0, v4, -0x10

    .line 212
    new-array v2, v0, [B

    const/4 v8, 0x0

    .line 213
    invoke-virtual {v1, v2, v8, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    .line 214
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v0

    const-string v2, "application/x-quicktime-tx3g"

    move-object/from16 v31, v9

    move-wide/from16 v8, v32

    goto :goto_16

    :cond_22
    const/4 v8, 0x0

    const v0, 0x77767474

    if-ne v2, v0, :cond_23

    const-string v0, "application/x-mp4-vtt"

    goto :goto_14

    :cond_23
    const v0, 0x73747070

    if-ne v2, v0, :cond_24

    const-wide/16 v32, 0x0

    const-string v0, "application/ttml+xml"

    goto :goto_14

    :cond_24
    const/4 v0, 0x1

    iput v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzd:I

    const-string v2, "application/x-mp4-cea-608"

    goto :goto_15

    .line 211
    :goto_17
    new-instance v1, Lcom/google/android/gms/internal/ads/zzal;

    .line 215
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 216
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 217
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 218
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzal;->zzO(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 219
    invoke-virtual {v1, v8, v9}, Lcom/google/android/gms/internal/ads/zzal;->zzab(J)Lcom/google/android/gms/internal/ads/zzal;

    .line 220
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzal;->zzL(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzal;

    .line 221
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v0

    move-object/from16 v9, v31

    iput-object v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    move/from16 v18, v3

    move/from16 v45, v4

    move-object/from16 v19, v6

    move/from16 v25, v7

    move/from16 v20, v10

    move-object/from16 v33, v11

    move-object/from16 v21, v12

    move-object/from16 v34, v14

    move-object/from16 v28, v15

    move/from16 v7, v29

    move-object/from16 v1, v32

    const/4 v0, -0x1

    const/16 v17, 0x5

    const/16 v31, 0x0

    const/16 v39, 0x4

    move/from16 v32, v13

    const/4 v13, 0x3

    goto/16 :goto_48

    :cond_25
    :goto_18
    move-object/from16 v8, p4

    move/from16 v25, v7

    const/4 v0, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, -0x1

    const/16 v21, 0x3

    const/16 v22, 0x2

    const/16 v28, 0x8

    const/16 v31, 0x0

    move/from16 v7, p6

    .line 210
    invoke-static/range {v1 .. v10}, Lcom/google/android/gms/internal/ads/zzajw;->zzm(Lcom/google/android/gms/internal/ads/zzfu;IIIILjava/lang/String;ZLcom/google/android/gms/internal/ads/zzae;Lcom/google/android/gms/internal/ads/zzajs;I)V

    move/from16 v39, v0

    move/from16 v18, v3

    move/from16 v45, v4

    move-object/from16 v19, v6

    move-object/from16 v33, v11

    move/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v28, v15

    move/from16 v0, v20

    move/from16 v13, v21

    move/from16 v7, v29

    const/16 v17, 0x5

    move/from16 v20, v10

    move-object/from16 v21, v12

    goto/16 :goto_48

    :cond_26
    :goto_19
    move-object/from16 v8, p4

    move/from16 v25, v7

    move/from16 v7, v29

    const/16 v31, 0x0

    add-int/lit8 v0, v3, 0x10

    .line 45
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/16 v0, 0x10

    .line 46
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 47
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v0

    move-object/from16 v19, v6

    .line 48
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v6

    move/from16 v20, v10

    const/16 v10, 0x32

    .line 49
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v10

    move-object/from16 v21, v12

    const v12, 0x656e6376

    if-ne v2, v12, :cond_29

    .line 50
    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/ads/zzajw;->zzh(Lcom/google/android/gms/internal/ads/zzfu;II)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_28

    .line 51
    iget-object v12, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v8, :cond_27

    move/from16 v18, v3

    const/16 v22, 0x0

    goto :goto_1a

    :cond_27
    move/from16 v18, v3

    .line 52
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/gms/internal/ads/zzakq;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Ljava/lang/String;

    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/ads/zzae;->zzb(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzae;

    move-result-object v3

    move-object/from16 v22, v3

    .line 51
    :goto_1a
    iget-object v3, v9, Lcom/google/android/gms/internal/ads/zzajs;->zza:[Lcom/google/android/gms/internal/ads/zzakq;

    .line 53
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/internal/ads/zzakq;

    aput-object v2, v3, v20

    goto :goto_1b

    :cond_28
    move/from16 v18, v3

    move-object/from16 v22, v8

    :goto_1b
    move v2, v12

    .line 54
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    move v3, v2

    move-object/from16 v2, v22

    goto :goto_1c

    :cond_29
    move/from16 v18, v3

    move v3, v2

    move-object v2, v8

    :goto_1c
    const v12, 0x6d317620

    if-ne v3, v12, :cond_2a

    const-string v12, "video/mpeg"

    goto :goto_1d

    :cond_2a
    const v12, 0x48323633

    if-ne v3, v12, :cond_2b

    .line 186
    const-string v3, "video/3gpp"

    move/from16 v58, v12

    move-object v12, v3

    move/from16 v3, v58

    goto :goto_1d

    :cond_2b
    const/4 v12, 0x0

    :goto_1d
    const/high16 v22, 0x3f800000    # 1.0f

    move-object/from16 v35, v2

    move-object/from16 v33, v11

    move-object v2, v12

    move/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v28, v15

    move/from16 v12, v22

    move/from16 v29, v31

    const/4 v8, 0x0

    const/4 v11, -0x1

    const/4 v14, -0x1

    const/16 v22, 0x0

    const/16 v27, 0x0

    const/16 v30, -0x1

    const/16 v38, 0x0

    const/16 v42, 0x8

    const/16 v43, 0x8

    const/16 v44, -0x1

    move v15, v10

    const/4 v10, 0x0

    :goto_1e
    sub-int v13, v15, v18

    if-ge v13, v4, :cond_71

    .line 55
    invoke-virtual {v1, v15}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v13

    .line 56
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v45

    if-nez v45, :cond_2d

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v45

    move/from16 v46, v15

    sub-int v15, v45, v18

    if-ne v15, v4, :cond_2c

    goto/16 :goto_46

    :cond_2c
    move/from16 v15, v31

    goto :goto_1f

    :cond_2d
    move/from16 v46, v15

    move/from16 v15, v45

    :goto_1f
    if-lez v15, :cond_2e

    move/from16 v45, v4

    const/4 v4, 0x1

    goto :goto_20

    :cond_2e
    move/from16 v45, v4

    move/from16 v4, v31

    :goto_20
    move-object/from16 v47, v10

    .line 209
    const-string v10, "childAtomSize must be positive"

    .line 57
    invoke-static {v4, v10}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 58
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    const v10, 0x61766343

    if-ne v4, v10, :cond_31

    add-int/lit8 v13, v13, 0x8

    if-nez v2, :cond_2f

    const/4 v8, 0x1

    goto :goto_21

    :cond_2f
    move/from16 v8, v31

    :goto_21
    const/4 v10, 0x0

    .line 59
    invoke-static {v8, v10}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 60
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 61
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzacx;->zza(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzacx;

    move-result-object v2

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzacx;->zza:Ljava/util/List;

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzb:I

    iput v8, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzc:I

    if-nez v29, :cond_30

    iget v12, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzj:F

    move/from16 v8, v31

    goto :goto_22

    :cond_30
    const/4 v8, 0x1

    :goto_22
    iget-object v11, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzk:Ljava/lang/String;

    iget v13, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzg:I

    iget v14, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzh:I

    iget v10, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzi:I

    move-object/from16 v30, v4

    iget v4, v2, Lcom/google/android/gms/internal/ads/zzacx;->zze:I

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzacx;->zzf:I

    const-string v29, "video/avc"

    move/from16 v52, v0

    move/from16 v43, v2

    move/from16 v48, v3

    move/from16 v42, v4

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v40, v9

    move-object/from16 v2, v29

    move-object/from16 v38, v30

    const/4 v0, -0x1

    const/16 v17, 0x5

    const/16 v39, 0x4

    move/from16 v29, v8

    move-object v8, v11

    move v11, v13

    move/from16 v30, v14

    const/4 v13, 0x3

    move v14, v10

    :goto_23
    move-object/from16 v10, v47

    goto/16 :goto_45

    :cond_31
    const v10, 0x68766343

    if-ne v4, v10, :cond_34

    add-int/lit8 v13, v13, 0x8

    if-nez v2, :cond_32

    const/4 v8, 0x1

    goto :goto_24

    :cond_32
    move/from16 v8, v31

    :goto_24
    const/4 v10, 0x0

    .line 62
    invoke-static {v8, v10}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 63
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 64
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzaek;->zza(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzaek;

    move-result-object v2

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzaek;->zza:Ljava/util/List;

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzb:I

    iput v8, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzc:I

    if-nez v29, :cond_33

    iget v12, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzh:F

    move/from16 v8, v31

    goto :goto_25

    :cond_33
    const/4 v8, 0x1

    :goto_25
    iget-object v10, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzi:Ljava/lang/String;

    iget v11, v2, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    iget v13, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzf:I

    iget v14, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzg:I

    move-object/from16 v30, v4

    iget v4, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzc:I

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzaek;->zzd:I

    const-string v29, "video/hevc"

    move/from16 v52, v0

    move/from16 v43, v2

    move/from16 v48, v3

    move/from16 v42, v4

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v40, v9

    move-object/from16 v2, v29

    move-object/from16 v38, v30

    const/4 v0, -0x1

    const/16 v17, 0x5

    const/16 v39, 0x4

    move/from16 v29, v8

    move-object v8, v10

    move/from16 v30, v13

    move-object/from16 v10, v47

    :goto_26
    const/4 v13, 0x3

    goto/16 :goto_45

    :cond_34
    const v10, 0x64766343

    if-eq v4, v10, :cond_6f

    const v10, 0x64767643

    if-ne v4, v10, :cond_35

    goto/16 :goto_43

    :cond_35
    const v10, 0x76706343

    if-ne v4, v10, :cond_39

    if-nez v2, :cond_36

    const/4 v2, 0x1

    goto :goto_27

    :cond_36
    move/from16 v2, v31

    :goto_27
    const/4 v10, 0x0

    .line 66
    invoke-static {v2, v10}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    add-int/lit8 v13, v13, 0xc

    .line 67
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v10, 0x2

    .line 68
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 69
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v2

    shr-int/lit8 v4, v2, 0x4

    const/4 v11, 0x1

    and-int/2addr v2, v11

    .line 70
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v13

    .line 71
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v14

    .line 72
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzt;->zza(I)I

    move-result v13

    if-eq v11, v2, :cond_37

    move v2, v10

    goto :goto_28

    :cond_37
    move v2, v11

    :goto_28
    invoke-static {v14}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)I

    move-result v14

    const v11, 0x76703038

    if-ne v3, v11, :cond_38

    const-string v11, "video/x-vnd.on2.vp8"

    goto :goto_29

    :cond_38
    const-string v11, "video/x-vnd.on2.vp9"

    :goto_29
    move/from16 v52, v0

    move/from16 v30, v2

    move/from16 v48, v3

    move/from16 v42, v4

    move/from16 v43, v42

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v40, v9

    move-object v2, v11

    move v11, v13

    move-object/from16 v10, v47

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v17, 0x5

    const/16 v39, 0x4

    goto/16 :goto_45

    :cond_39
    const v10, 0x61763143

    move/from16 v48, v3

    const/4 v3, 0x0

    sget-object v3, Lcom/google/zxing/qrcode/decoder/UU/eYlN;->wcX:Ljava/lang/String;

    if-ne v4, v10, :cond_55

    add-int/lit8 v13, v13, 0x8

    .line 73
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    new-instance v2, Lcom/google/android/gms/internal/ads/zzr;

    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzr;-><init>()V

    new-instance v4, Lcom/google/android/gms/internal/ads/zzft;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v10

    .line 74
    array-length v11, v10

    invoke-direct {v4, v10, v11}, Lcom/google/android/gms/internal/ads/zzft;-><init>([BI)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v10

    const/16 v11, 0x8

    mul-int/2addr v10, v11

    .line 75
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzk(I)V

    const/4 v10, 0x1

    .line 76
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzn(I)V

    const/4 v13, 0x3

    .line 77
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v14

    const/4 v13, 0x6

    .line 78
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 79
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v13

    .line 80
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    const/16 v30, 0xa

    const/4 v10, 0x2

    if-ne v14, v10, :cond_3c

    if-eqz v13, :cond_3b

    const/4 v13, 0x1

    if-eq v13, v11, :cond_3a

    move/from16 v11, v30

    goto :goto_2a

    :cond_3a
    const/16 v11, 0xc

    .line 83
    :goto_2a
    invoke-virtual {v2, v11}, Lcom/google/android/gms/internal/ads/zzr;->zzf(I)Lcom/google/android/gms/internal/ads/zzr;

    .line 84
    invoke-virtual {v2, v11}, Lcom/google/android/gms/internal/ads/zzr;->zza(I)Lcom/google/android/gms/internal/ads/zzr;

    move v11, v13

    goto :goto_2c

    :cond_3b
    move v14, v10

    move/from16 v13, v31

    :cond_3c
    const/4 v11, 0x1

    if-gt v14, v10, :cond_3e

    if-eq v11, v13, :cond_3d

    const/16 v10, 0x8

    goto :goto_2b

    :cond_3d
    move/from16 v10, v30

    .line 81
    :goto_2b
    invoke-virtual {v2, v10}, Lcom/google/android/gms/internal/ads/zzr;->zzf(I)Lcom/google/android/gms/internal/ads/zzr;

    .line 82
    invoke-virtual {v2, v10}, Lcom/google/android/gms/internal/ads/zzr;->zza(I)Lcom/google/android/gms/internal/ads/zzr;

    :cond_3e
    :goto_2c
    const/16 v10, 0xd

    .line 85
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 86
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzl()V

    const/4 v13, 0x4

    .line 87
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v14

    if-eq v14, v11, :cond_3f

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v10, "Unsupported obu_type: "

    .line 88
    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    .line 90
    :cond_3f
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    if-eqz v11, :cond_40

    const-string v4, "Unsupported obu_extension_flag"

    .line 91
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    .line 93
    :cond_40
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    .line 94
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzl()V

    if-eqz v11, :cond_41

    const/16 v11, 0x8

    .line 95
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v14

    const/16 v11, 0x7f

    if-le v14, v11, :cond_41

    const-string v4, "Excessive obu_size"

    .line 138
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    :cond_41
    const/4 v11, 0x3

    .line 96
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v14

    .line 97
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzl()V

    .line 98
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    if-eqz v11, :cond_42

    const-string v4, "Unsupported reduced_still_picture_header"

    .line 99
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    .line 101
    :cond_42
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    if-eqz v11, :cond_43

    const-string v4, "Unsupported timing_info_present_flag"

    .line 102
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    .line 104
    :cond_43
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v11

    if-eqz v11, :cond_44

    const-string v4, "Unsupported initial_display_delay_present_flag"

    .line 105
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    goto/16 :goto_35

    :cond_44
    const/4 v3, 0x5

    .line 107
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v11

    move/from16 v10, v31

    :goto_2d
    if-gt v10, v11, :cond_46

    const/16 v13, 0xc

    .line 108
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 109
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v13

    const/4 v3, 0x7

    if-le v13, v3, :cond_45

    .line 110
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzl()V

    :cond_45
    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x5

    const/4 v13, 0x4

    goto :goto_2d

    .line 111
    :cond_46
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v3

    .line 112
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v10

    const/16 v41, 0x1

    add-int/lit8 v3, v3, 0x1

    .line 113
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    add-int/lit8 v10, v10, 0x1

    .line 114
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 115
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v3

    if-eqz v3, :cond_47

    const/4 v3, 0x7

    .line 116
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    :cond_47
    const/4 v3, 0x7

    .line 117
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 118
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v3

    if-eqz v3, :cond_48

    const/4 v10, 0x2

    .line 119
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 120
    :cond_48
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v10

    if-eqz v10, :cond_49

    const/4 v11, 0x1

    goto :goto_2e

    :cond_49
    const/4 v11, 0x1

    .line 121
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v10

    if-lez v10, :cond_4a

    .line 122
    :goto_2e
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v10

    if-nez v10, :cond_4a

    .line 123
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    :cond_4a
    const/4 v11, 0x3

    if-eqz v3, :cond_4b

    .line 124
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 125
    :cond_4b
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzft;->zzm(I)V

    .line 126
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v3

    const/4 v10, 0x2

    if-ne v14, v10, :cond_4c

    if-eqz v3, :cond_4e

    .line 127
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzl()V

    goto :goto_2f

    :cond_4c
    const/4 v10, 0x1

    if-ne v14, v10, :cond_4e

    :cond_4d
    move/from16 v3, v31

    goto :goto_30

    .line 128
    :cond_4e
    :goto_2f
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v3

    if-eqz v3, :cond_4d

    const/4 v3, 0x1

    .line 129
    :goto_30
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzft;->zzo()Z

    move-result v10

    if-eqz v10, :cond_54

    const/16 v10, 0x8

    .line 130
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v14

    .line 131
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v11

    .line 132
    invoke-virtual {v4, v10}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v39

    if-nez v3, :cond_51

    const/4 v3, 0x1

    if-ne v14, v3, :cond_52

    const/16 v10, 0xd

    if-ne v11, v10, :cond_50

    if-nez v39, :cond_4f

    move v4, v3

    move v14, v4

    goto :goto_33

    :cond_4f
    move v14, v3

    goto :goto_32

    :cond_50
    move v14, v3

    goto :goto_31

    :cond_51
    const/4 v3, 0x1

    :cond_52
    :goto_31
    move v10, v11

    .line 133
    :goto_32
    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzft;->zzd(I)I

    move-result v4

    .line 134
    :goto_33
    invoke-static {v14}, Lcom/google/android/gms/internal/ads/zzt;->zza(I)I

    move-result v11

    invoke-virtual {v2, v11}, Lcom/google/android/gms/internal/ads/zzr;->zzc(I)Lcom/google/android/gms/internal/ads/zzr;

    if-ne v4, v3, :cond_53

    const/4 v3, 0x1

    goto :goto_34

    :cond_53
    const/4 v3, 0x2

    .line 135
    :goto_34
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzr;->zzb(I)Lcom/google/android/gms/internal/ads/zzr;

    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)I

    move-result v3

    .line 136
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzr;->zzd(I)Lcom/google/android/gms/internal/ads/zzr;

    .line 137
    :cond_54
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    .line 89
    :goto_35
    iget v3, v2, Lcom/google/android/gms/internal/ads/zzt;->zzf:I

    iget v4, v2, Lcom/google/android/gms/internal/ads/zzt;->zze:I

    iget v10, v2, Lcom/google/android/gms/internal/ads/zzt;->zzd:I

    iget v11, v2, Lcom/google/android/gms/internal/ads/zzt;->zzi:I

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzt;->zzh:I

    const-string v14, "video/av01"

    move/from16 v52, v0

    move/from16 v42, v2

    move/from16 v30, v4

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v40, v9

    move/from16 v43, v11

    move/from16 v39, v13

    move-object v2, v14

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v17, 0x5

    move v14, v3

    move v11, v10

    goto/16 :goto_23

    :cond_55
    move v10, v13

    const/16 v17, 0x5

    const/16 v39, 0x4

    const v13, 0x636c6c69

    if-ne v4, v13, :cond_57

    if-nez v22, :cond_56

    .line 140
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzajw;->zzl()Ljava/nio/ByteBuffer;

    move-result-object v10

    goto :goto_36

    :cond_56
    move-object/from16 v10, v22

    :goto_36
    const/16 v3, 0x15

    .line 141
    invoke-virtual {v10, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 142
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v3

    invoke-virtual {v10, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 143
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v3

    invoke-virtual {v10, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move/from16 v52, v0

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v40, v9

    move-object/from16 v22, v10

    move-object/from16 v10, v47

    :goto_37
    const/4 v0, -0x1

    goto/16 :goto_26

    :cond_57
    const v13, 0x6d646376

    if-ne v4, v13, :cond_59

    if-nez v22, :cond_58

    .line 144
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzajw;->zzl()Ljava/nio/ByteBuffer;

    move-result-object v10

    goto :goto_38

    :cond_58
    move-object/from16 v10, v22

    .line 145
    :goto_38
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v3

    .line 146
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v4

    .line 147
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v13

    move-object/from16 v40, v9

    .line 148
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v9

    move/from16 v49, v7

    .line 149
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v7

    move/from16 v50, v12

    .line 150
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v12

    move/from16 v51, v6

    .line 151
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v6

    move/from16 v52, v0

    .line 152
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v0

    .line 153
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v53

    .line 154
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v55

    move-object/from16 v57, v8

    const/4 v8, 0x1

    .line 155
    invoke-virtual {v10, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 156
    invoke-virtual {v10, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 157
    invoke-virtual {v10, v12}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 158
    invoke-virtual {v10, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 159
    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 160
    invoke-virtual {v10, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 161
    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 162
    invoke-virtual {v10, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 163
    invoke-virtual {v10, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v3, 0x2710

    div-long v3, v53, v3

    long-to-int v0, v3

    int-to-short v0, v0

    .line 164
    invoke-virtual {v10, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v3, 0x2710

    div-long v3, v55, v3

    long-to-int v0, v3

    int-to-short v0, v0

    .line 165
    invoke-virtual {v10, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v22, v10

    :goto_39
    move-object/from16 v10, v47

    :goto_3a
    move/from16 v12, v50

    move-object/from16 v8, v57

    goto :goto_37

    :cond_59
    move/from16 v52, v0

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v57, v8

    move-object/from16 v40, v9

    move/from16 v50, v12

    const v0, 0x64323633

    if-ne v4, v0, :cond_5b

    if-nez v2, :cond_5a

    const/4 v8, 0x1

    goto :goto_3b

    :cond_5a
    move/from16 v8, v31

    :goto_3b
    const/4 v0, 0x0

    .line 166
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    const-string v2, "video/3gpp"

    goto :goto_39

    :cond_5b
    const/4 v0, 0x0

    const v6, 0x65736473

    if-ne v4, v6, :cond_5e

    if-nez v2, :cond_5c

    const/4 v8, 0x1

    goto :goto_3c

    :cond_5c
    move/from16 v8, v31

    .line 167
    :goto_3c
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 168
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzajw;->zzj(Lcom/google/android/gms/internal/ads/zzfu;I)Lcom/google/android/gms/internal/ads/zzajq;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzajq;->zzc(Lcom/google/android/gms/internal/ads/zzajq;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzajq;->zzd(Lcom/google/android/gms/internal/ads/zzajq;)[B

    move-result-object v3

    if-eqz v3, :cond_5d

    .line 169
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v3

    move-object/from16 v27, v0

    move-object/from16 v38, v3

    goto :goto_39

    :cond_5d
    move-object/from16 v27, v0

    goto :goto_39

    :cond_5e
    const v0, 0x70617370

    if-ne v4, v0, :cond_5f

    add-int/lit8 v13, v10, 0x8

    .line 170
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 171
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v0

    .line 172
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v3

    int-to-float v0, v0

    int-to-float v3, v3

    div-float/2addr v0, v3

    move v12, v0

    move-object/from16 v10, v47

    move-object/from16 v8, v57

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v29, 0x1

    goto/16 :goto_45

    :cond_5f
    const v0, 0x73763364

    if-ne v4, v0, :cond_62

    add-int/lit8 v13, v10, 0x8

    :goto_3d
    sub-int v0, v13, v10

    if-ge v0, v15, :cond_61

    .line 173
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 174
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v0

    add-int/2addr v0, v13

    .line 175
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v3

    const v4, 0x70726f6a

    if-ne v3, v4, :cond_60

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v3

    .line 176
    invoke-static {v3, v13, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object v10, v0

    goto/16 :goto_3a

    :cond_60
    move v13, v0

    goto :goto_3d

    :cond_61
    move/from16 v12, v50

    move-object/from16 v8, v57

    const/4 v0, -0x1

    const/4 v10, 0x0

    goto/16 :goto_26

    :cond_62
    const v0, 0x73743364

    if-ne v4, v0, :cond_67

    .line 177
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v0

    const/4 v13, 0x3

    .line 178
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    if-nez v0, :cond_6e

    .line 179
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v0

    if-eqz v0, :cond_66

    const/4 v10, 0x1

    if-eq v0, v10, :cond_65

    const/4 v10, 0x2

    if-eq v0, v10, :cond_64

    if-eq v0, v13, :cond_63

    goto/16 :goto_42

    :cond_63
    move/from16 v44, v13

    goto :goto_3e

    :cond_64
    move-object/from16 v10, v47

    move/from16 v12, v50

    move-object/from16 v8, v57

    const/4 v0, -0x1

    const/16 v44, 0x2

    goto/16 :goto_45

    :cond_65
    move-object/from16 v10, v47

    move/from16 v12, v50

    move-object/from16 v8, v57

    const/4 v0, -0x1

    const/16 v44, 0x1

    goto/16 :goto_45

    :cond_66
    move/from16 v44, v31

    :goto_3e
    move-object/from16 v10, v47

    move/from16 v12, v50

    move-object/from16 v8, v57

    const/4 v0, -0x1

    goto/16 :goto_45

    :cond_67
    const/4 v13, 0x3

    const v0, 0x636f6c72

    if-ne v4, v0, :cond_6e

    const/4 v0, -0x1

    if-ne v11, v0, :cond_70

    if-ne v14, v0, :cond_6d

    .line 180
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    const v6, 0x6e636c78

    if-eq v4, v6, :cond_69

    const v6, 0x6e636c63

    if-ne v4, v6, :cond_68

    goto :goto_3f

    .line 185
    :cond_68
    const-string v6, "Unsupported color type: "

    .line 186
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzajo;->zzf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    move v11, v0

    move v14, v11

    goto/16 :goto_44

    .line 181
    :cond_69
    :goto_3f
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v3

    .line 182
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v4

    const/4 v10, 0x2

    .line 183
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    const/16 v6, 0x13

    if-ne v15, v6, :cond_6b

    .line 184
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v6

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_6a

    const/16 v15, 0x13

    const/4 v8, 0x1

    goto :goto_40

    :cond_6a
    const/16 v15, 0x13

    :cond_6b
    move/from16 v8, v31

    .line 185
    :goto_40
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzt;->zza(I)I

    move-result v3

    const/4 v10, 0x1

    if-eq v10, v8, :cond_6c

    const/4 v7, 0x2

    goto :goto_41

    :cond_6c
    const/4 v7, 0x1

    :goto_41
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)I

    move-result v4

    move v11, v3

    move v14, v4

    move/from16 v30, v7

    goto :goto_44

    :cond_6d
    move v11, v0

    goto :goto_44

    :cond_6e
    :goto_42
    const/4 v0, -0x1

    goto :goto_44

    :cond_6f
    :goto_43
    move/from16 v52, v0

    move/from16 v48, v3

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v57, v8

    move-object/from16 v40, v9

    move/from16 v50, v12

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v17, 0x5

    const/16 v39, 0x4

    .line 65
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzado;->zza(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzado;

    move-result-object v3

    if-eqz v3, :cond_70

    iget-object v2, v3, Lcom/google/android/gms/internal/ads/zzado;->zza:Ljava/lang/String;

    const-string v3, "video/dolby-vision"

    move-object v8, v2

    move-object v2, v3

    move-object/from16 v10, v47

    move/from16 v12, v50

    goto :goto_45

    :cond_70
    :goto_44
    move-object/from16 v10, v47

    move/from16 v12, v50

    move-object/from16 v8, v57

    :goto_45
    add-int v15, v46, v15

    move-object/from16 v9, v40

    move/from16 v4, v45

    move/from16 v3, v48

    move/from16 v7, v49

    move/from16 v6, v51

    move/from16 v0, v52

    goto/16 :goto_1e

    :cond_71
    :goto_46
    move/from16 v52, v0

    move/from16 v45, v4

    move/from16 v51, v6

    move/from16 v49, v7

    move-object/from16 v57, v8

    move-object/from16 v40, v9

    move-object/from16 v47, v10

    move/from16 v50, v12

    const/4 v0, -0x1

    const/4 v13, 0x3

    const/16 v17, 0x5

    const/16 v39, 0x4

    if-nez v2, :cond_72

    move-object/from16 v9, v40

    move/from16 v7, v49

    goto/16 :goto_48

    .line 230
    :cond_72
    new-instance v3, Lcom/google/android/gms/internal/ads/zzal;

    .line 187
    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 188
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 189
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    move-object/from16 v8, v57

    .line 190
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzal;->zzz(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v2, v52

    .line 191
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzac(I)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v2, v51

    .line 192
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzI(I)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v12, v50

    .line 193
    invoke-virtual {v3, v12}, Lcom/google/android/gms/internal/ads/zzal;->zzT(F)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v7, v49

    .line 194
    invoke-virtual {v3, v7}, Lcom/google/android/gms/internal/ads/zzal;->zzW(I)Lcom/google/android/gms/internal/ads/zzal;

    move-object/from16 v10, v47

    .line 195
    invoke-virtual {v3, v10}, Lcom/google/android/gms/internal/ads/zzal;->zzU([B)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v2, v44

    .line 196
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzaa(I)Lcom/google/android/gms/internal/ads/zzal;

    move-object/from16 v2, v38

    .line 197
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzL(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzal;

    move-object/from16 v8, v35

    .line 198
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzal;->zzE(Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzal;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzr;

    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzr;-><init>()V

    .line 199
    invoke-virtual {v2, v11}, Lcom/google/android/gms/internal/ads/zzr;->zzc(I)Lcom/google/android/gms/internal/ads/zzr;

    move/from16 v4, v30

    .line 200
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzr;->zzb(I)Lcom/google/android/gms/internal/ads/zzr;

    .line 201
    invoke-virtual {v2, v14}, Lcom/google/android/gms/internal/ads/zzr;->zzd(I)Lcom/google/android/gms/internal/ads/zzr;

    if-eqz v22, :cond_73

    .line 202
    invoke-virtual/range {v22 .. v22}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    goto :goto_47

    :cond_73
    const/4 v4, 0x0

    :goto_47
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzr;->zze([B)Lcom/google/android/gms/internal/ads/zzr;

    move/from16 v4, v42

    .line 203
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzr;->zzf(I)Lcom/google/android/gms/internal/ads/zzr;

    move/from16 v4, v43

    .line 204
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzr;->zza(I)Lcom/google/android/gms/internal/ads/zzr;

    .line 205
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzr;->zzg()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    .line 206
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzA(Lcom/google/android/gms/internal/ads/zzt;)Lcom/google/android/gms/internal/ads/zzal;

    if-eqz v27, :cond_74

    invoke-static/range {v27 .. v27}, Lcom/google/android/gms/internal/ads/zzajq;->zza(Lcom/google/android/gms/internal/ads/zzajq;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/android/gms/internal/ads/zzgea;->zze(J)I

    move-result v2

    .line 207
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzx(I)Lcom/google/android/gms/internal/ads/zzal;

    invoke-static/range {v27 .. v27}, Lcom/google/android/gms/internal/ads/zzajq;->zzb(Lcom/google/android/gms/internal/ads/zzajq;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/android/gms/internal/ads/zzgea;->zze(J)I

    move-result v2

    .line 208
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzS(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 209
    :cond_74
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    move-object/from16 v9, v40

    iput-object v2, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    :goto_48
    add-int v3, v18, v45

    .line 230
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    add-int/lit8 v10, v20, 0x1

    move-object/from16 v0, p0

    move v2, v7

    move/from16 v3, v16

    move-object/from16 v6, v19

    move-object/from16 v12, v21

    move/from16 v7, v25

    move-object/from16 v15, v28

    move/from16 v13, v32

    move-object/from16 v11, v33

    move-object/from16 v14, v34

    const/16 v4, 0xc

    const/16 v8, 0x8

    goto/16 :goto_10

    :cond_75
    move/from16 v16, v3

    move-object/from16 v33, v11

    move-object/from16 v21, v12

    move/from16 v32, v13

    move-object/from16 v34, v14

    move-object/from16 v28, v15

    const/16 v31, 0x0

    if-nez p5, :cond_7b

    const v0, 0x65647473

    move-object/from16 v1, v34

    .line 231
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v0

    if-eqz v0, :cond_7c

    const v2, 0x656c7374

    .line 232
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v0

    if-nez v0, :cond_76

    const/4 v4, 0x0

    goto :goto_4c

    .line 244
    :cond_76
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v11, 0x8

    .line 233
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 234
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v2

    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzajo;->zze(I)I

    move-result v2

    .line 235
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v3

    new-array v4, v3, [J

    new-array v5, v3, [J

    move/from16 v6, v31

    :goto_49
    if-ge v6, v3, :cond_7a

    const/4 v10, 0x1

    if-ne v2, v10, :cond_77

    .line 236
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzv()J

    move-result-wide v7

    goto :goto_4a

    :cond_77
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v7

    :goto_4a
    aput-wide v7, v4, v6

    if-ne v2, v10, :cond_78

    .line 237
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzt()J

    move-result-wide v7

    goto :goto_4b

    :cond_78
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    int-to-long v7, v7

    :goto_4b
    aput-wide v7, v5, v6

    .line 238
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v7

    if-ne v7, v10, :cond_79

    const/4 v7, 0x2

    .line 239
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_49

    .line 238
    :cond_79
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported media rate."

    .line 252
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 240
    :cond_7a
    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    :goto_4c
    if-eqz v4, :cond_7c

    .line 241
    iget-object v0, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [J

    .line 242
    iget-object v2, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v4, v2

    check-cast v4, [J

    move-object/from16 v29, v0

    move-object/from16 v30, v4

    goto :goto_4d

    :cond_7b
    move-object/from16 v1, v34

    :cond_7c
    const/16 v29, 0x0

    const/16 v30, 0x0

    :goto_4d
    iget-object v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    if-nez v0, :cond_7d

    move-object/from16 v0, p7

    const/4 v4, 0x0

    goto :goto_4e

    :cond_7d
    move/from16 v18, v16

    new-instance v16, Lcom/google/android/gms/internal/ads/zzakp;

    invoke-static/range {v21 .. v21}, Lcom/google/android/gms/internal/ads/zzajv;->zza(Lcom/google/android/gms/internal/ads/zzajv;)I

    move-result v17

    move-object/from16 v0, v28

    .line 243
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    .line 244
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    iget-object v0, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    iget v2, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzd:I

    iget-object v3, v9, Lcom/google/android/gms/internal/ads/zzajs;->zza:[Lcom/google/android/gms/internal/ads/zzakq;

    iget v4, v9, Lcom/google/android/gms/internal/ads/zzajs;->zzc:I

    move-object/from16 v25, v0

    move/from16 v26, v2

    move-object/from16 v27, v3

    move/from16 v28, v4

    move-wide/from16 v21, v36

    invoke-direct/range {v16 .. v30}, Lcom/google/android/gms/internal/ads/zzakp;-><init>(IIJJJLcom/google/android/gms/internal/ads/zzan;I[Lcom/google/android/gms/internal/ads/zzakq;I[J[J)V

    move-object/from16 v0, p7

    move-object/from16 v4, v16

    .line 245
    :goto_4e
    invoke-interface {v0, v4}, Lcom/google/android/gms/internal/ads/zzfxu;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzakp;

    if-eqz v2, :cond_7e

    const v3, 0x6d646961

    .line 246
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v1

    .line 255
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v3, 0x6d696e66

    .line 247
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v1

    .line 254
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v3, 0x7374626c

    .line 248
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v1

    .line 253
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v3, p1

    .line 249
    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/ads/zzajw;->zzk(Lcom/google/android/gms/internal/ads/zzakp;Lcom/google/android/gms/internal/ads/zzajm;Lcom/google/android/gms/internal/ads/zzaej;)Lcom/google/android/gms/internal/ads/zzaks;

    move-result-object v1

    move-object/from16 v2, v33

    .line 250
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    :cond_7e
    move-object/from16 v3, p1

    move-object/from16 v2, v33

    :goto_4f
    add-int/lit8 v13, v32, 0x1

    move-object/from16 v0, p0

    move-object v11, v2

    goto/16 :goto_0

    .line 37
    :cond_7f
    const-string v0, "Malformed sample table (stbl) missing sample description (stsd)"

    const/4 v10, 0x0

    .line 251
    invoke-static {v0, v10}, Lcom/google/android/gms/internal/ads/zzch;->zza(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzch;

    move-result-object v0

    throw v0

    :cond_80
    move-object v2, v11

    return-object v2
.end method

.method public static zze(Lcom/google/android/gms/internal/ads/zzfu;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v0

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v1

    const v2, 0x68646c72    # 4.3148E24f

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x4

    .line 3
    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    return-void
.end method

.method private static zzf(Lcom/google/android/gms/internal/ads/zzfu;)I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    :goto_0
    const/16 v2, 0x80

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v0

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method private static zzg(Lcom/google/android/gms/internal/ads/zzfu;)I
    .locals 1

    const/16 v0, 0x10

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result p0

    return p0
.end method

.method private static zzh(Lcom/google/android/gms/internal/ads/zzfu;II)Landroid/util/Pair;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzch;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v1

    :goto_0
    sub-int v2, v1, p1

    move/from16 v4, p2

    if-ge v2, v4, :cond_11

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v2, :cond_0

    move v7, v5

    goto :goto_1

    :cond_0
    move v7, v6

    :goto_1
    const-string v8, "childAtomSize must be positive"

    .line 3
    invoke-static {v7, v8}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    const v8, 0x73696e66

    if-ne v7, v8, :cond_10

    add-int/lit8 v7, v1, 0x8

    const/4 v8, -0x1

    move v12, v6

    move v9, v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2
    sub-int v13, v7, v1

    const/4 v14, 0x4

    if-ge v13, v2, :cond_4

    .line 5
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v13

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v15

    const/16 v16, 0x0

    const v3, 0x66726d61

    if-ne v15, v3, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_3

    :cond_1
    const v3, 0x7363686d

    if-ne v15, v3, :cond_2

    .line 9
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 10
    sget-object v3, Lcom/google/android/gms/internal/ads/zzfxs;->zzc:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v14, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzA(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_2
    const v3, 0x73636869

    if-ne v15, v3, :cond_3

    move v9, v7

    move v12, v13

    :cond_3
    :goto_3
    add-int/2addr v7, v13

    goto :goto_2

    :cond_4
    const/16 v16, 0x0

    const-string v3, "cenc"

    .line 11
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cbc1"

    .line 12
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cens"

    .line 13
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cbcs"

    .line 14
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move-object/from16 v3, v16

    goto/16 :goto_c

    :cond_6
    :goto_4
    if-eqz v10, :cond_7

    move v3, v5

    goto :goto_5

    :cond_7
    move v3, v6

    :goto_5
    const-string v7, "frma atom is mandatory"

    .line 15
    invoke-static {v3, v7}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    if-eq v9, v8, :cond_8

    move v3, v5

    goto :goto_6

    :cond_8
    move v3, v6

    :goto_6
    const-string v7, "schi atom is mandatory"

    .line 16
    invoke-static {v3, v7}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    add-int/lit8 v3, v9, 0x8

    :goto_7
    sub-int v7, v3, v9

    if-ge v7, v12, :cond_d

    .line 17
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v8

    const v13, 0x74656e63

    if-ne v8, v13, :cond_c

    .line 20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzajo;->zze(I)I

    move-result v3

    .line 21
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    if-nez v3, :cond_9

    .line 22
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    move v14, v6

    move v15, v14

    goto :goto_8

    .line 23
    :cond_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v3

    and-int/lit16 v7, v3, 0xf0

    shr-int/2addr v7, v14

    and-int/lit8 v3, v3, 0xf

    move v15, v3

    move v14, v7

    .line 24
    :goto_8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v3

    if-ne v3, v5, :cond_a

    move-object v3, v10

    move v10, v5

    goto :goto_9

    :cond_a
    move-object v3, v10

    move v10, v6

    .line 25
    :goto_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v12

    const/16 v7, 0x10

    new-array v13, v7, [B

    .line 26
    invoke-virtual {v0, v13, v6, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    if-eqz v10, :cond_b

    if-nez v12, :cond_b

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v7

    new-array v8, v7, [B

    .line 28
    invoke-virtual {v0, v8, v6, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    move-object/from16 v16, v8

    :cond_b
    new-instance v9, Lcom/google/android/gms/internal/ads/zzakq;

    move-object v8, v3

    .line 29
    invoke-direct/range {v9 .. v16}, Lcom/google/android/gms/internal/ads/zzakq;-><init>(ZLjava/lang/String;I[BII[B)V

    move-object v3, v9

    goto :goto_a

    :cond_c
    move-object v8, v10

    add-int/2addr v3, v7

    goto :goto_7

    :cond_d
    move-object v8, v10

    move-object/from16 v3, v16

    :goto_a
    if-eqz v3, :cond_e

    goto :goto_b

    :cond_e
    move v5, v6

    :goto_b
    const-string v6, "tenc atom is mandatory"

    .line 30
    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 31
    sget v5, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    :goto_c
    if-nez v3, :cond_f

    goto :goto_d

    :cond_f
    return-object v3

    :cond_10
    :goto_d
    add-int/2addr v1, v2

    goto/16 :goto_0

    :cond_11
    const/16 v16, 0x0

    return-object v16
.end method

.method private static zzi(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzcd;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzD()S

    move-result v0

    const/4 v1, 0x2

    .line 2
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 3
    sget-object v1, Lcom/google/android/gms/internal/ads/zzfxs;->zzc:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzA(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2b

    .line 4
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x2d

    .line 5
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    .line 7
    :try_start_0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 8
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    new-instance v0, Lcom/google/android/gms/internal/ads/zzcd;

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/google/android/gms/internal/ads/zzcc;

    new-instance v4, Lcom/google/android/gms/internal/ads/zzgk;

    .line 9
    invoke-direct {v4, v2, p0}, Lcom/google/android/gms/internal/ads/zzgk;-><init>(FF)V

    aput-object v4, v3, v1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static zzj(Lcom/google/android/gms/internal/ads/zzfu;I)Lcom/google/android/gms/internal/ads/zzajq;
    .locals 9

    add-int/lit8 p1, p1, 0xc

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 p1, 0x1

    .line 2
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 3
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzajw;->zzf(Lcom/google/android/gms/internal/ads/zzfu;)I

    const/4 v0, 0x2

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v1

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :cond_0
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_1

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :cond_1
    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_2

    .line 8
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 9
    :cond_2
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 10
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzajw;->zzf(Lcom/google/android/gms/internal/ads/zzfu;)I

    .line 11
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v0

    .line 12
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzcg;->zzd(I)Ljava/lang/String;

    move-result-object v2

    const-string v0, "audio/mpeg"

    .line 13
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "audio/vnd.dts"

    .line 14
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "audio/vnd.dts.hd"

    .line 15
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x4

    .line 16
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 17
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v0

    .line 18
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v3

    .line 19
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 20
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzajw;->zzf(Lcom/google/android/gms/internal/ads/zzfu;)I

    move-result p1

    move-wide v4, v3

    .line 21
    new-array v3, p1, [B

    const/4 v6, 0x0

    .line 22
    invoke-virtual {p0, v3, v6, p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    const-wide/16 p0, 0x0

    cmp-long v6, v4, p0

    const-wide/16 v7, -0x1

    if-gtz v6, :cond_4

    move-wide v4, v7

    :cond_4
    cmp-long p0, v0, p0

    if-lez p0, :cond_5

    move-wide v6, v0

    goto :goto_0

    :cond_5
    move-wide v6, v7

    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/ads/zzajq;

    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzajq;-><init>(Ljava/lang/String;[BJJ)V

    return-object v1

    .line 15
    :cond_6
    :goto_1
    new-instance v1, Lcom/google/android/gms/internal/ads/zzajq;

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    move-wide v6, v4

    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzajq;-><init>(Ljava/lang/String;[BJJ)V

    return-object v1
.end method

.method private static zzk(Lcom/google/android/gms/internal/ads/zzakp;Lcom/google/android/gms/internal/ads/zzajm;Lcom/google/android/gms/internal/ads/zzaej;)Lcom/google/android/gms/internal/ads/zzaks;
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzch;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const v3, 0x7374737a

    .line 1
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-object v5, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzajt;

    .line 2
    invoke-direct {v6, v3, v5}, Lcom/google/android/gms/internal/ads/zzajt;-><init>(Lcom/google/android/gms/internal/ads/zzajn;Lcom/google/android/gms/internal/ads/zzan;)V

    goto :goto_0

    :cond_0
    const v3, 0x73747a32

    .line 3
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v3

    if-eqz v3, :cond_3b

    .line 118
    new-instance v6, Lcom/google/android/gms/internal/ads/zzaju;

    .line 5
    invoke-direct {v6, v3}, Lcom/google/android/gms/internal/ads/zzaju;-><init>(Lcom/google/android/gms/internal/ads/zzajn;)V

    .line 2
    :goto_0
    invoke-interface {v6}, Lcom/google/android/gms/internal/ads/zzajr;->zzb()I

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    new-array v2, v5, [J

    new-array v3, v5, [I

    new-array v4, v5, [J

    new-array v6, v5, [I

    const-wide/16 v7, 0x0

    move-object v5, v4

    const/4 v4, 0x0

    .line 6
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzakp;[J[II[J[IJ)V

    return-object v0

    :cond_1
    const v7, 0x7374636f

    .line 7
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v7

    if-nez v7, :cond_2

    const v7, 0x636f3634

    .line 8
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v7

    .line 130
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    move v9, v5

    :goto_1
    const v10, 0x73747363

    .line 9
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v10

    .line 129
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v11, 0x73747473

    .line 10
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v11

    .line 128
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v12, 0x73747373

    .line 11
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v12

    if-eqz v12, :cond_3

    iget-object v12, v12, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    goto :goto_2

    :cond_3
    move-object v12, v4

    :goto_2
    const v13, 0x63747473

    .line 12
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    goto :goto_3

    :cond_4
    move-object v0, v4

    :goto_3
    iget-object v11, v11, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    iget-object v10, v10, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    new-instance v13, Lcom/google/android/gms/internal/ads/zzajp;

    .line 13
    invoke-direct {v13, v10, v7, v9}, Lcom/google/android/gms/internal/ads/zzajp;-><init>(Lcom/google/android/gms/internal/ads/zzfu;Lcom/google/android/gms/internal/ads/zzfu;Z)V

    const/16 v7, 0xc

    .line 14
    invoke-virtual {v11, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 15
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v9

    const/4 v10, -0x1

    add-int/2addr v9, v10

    .line 16
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v14

    .line 17
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v15

    if-eqz v0, :cond_5

    .line 18
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v16

    goto :goto_4

    :cond_5
    move/from16 v16, v5

    :goto_4
    if-eqz v12, :cond_7

    .line 20
    invoke-virtual {v12, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 21
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v7

    if-lez v7, :cond_6

    .line 22
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v4

    add-int/2addr v4, v10

    move/from16 v17, v5

    goto :goto_6

    :cond_6
    move-object v12, v4

    move/from16 v17, v5

    goto :goto_5

    :cond_7
    move v7, v5

    move/from16 v17, v7

    :goto_5
    move v4, v10

    :goto_6
    invoke-interface {v6}, Lcom/google/android/gms/internal/ads/zzajr;->zza()I

    move-result v5

    const/16 v18, 0x1

    iget-object v8, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    .line 23
    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzan;->zzn:Ljava/lang/String;

    move-object/from16 v19, v6

    move/from16 p1, v7

    move/from16 v20, v10

    if-eq v5, v10, :cond_e

    const-string v10, "audio/raw"

    .line 24
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    const-string v10, "audio/g711-mlaw"

    .line 25
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    const-string v10, "audio/g711-alaw"

    .line 26
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    :cond_8
    if-nez v9, :cond_e

    if-nez v16, :cond_d

    if-nez p1, :cond_d

    iget v0, v13, Lcom/google/android/gms/internal/ads/zzajp;->zza:I

    new-array v4, v0, [J

    new-array v8, v0, [I

    .line 49
    :goto_7
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzajp;->zza()Z

    move-result v9

    if-eqz v9, :cond_9

    iget v9, v13, Lcom/google/android/gms/internal/ads/zzajp;->zzb:I

    iget-wide v10, v13, Lcom/google/android/gms/internal/ads/zzajp;->zzd:J

    .line 50
    aput-wide v10, v4, v9

    iget v10, v13, Lcom/google/android/gms/internal/ads/zzajp;->zzc:I

    .line 51
    aput v10, v8, v9

    goto :goto_7

    :cond_9
    int-to-long v9, v15

    const/16 v11, 0x2000

    .line 52
    div-int/2addr v11, v5

    move/from16 v12, v17

    move v13, v12

    :goto_8
    if-ge v12, v0, :cond_a

    .line 53
    aget v14, v8, v12

    .line 54
    sget v15, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    add-int/2addr v14, v11

    add-int/lit8 v14, v14, -0x1

    .line 55
    div-int/2addr v14, v11

    add-int/2addr v13, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 56
    :cond_a
    new-array v12, v13, [J

    .line 57
    new-array v14, v13, [I

    .line 58
    new-array v15, v13, [J

    .line 59
    new-array v13, v13, [I

    move/from16 v6, v17

    move v7, v6

    move/from16 v16, v7

    move/from16 v19, v16

    const-wide/16 v21, 0x0

    :goto_9
    if-ge v6, v0, :cond_c

    .line 60
    aget v20, v8, v6

    .line 61
    aget-wide v23, v4, v6

    move/from16 v25, v19

    move/from16 v19, v0

    move/from16 v0, v16

    move/from16 v16, v25

    move-wide/from16 v24, v23

    move-object/from16 v23, v4

    move/from16 v4, v20

    :goto_a
    if-lez v4, :cond_b

    .line 62
    invoke-static {v11, v4}, Ljava/lang/Math;->min(II)I

    move-result v20

    .line 63
    aput-wide v24, v12, v16

    move/from16 p1, v4

    mul-int v4, v5, v20

    .line 64
    aput v4, v14, v16

    .line 65
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    move/from16 v26, v5

    int-to-long v4, v7

    mul-long/2addr v4, v9

    .line 66
    aput-wide v4, v15, v16

    .line 67
    aput v18, v13, v16

    .line 68
    aget v4, v14, v16

    int-to-long v4, v4

    add-long v24, v24, v4

    add-int v7, v7, v20

    sub-int v4, p1, v20

    add-int/lit8 v16, v16, 0x1

    move/from16 v5, v26

    goto :goto_a

    :cond_b
    move/from16 v26, v5

    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v16

    move/from16 v16, v0

    move/from16 v0, v19

    move/from16 v19, v4

    move-object/from16 v4, v23

    goto :goto_9

    :cond_c
    int-to-long v4, v7

    mul-long/2addr v9, v4

    move-wide v4, v9

    goto/16 :goto_1c

    :cond_d
    const-wide/16 v21, 0x0

    move/from16 v9, v17

    goto :goto_b

    :cond_e
    const-wide/16 v21, 0x0

    .line 87
    :goto_b
    new-array v5, v3, [J

    new-array v6, v3, [I

    new-array v7, v3, [J

    new-array v8, v3, [I

    move/from16 v25, p1

    move-object/from16 p1, v0

    move/from16 v24, v9

    move-object/from16 v31, v11

    move/from16 v0, v17

    move v9, v0

    move v10, v9

    move/from16 v23, v10

    move/from16 v26, v23

    move-wide/from16 v27, v21

    move-wide/from16 v29, v27

    :goto_c
    const-string v11, "AtomParsers"

    if-ge v10, v3, :cond_1a

    move-wide/from16 v32, v27

    move/from16 v27, v18

    :goto_d
    if-nez v23, :cond_10

    .line 27
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzajp;->zza()Z

    move-result v27

    if-eqz v27, :cond_f

    move/from16 v28, v3

    iget-wide v2, v13, Lcom/google/android/gms/internal/ads/zzajp;->zzd:J

    move-wide/from16 v32, v2

    iget v2, v13, Lcom/google/android/gms/internal/ads/zzajp;->zzc:I

    move/from16 v23, v2

    move/from16 v3, v28

    goto :goto_d

    :cond_f
    move/from16 v2, v17

    goto :goto_e

    :cond_10
    move/from16 v2, v23

    :goto_e
    move/from16 v28, v3

    if-nez v27, :cond_11

    const-string v2, "Unexpected end of chunk data"

    .line 39
    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-static {v5, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    .line 41
    invoke-static {v6, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    .line 42
    invoke-static {v7, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    .line 43
    invoke-static {v8, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    move-object v12, v2

    move-object v6, v3

    move-object v15, v4

    move-object v13, v5

    move v3, v10

    goto/16 :goto_13

    :cond_11
    if-nez p1, :cond_12

    goto :goto_10

    :cond_12
    :goto_f
    if-nez v26, :cond_14

    if-lez v16, :cond_13

    add-int/lit8 v16, v16, -0x1

    .line 28
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v26

    .line 29
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v0

    goto :goto_f

    :cond_13
    move/from16 v26, v17

    :cond_14
    add-int/lit8 v26, v26, -0x1

    .line 30
    :goto_10
    aput-wide v32, v5, v10

    .line 31
    invoke-interface/range {v19 .. v19}, Lcom/google/android/gms/internal/ads/zzajr;->zzc()I

    move-result v3

    aput v3, v6, v10

    if-le v3, v9, :cond_15

    move v9, v3

    :cond_15
    move/from16 v23, v2

    int-to-long v2, v0

    add-long v2, v29, v2

    .line 32
    aput-wide v2, v7, v10

    if-nez v12, :cond_16

    move/from16 v2, v18

    goto :goto_11

    :cond_16
    move/from16 v2, v17

    .line 33
    :goto_11
    aput v2, v8, v10

    if-ne v10, v4, :cond_17

    .line 34
    aput v18, v8, v10

    add-int/lit8 v25, v25, -0x1

    if-lez v25, :cond_17

    .line 44
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move v4, v2

    :cond_17
    int-to-long v2, v15

    add-long v29, v29, v2

    add-int/lit8 v14, v14, -0x1

    if-nez v14, :cond_19

    if-lez v24, :cond_18

    .line 36
    invoke-virtual/range {v31 .. v31}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v2

    .line 37
    invoke-virtual/range {v31 .. v31}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v3

    add-int/lit8 v24, v24, -0x1

    move v14, v2

    move v15, v3

    goto :goto_12

    :cond_18
    move/from16 v14, v17

    .line 38
    :cond_19
    :goto_12
    aget v2, v6, v10

    int-to-long v2, v2

    add-long v2, v32, v2

    add-int/lit8 v23, v23, -0x1

    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v34, v2

    move/from16 v3, v28

    move-wide/from16 v27, v34

    goto/16 :goto_c

    :cond_1a
    move/from16 v28, v3

    move-object v12, v5

    move-object v15, v7

    move-object v13, v8

    :goto_13
    int-to-long v4, v0

    add-long v4, v29, v4

    if-eqz p1, :cond_1c

    :goto_14
    if-lez v16, :cond_1c

    .line 45
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v0

    if-eqz v0, :cond_1b

    move/from16 v0, v17

    goto :goto_15

    .line 46
    :cond_1b
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    add-int/lit8 v16, v16, -0x1

    goto :goto_14

    :cond_1c
    move/from16 v0, v18

    :goto_15
    if-nez v25, :cond_22

    if-nez v14, :cond_21

    if-nez v23, :cond_20

    if-nez v24, :cond_1f

    if-nez v26, :cond_1e

    if-nez v0, :cond_1d

    move/from16 p1, v3

    move/from16 v0, v17

    move v2, v0

    move v7, v2

    move v8, v7

    move v10, v8

    move v14, v10

    goto :goto_19

    :cond_1d
    move/from16 p1, v3

    move-wide/from16 v19, v4

    goto/16 :goto_1b

    :cond_1e
    move v10, v0

    move/from16 p1, v3

    move/from16 v0, v17

    move v2, v0

    move v7, v2

    move v14, v7

    goto :goto_18

    :cond_1f
    move v10, v0

    move/from16 p1, v3

    move/from16 v0, v17

    move v2, v0

    move v14, v2

    goto :goto_17

    :cond_20
    move v10, v0

    move/from16 p1, v3

    move/from16 v0, v17

    move v14, v0

    goto :goto_16

    :cond_21
    move v10, v0

    move/from16 p1, v3

    move/from16 v0, v17

    :goto_16
    move/from16 v2, v23

    :goto_17
    move/from16 v7, v24

    goto :goto_18

    :cond_22
    move v10, v0

    move/from16 p1, v3

    move/from16 v2, v23

    move/from16 v7, v24

    move/from16 v0, v25

    :goto_18
    move/from16 v8, v26

    .line 45
    :goto_19
    iget v3, v1, Lcom/google/android/gms/internal/ads/zzakp;->zza:I

    move-wide/from16 v19, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Inconsistent stbl box for track "

    .line 47
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": remainingSynchronizationSamples "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingSamplesInChunk "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingTimestampDeltaChanges "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 v0, v18

    if-eq v0, v10, :cond_23

    const-string v0, ", ctts invalid"

    goto :goto_1a

    .line 48
    :cond_23
    const-string v0, ""

    .line 47
    :goto_1a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v11, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1b
    move/from16 v3, p1

    move-object v14, v6

    move/from16 v16, v9

    move-wide/from16 v4, v19

    :goto_1c
    move-object v2, v12

    .line 68
    iget-wide v8, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    .line 69
    sget-object v10, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v6, 0xf4240

    .line 70
    invoke-static/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    const-wide/32 v9, 0xf4240

    if-nez v0, :cond_24

    iget-wide v3, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    .line 71
    invoke-static {v15, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzgd;->zzF([JJJ)V

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    move-object v6, v13

    move-object v3, v14

    move-object v5, v15

    move/from16 v4, v16

    .line 72
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzakp;[J[II[J[IJ)V

    return-object v0

    :cond_24
    move v7, v3

    move-wide/from16 v19, v4

    move-object v6, v13

    move-object v3, v14

    move-object v5, v15

    move/from16 v4, v16

    array-length v8, v0

    const/4 v11, 0x1

    if-ne v8, v11, :cond_28

    iget v8, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    if-ne v8, v11, :cond_28

    .line 73
    array-length v8, v5

    const/4 v11, 0x2

    if-lt v8, v11, :cond_28

    iget-object v11, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzi:[J

    .line 127
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    aget-wide v12, v11, v17

    .line 75
    aget-wide v23, v0, v17

    iget-wide v14, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    iget-wide v9, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    move-wide/from16 v27, v9

    move-wide/from16 v25, v14

    .line 76
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v9

    add-long/2addr v9, v12

    add-int/lit8 v0, v8, -0x1

    const/4 v11, 0x4

    .line 77
    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v11

    move/from16 v14, v17

    invoke-static {v14, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int/lit8 v8, v8, -0x4

    .line 78
    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 79
    aget-wide v15, v5, v14

    cmp-long v8, v15, v12

    if-gtz v8, :cond_28

    aget-wide v23, v5, v11

    cmp-long v8, v12, v23

    if-gez v8, :cond_28

    aget-wide v23, v5, v0

    cmp-long v0, v23, v9

    if-gez v0, :cond_28

    cmp-long v0, v9, v19

    if-gtz v0, :cond_28

    sub-long v23, v12, v15

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    .line 80
    iget v0, v0, Lcom/google/android/gms/internal/ads/zzan;->zzB:I

    int-to-long v11, v0

    iget-wide v13, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    move-wide/from16 v25, v11

    move-wide/from16 v27, v13

    .line 81
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v11

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    .line 82
    iget v0, v0, Lcom/google/android/gms/internal/ads/zzan;->zzB:I

    int-to-long v13, v0

    move-object/from16 p1, v2

    move-object v0, v3

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    sub-long v23, v19, v9

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    move-wide/from16 v27, v2

    move-wide/from16 v25, v13

    .line 83
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    cmp-long v8, v11, v21

    if-nez v8, :cond_26

    cmp-long v8, v2, v21

    if-eqz v8, :cond_25

    move-wide/from16 v11, v21

    goto :goto_1e

    :cond_25
    :goto_1d
    move-object/from16 v2, p1

    move-object v3, v0

    goto :goto_1f

    :cond_26
    :goto_1e
    const-wide/32 v8, 0x7fffffff

    cmp-long v10, v11, v8

    if-gtz v10, :cond_25

    cmp-long v8, v2, v8

    if-lez v8, :cond_27

    goto :goto_1d

    :cond_27
    long-to-int v7, v11

    move-object/from16 v8, p2

    .line 117
    iput v7, v8, Lcom/google/android/gms/internal/ads/zzaej;->zza:I

    long-to-int v2, v2

    iput v2, v8, Lcom/google/android/gms/internal/ads/zzaej;->zzb:I

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    const-wide/32 v7, 0xf4240

    .line 84
    invoke-static {v5, v7, v8, v2, v3}, Lcom/google/android/gms/internal/ads/zzgd;->zzF([JJJ)V

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    const/16 v17, 0x0

    .line 85
    aget-wide v7, v2, v17

    iget-wide v11, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzd:J

    sget-object v13, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v9, 0xf4240

    .line 86
    invoke-static/range {v7 .. v13}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    move-object v3, v0

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    move-object/from16 v2, p1

    .line 87
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzakp;[J[II[J[IJ)V

    return-object v0

    .line 83
    :cond_28
    :goto_1f
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    .line 88
    array-length v8, v0

    const/4 v11, 0x1

    if-ne v8, v11, :cond_2b

    const/16 v17, 0x0

    aget-wide v8, v0, v17

    cmp-long v0, v8, v21

    if-nez v0, :cond_2a

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzi:[J

    .line 126
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    aget-wide v7, v0, v17

    const/4 v0, 0x0

    .line 120
    :goto_20
    array-length v9, v5

    if-ge v0, v9, :cond_29

    .line 121
    aget-wide v9, v5, v0

    sub-long v11, v9, v7

    iget-wide v9, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    sget-object v17, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v13, 0xf4240

    move-wide v15, v9

    .line 122
    invoke-static/range {v11 .. v17}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v9

    .line 123
    aput-wide v9, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_29
    sub-long v9, v19, v7

    iget-wide v13, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    sget-object v15, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v11, 0xf4240

    .line 124
    invoke-static/range {v9 .. v15}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    .line 125
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzakp;[J[II[J[IJ)V

    return-object v0

    :cond_2a
    const/4 v8, 0x1

    :cond_2b
    iget v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    const/4 v11, 0x1

    if-ne v0, v11, :cond_2c

    const/4 v0, 0x1

    goto :goto_21

    :cond_2c
    const/4 v0, 0x0

    :goto_21
    iget-object v9, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzi:[J

    new-array v10, v8, [I

    new-array v8, v8, [I

    .line 118
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 125
    :goto_22
    iget-object v15, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    move/from16 p1, v4

    .line 89
    array-length v4, v15

    if-ge v14, v4, :cond_30

    move-object/from16 v16, v8

    move-object v4, v9

    .line 90
    aget-wide v8, v4, v14

    const-wide/16 v19, -0x1

    cmp-long v19, v8, v19

    if-eqz v19, :cond_2f

    .line 91
    aget-wide v23, v15, v14

    move/from16 v19, v14

    iget-wide v14, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    move-wide/from16 v25, v14

    iget-wide v14, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    move-wide/from16 v27, v14

    .line 92
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v14

    move-object/from16 p2, v4

    const/4 v4, 0x1

    .line 93
    invoke-static {v5, v8, v9, v4, v4}, Lcom/google/android/gms/internal/ads/zzgd;->zzc([JJZZ)I

    move-result v18

    aput v18, v10, v19

    add-long/2addr v8, v14

    const/4 v14, 0x0

    .line 94
    invoke-static {v5, v8, v9, v0, v14}, Lcom/google/android/gms/internal/ads/zzgd;->zza([JJZZ)I

    move-result v8

    aput v8, v16, v19

    .line 95
    :goto_23
    aget v8, v10, v19

    aget v9, v16, v19

    if-ge v8, v9, :cond_2d

    aget v15, v6, v8

    and-int/2addr v15, v4

    if-nez v15, :cond_2d

    add-int/lit8 v8, v8, 0x1

    .line 96
    aput v8, v10, v19

    const/4 v4, 0x1

    goto :goto_23

    :cond_2d
    sub-int v4, v9, v8

    add-int/2addr v11, v4

    if-eq v13, v8, :cond_2e

    const/4 v4, 0x1

    goto :goto_24

    :cond_2e
    move v4, v14

    :goto_24
    or-int/2addr v4, v12

    move v12, v4

    move v13, v9

    goto :goto_25

    :cond_2f
    move-object/from16 p2, v4

    move/from16 v19, v14

    const/4 v14, 0x0

    :goto_25
    add-int/lit8 v4, v19, 0x1

    move-object/from16 v9, p2

    move v14, v4

    move-object/from16 v8, v16

    move/from16 v4, p1

    goto :goto_22

    :cond_30
    move-object/from16 v16, v8

    const/4 v14, 0x0

    if-eq v11, v7, :cond_31

    const/4 v0, 0x1

    goto :goto_26

    :cond_31
    move v0, v14

    :goto_26
    or-int/2addr v0, v12

    if-eqz v0, :cond_32

    .line 97
    new-array v4, v11, [J

    goto :goto_27

    :cond_32
    move-object v4, v2

    :goto_27
    if-eqz v0, :cond_33

    .line 98
    new-array v7, v11, [I

    goto :goto_28

    :cond_33
    move-object v7, v3

    :goto_28
    const/4 v8, 0x1

    if-ne v8, v0, :cond_34

    move v8, v14

    goto :goto_29

    :cond_34
    move/from16 v8, p1

    :goto_29
    if-eqz v0, :cond_35

    .line 99
    new-array v13, v11, [I

    goto :goto_2a

    :cond_35
    move-object v13, v6

    .line 100
    :goto_2a
    new-array v9, v11, [J

    move v11, v8

    move v8, v14

    move-wide/from16 v23, v21

    :goto_2b
    iget-object v12, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    .line 101
    array-length v12, v12

    if-ge v14, v12, :cond_3a

    iget-object v12, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzi:[J

    .line 102
    aget-wide v19, v12, v14

    .line 103
    aget v12, v10, v14

    .line 104
    aget v15, v16, v14

    move/from16 p1, v0

    if-eqz v0, :cond_36

    sub-int v0, v15, v12

    .line 105
    invoke-static {v2, v12, v4, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    invoke-static {v3, v12, v7, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    invoke-static {v6, v12, v13, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_36
    :goto_2c
    if-ge v12, v15, :cond_39

    move-object v0, v2

    move-object/from16 v17, v3

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v25, 0xf4240

    move-wide/from16 v27, v2

    .line 108
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    .line 109
    aget-wide v25, v5, v12

    sub-long v27, v25, v19

    move-wide/from16 v25, v2

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzc:J

    sget-object v33, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v29, 0xf4240

    move-wide/from16 v31, v2

    .line 110
    invoke-static/range {v27 .. v33}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    move-object/from16 p2, v0

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    move-object/from16 v30, v4

    const/4 v4, 0x1

    if-eq v0, v4, :cond_37

    move-object v0, v5

    move-wide/from16 v4, v21

    .line 111
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_2d

    :cond_37
    move-object v0, v5

    move-wide/from16 v4, v21

    :goto_2d
    add-long v2, v25, v2

    .line 112
    aput-wide v2, v9, v8

    if-eqz p1, :cond_38

    .line 113
    aget v2, v7, v8

    if-le v2, v11, :cond_38

    .line 114
    aget v11, v17, v12

    :cond_38
    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, p2

    move-wide/from16 v21, v4

    move-object/from16 v3, v17

    move-object/from16 v4, v30

    move-object v5, v0

    goto :goto_2c

    :cond_39
    move-object/from16 p2, v2

    move-object/from16 v17, v3

    move-object/from16 v30, v4

    move-object v0, v5

    move-wide/from16 v4, v21

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzh:[J

    .line 115
    aget-wide v19, v2, v14

    add-long v23, v23, v19

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p2

    move-object/from16 v4, v30

    move-object v5, v0

    move/from16 v0, p1

    goto/16 :goto_2b

    :cond_3a
    move-object/from16 v30, v4

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzakp;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    const-wide/32 v25, 0xf4240

    move-wide/from16 v27, v2

    .line 116
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzgd;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    move-wide v4, v2

    move-object v3, v7

    move-wide v7, v4

    move-object v5, v9

    move v4, v11

    move-object v6, v13

    move-object/from16 v2, v30

    .line 117
    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzakp;[J[II[J[IJ)V

    return-object v0

    .line 3
    :cond_3b
    const-string v0, "Track has no sample table size information"

    .line 4
    invoke-static {v0, v4}, Lcom/google/android/gms/internal/ads/zzch;->zza(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzch;

    move-result-object v0

    throw v0
.end method

.method private static zzl()Ljava/nio/ByteBuffer;
    .locals 2

    const/16 v0, 0x19

    .line 1
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private static zzm(Lcom/google/android/gms/internal/ads/zzfu;IIIILjava/lang/String;ZLcom/google/android/gms/internal/ads/zzae;Lcom/google/android/gms/internal/ads/zzajs;I)V
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzch;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    add-int/lit8 v7, v1, 0x10

    .line 1
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v7, 0x6

    const/16 v8, 0x8

    if-eqz p6, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v10

    .line 3
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    const/4 v10, 0x0

    :goto_0
    const/16 v13, 0x20

    const/4 v14, 0x4

    const/4 v11, 0x2

    const/16 v17, 0x3

    const/4 v12, 0x1

    const/16 v9, 0x10

    if-eqz v10, :cond_a

    if-ne v10, v12, :cond_1

    goto :goto_2

    :cond_1
    if-ne v10, v11, :cond_46

    .line 11
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzt()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v19

    move/from16 v21, v11

    .line 13
    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    long-to-int v7, v11

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v10

    .line 15
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v11

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v12

    and-int/lit8 v19, v12, 0x1

    and-int/lit8 v12, v12, 0x2

    if-nez v19, :cond_8

    if-ne v11, v8, :cond_2

    move/from16 v9, v17

    goto :goto_1

    :cond_2
    if-ne v11, v9, :cond_4

    if-eqz v12, :cond_3

    const/high16 v9, 0x10000000

    goto :goto_1

    :cond_3
    move/from16 v9, v21

    goto :goto_1

    :cond_4
    const/16 v9, 0x18

    if-ne v11, v9, :cond_6

    if-eqz v12, :cond_5

    const/high16 v9, 0x50000000

    goto :goto_1

    :cond_5
    const/16 v9, 0x15

    goto :goto_1

    :cond_6
    if-ne v11, v13, :cond_9

    if-eqz v12, :cond_7

    const/high16 v9, 0x60000000

    goto :goto_1

    :cond_7
    const/16 v9, 0x16

    goto :goto_1

    :cond_8
    if-ne v11, v13, :cond_9

    move v9, v14

    goto :goto_1

    :cond_9
    const/4 v9, -0x1

    .line 18
    :goto_1
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    const/4 v11, 0x0

    goto :goto_3

    :cond_a
    :goto_2
    move/from16 v21, v11

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v8

    .line 6
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzn()I

    move-result v7

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v11

    add-int/lit8 v11, v11, -0x4

    .line 8
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v11

    const/4 v12, 0x1

    if-ne v10, v12, :cond_b

    .line 10
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :cond_b
    move v10, v8

    const/4 v9, -0x1

    :goto_3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v8

    const v12, 0x656e6361

    move/from16 v19, v13

    move/from16 v14, p1

    if-ne v14, v12, :cond_e

    .line 19
    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzajw;->zzh(Lcom/google/android/gms/internal/ads/zzfu;II)Landroid/util/Pair;

    move-result-object v14

    if-eqz v14, :cond_d

    .line 20
    iget-object v12, v14, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v5, :cond_c

    const/4 v13, 0x0

    goto :goto_4

    .line 21
    :cond_c
    iget-object v13, v14, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Lcom/google/android/gms/internal/ads/zzakq;

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Ljava/lang/String;

    invoke-virtual {v5, v13}, Lcom/google/android/gms/internal/ads/zzae;->zzb(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzae;

    move-result-object v5

    move-object v13, v5

    .line 20
    :goto_4
    iget-object v5, v6, Lcom/google/android/gms/internal/ads/zzajs;->zza:[Lcom/google/android/gms/internal/ads/zzakq;

    .line 22
    iget-object v14, v14, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v14, Lcom/google/android/gms/internal/ads/zzakq;

    aput-object v14, v5, p9

    goto :goto_5

    :cond_d
    move-object v13, v5

    .line 23
    :goto_5
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    goto :goto_6

    :cond_e
    move-object v13, v5

    move v12, v14

    :goto_6
    const v5, 0x61632d33

    const-string v14, "audio/mhm1"

    const-string v15, "audio/ac4"

    if-ne v12, v5, :cond_f

    const/4 v5, 0x0

    sget-object v5, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/vaX/eEqILO;->gcLXRDDwHB:Ljava/lang/String;

    goto/16 :goto_a

    :cond_f
    const v5, 0x65632d33

    if-ne v12, v5, :cond_10

    .line 129
    const-string v5, "audio/eac3"

    goto/16 :goto_a

    :cond_10
    const v5, 0x61632d34

    if-ne v12, v5, :cond_11

    move-object v5, v15

    goto/16 :goto_a

    :cond_11
    const v5, 0x64747363

    if-ne v12, v5, :cond_12

    const-string v5, "audio/vnd.dts"

    goto/16 :goto_a

    :cond_12
    const v5, 0x64747368

    if-eq v12, v5, :cond_26

    const v5, 0x6474736c

    if-ne v12, v5, :cond_13

    goto/16 :goto_9

    :cond_13
    const v5, 0x64747365

    if-ne v12, v5, :cond_14

    const-string v5, "audio/vnd.dts.hd;profile=lbr"

    goto/16 :goto_a

    :cond_14
    const v5, 0x64747378

    if-ne v12, v5, :cond_15

    const-string v5, "audio/vnd.dts.uhd;profile=p2"

    goto/16 :goto_a

    :cond_15
    const v5, 0x73616d72

    if-ne v12, v5, :cond_16

    const-string v5, "audio/3gpp"

    goto/16 :goto_a

    :cond_16
    const v5, 0x73617762

    if-ne v12, v5, :cond_17

    const-string v5, "audio/amr-wb"

    goto/16 :goto_a

    :cond_17
    const v5, 0x736f7774

    const-string v23, "audio/raw"

    if-ne v12, v5, :cond_19

    :goto_7
    move/from16 v9, v21

    :cond_18
    move-object/from16 v5, v23

    goto/16 :goto_a

    :cond_19
    const v5, 0x74776f73

    if-ne v12, v5, :cond_1a

    move-object/from16 v5, v23

    const/high16 v9, 0x10000000

    goto/16 :goto_a

    :cond_1a
    const v5, 0x6c70636d

    if-ne v12, v5, :cond_1b

    const/4 v5, -0x1

    if-ne v9, v5, :cond_18

    goto :goto_7

    :cond_1b
    const v5, 0x2e6d7032

    if-eq v12, v5, :cond_25

    const v5, 0x2e6d7033

    if-ne v12, v5, :cond_1c

    goto :goto_8

    :cond_1c
    const v5, 0x6d686131

    if-ne v12, v5, :cond_1d

    const-string v5, "audio/mha1"

    goto :goto_a

    :cond_1d
    const v5, 0x6d686d31

    if-ne v12, v5, :cond_1e

    move-object v5, v14

    goto :goto_a

    :cond_1e
    const v5, 0x616c6163

    if-ne v12, v5, :cond_1f

    const-string v5, "audio/alac"

    goto :goto_a

    :cond_1f
    const v5, 0x616c6177

    if-ne v12, v5, :cond_20

    const-string v5, "audio/g711-alaw"

    goto :goto_a

    :cond_20
    const v5, 0x756c6177

    if-ne v12, v5, :cond_21

    const-string v5, "audio/g711-mlaw"

    goto :goto_a

    :cond_21
    const v5, 0x4f707573

    if-ne v12, v5, :cond_22

    const-string v5, "audio/opus"

    goto :goto_a

    :cond_22
    const v5, 0x664c6143

    if-ne v12, v5, :cond_23

    const-string v5, "audio/flac"

    goto :goto_a

    :cond_23
    const v5, 0x6d6c7061

    if-ne v12, v5, :cond_24

    const-string v5, "audio/true-hd"

    goto :goto_a

    :cond_24
    const/4 v5, 0x0

    goto :goto_a

    :cond_25
    :goto_8
    const-string v5, "audio/mpeg"

    goto :goto_a

    :cond_26
    :goto_9
    const-string v5, "audio/vnd.dts.hd"

    :goto_a
    move/from16 v23, v9

    const/4 v1, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    :goto_b
    sub-int v9, v8, p2

    if-ge v9, v2, :cond_44

    .line 24
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v9

    if-lez v9, :cond_27

    const/4 v2, 0x1

    goto :goto_c

    :cond_27
    const/4 v2, 0x0

    :goto_c
    move-object/from16 p7, v12

    .line 26
    const-string v12, "childAtomSize must be positive"

    invoke-static {v2, v12}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v2

    move/from16 p9, v7

    const v7, 0x6d686143

    if-ne v2, v7, :cond_2a

    add-int/lit8 v2, v8, 0x8

    .line 28
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v12, 0x1

    .line 29
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v2

    .line 31
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 32
    invoke-static {v5, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28

    .line 33
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v7, "mhm1.%02X"

    invoke-static {v7, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_d

    .line 34
    :cond_28
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v7, "mha1.%02X"

    invoke-static {v7, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_d
    move-object v12, v2

    .line 35
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzq()I

    move-result v2

    new-array v7, v2, [B

    move-object/from16 p7, v12

    const/4 v12, 0x0

    .line 36
    invoke-virtual {v0, v7, v12, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    if-nez v1, :cond_29

    .line 37
    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    goto :goto_e

    .line 38
    :cond_29
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v7, v1}, Lcom/google/android/gms/internal/ads/zzgbc;->zzo(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    goto :goto_f

    :cond_2a
    const v7, 0x6d686150

    if-ne v2, v7, :cond_2e

    add-int/lit8 v2, v8, 0x8

    .line 39
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 40
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v2

    if-lez v2, :cond_2c

    new-array v7, v2, [B

    const/4 v12, 0x0

    .line 41
    invoke-virtual {v0, v7, v12, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    if-nez v1, :cond_2b

    .line 42
    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    :goto_e
    move-object/from16 v0, p7

    move/from16 v7, p9

    move/from16 p9, v8

    move/from16 v18, v9

    goto/16 :goto_1f

    .line 43
    :cond_2b
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1, v7}, Lcom/google/android/gms/internal/ads/zzgbc;->zzo(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    :goto_f
    move-object/from16 v0, p7

    move/from16 v7, p9

    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    goto/16 :goto_1f

    :cond_2c
    :goto_10
    move/from16 v7, p9

    :cond_2d
    :goto_11
    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    goto/16 :goto_1e

    :cond_2e
    const v7, 0x65736473

    if-eq v2, v7, :cond_3e

    if-eqz p6, :cond_33

    const v7, 0x77617665

    if-ne v2, v7, :cond_33

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v2

    if-lt v2, v8, :cond_2f

    const/4 v7, 0x1

    goto :goto_12

    :cond_2f
    const/4 v7, 0x0

    :goto_12
    move/from16 v25, v2

    const/4 v2, 0x0

    .line 93
    invoke-static {v7, v2}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    move/from16 v2, v25

    :goto_13
    sub-int v7, v2, v8

    if-ge v7, v9, :cond_32

    .line 94
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 95
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v7

    if-lez v7, :cond_30

    move/from16 v25, v2

    const/4 v2, 0x1

    goto :goto_14

    :cond_30
    move/from16 v25, v2

    const/4 v2, 0x0

    .line 96
    :goto_14
    invoke-static {v2, v12}, Lcom/google/android/gms/internal/ads/zzady;->zzb(ZLjava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v2

    move/from16 v26, v7

    const v7, 0x65736473

    if-eq v2, v7, :cond_31

    add-int v2, v25, v26

    goto :goto_13

    :cond_31
    move/from16 v7, p9

    move/from16 v2, v25

    goto/16 :goto_18

    :cond_32
    move/from16 v7, p9

    const/4 v2, -0x1

    goto/16 :goto_18

    :cond_33
    const v7, 0x64616333

    if-ne v2, v7, :cond_34

    add-int/lit8 v2, v8, 0x8

    .line 44
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 45
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v4, v13}, Lcom/google/android/gms/internal/ads/zzact;->zzc(Lcom/google/android/gms/internal/ads/zzfu;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    iput-object v2, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    goto :goto_10

    :cond_34
    const v7, 0x64656333

    if-ne v2, v7, :cond_35

    add-int/lit8 v2, v8, 0x8

    .line 46
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 47
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v4, v13}, Lcom/google/android/gms/internal/ads/zzact;->zzd(Lcom/google/android/gms/internal/ads/zzfu;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    iput-object v2, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    goto :goto_10

    :cond_35
    const v7, 0x64616334

    if-ne v2, v7, :cond_37

    add-int/lit8 v2, v8, 0x8

    .line 48
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 49
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    sget v7, Lcom/google/android/gms/internal/ads/zzacw;->zza:I

    const/4 v12, 0x1

    .line 50
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    .line 51
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v7

    and-int/lit8 v7, v7, 0x20

    new-instance v12, Lcom/google/android/gms/internal/ads/zzal;

    .line 52
    invoke-direct {v12}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 53
    invoke-virtual {v12, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzK(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 54
    invoke-virtual {v12, v15}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v2, v21

    .line 55
    invoke-virtual {v12, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzy(I)Lcom/google/android/gms/internal/ads/zzal;

    shr-int/lit8 v2, v7, 0x5

    const/4 v7, 0x1

    if-eq v7, v2, :cond_36

    const v2, 0xac44

    goto :goto_15

    :cond_36
    const v2, 0xbb80

    .line 56
    :goto_15
    invoke-virtual {v12, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzY(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 57
    invoke-virtual {v12, v13}, Lcom/google/android/gms/internal/ads/zzal;->zzE(Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzal;

    .line 58
    invoke-virtual {v12, v4}, Lcom/google/android/gms/internal/ads/zzal;->zzO(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 59
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    iput-object v2, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    move/from16 v7, p9

    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    const/16 v21, 0x2

    goto/16 :goto_1e

    :cond_37
    const v7, 0x646d6c70

    if-ne v2, v7, :cond_39

    if-lez v11, :cond_38

    move-object/from16 v0, p7

    move/from16 p9, v8

    move/from16 v18, v9

    move v7, v11

    const/4 v10, 0x2

    :goto_16
    const/4 v12, 0x0

    const/16 v21, 0x2

    goto/16 :goto_1f

    .line 18
    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid sample rate for Dolby TrueHD MLP stream: "

    .line 116
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-static {v0, v7}, Lcom/google/android/gms/internal/ads/zzch;->zza(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzch;

    move-result-object v0

    throw v0

    :cond_39
    const/4 v7, 0x0

    const v12, 0x64647473

    if-eq v2, v12, :cond_3d

    const v12, 0x75647473

    if-ne v2, v12, :cond_3a

    goto/16 :goto_17

    :cond_3a
    const v12, 0x644f7073

    if-ne v2, v12, :cond_3b

    add-int/lit8 v1, v8, 0x8

    add-int/lit8 v2, v9, -0x8

    .line 67
    sget-object v12, Lcom/google/android/gms/internal/ads/zzajw;->zza:[B

    .line 68
    array-length v7, v12

    add-int/2addr v7, v2

    invoke-static {v12, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    .line 69
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 70
    array-length v1, v12

    invoke-virtual {v0, v7, v1, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    .line 71
    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzaep;->zze([B)Ljava/util/List;

    move-result-object v1

    move-object/from16 v0, p7

    move/from16 v7, p9

    move/from16 p9, v8

    move/from16 v18, v9

    goto :goto_16

    :cond_3b
    const v7, 0x64664c61

    if-ne v2, v7, :cond_3c

    add-int/lit8 v1, v8, 0xc

    add-int/lit8 v2, v9, -0xc

    add-int/lit8 v7, v9, -0x8

    .line 72
    new-array v7, v7, [B

    const/16 v12, 0x66

    const/16 v18, 0x0

    .line 73
    aput-byte v12, v7, v18

    const/16 v12, 0x4c

    const/16 v22, 0x1

    .line 74
    aput-byte v12, v7, v22

    const/16 v12, 0x61

    const/16 v21, 0x2

    .line 75
    aput-byte v12, v7, v21

    const/16 v12, 0x43

    .line 76
    aput-byte v12, v7, v17

    .line 77
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v12, 0x4

    .line 78
    invoke-virtual {v0, v7, v12, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    .line 79
    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    goto/16 :goto_f

    :cond_3c
    const v7, 0x616c6163

    const/4 v12, 0x4

    const/16 v21, 0x2

    if-ne v2, v7, :cond_2c

    add-int/lit8 v1, v8, 0xc

    add-int/lit8 v2, v9, -0xc

    .line 80
    new-array v10, v2, [B

    .line 81
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    const/4 v1, 0x0

    .line 82
    invoke-virtual {v0, v10, v1, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzG([BII)V

    .line 83
    sget v1, Lcom/google/android/gms/internal/ads/zzes;->zza:I

    new-instance v1, Lcom/google/android/gms/internal/ads/zzfu;

    .line 84
    invoke-direct {v1, v10}, Lcom/google/android/gms/internal/ads/zzfu;-><init>([B)V

    const/16 v2, 0x9

    .line 85
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 86
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v2

    const/16 v7, 0x14

    .line 87
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 88
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzp()I

    move-result v1

    .line 89
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    .line 90
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 91
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 92
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v7

    move-object/from16 v0, p7

    move v10, v1

    move-object v1, v7

    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    move v7, v2

    goto/16 :goto_1f

    :cond_3d
    :goto_17
    const/4 v12, 0x4

    const/16 v21, 0x2

    .line 59
    new-instance v2, Lcom/google/android/gms/internal/ads/zzal;

    .line 60
    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 61
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 62
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 63
    invoke-virtual {v2, v10}, Lcom/google/android/gms/internal/ads/zzal;->zzy(I)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v7, p9

    .line 64
    invoke-virtual {v2, v7}, Lcom/google/android/gms/internal/ads/zzal;->zzY(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 65
    invoke-virtual {v2, v13}, Lcom/google/android/gms/internal/ads/zzal;->zzE(Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzal;

    .line 66
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzal;->zzO(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 67
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    iput-object v2, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    goto/16 :goto_11

    :cond_3e
    move/from16 v7, p9

    move v2, v8

    :goto_18
    const/4 v12, -0x1

    if-eq v2, v12, :cond_2d

    .line 98
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzajw;->zzj(Lcom/google/android/gms/internal/ads/zzfu;I)Lcom/google/android/gms/internal/ads/zzajq;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzajq;->zzc(Lcom/google/android/gms/internal/ads/zzajq;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzajq;->zzd(Lcom/google/android/gms/internal/ads/zzajq;)[B

    move-result-object v5

    if-eqz v5, :cond_43

    const-string v1, "audio/vorbis"

    .line 99
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    new-instance v1, Lcom/google/android/gms/internal/ads/zzfu;

    .line 100
    invoke-direct {v1, v5}, Lcom/google/android/gms/internal/ads/zzfu;-><init>([B)V

    const/4 v12, 0x1

    .line 101
    invoke-virtual {v1, v12}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    const/16 v27, 0x0

    :goto_19
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v22

    const/16 v12, 0xff

    if-lez v22, :cond_3f

    .line 102
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzf()I

    move-result v0

    if-ne v0, v12, :cond_3f

    const/4 v0, 0x1

    .line 103
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    move/from16 v0, v27

    add-int/lit16 v0, v0, 0xff

    move/from16 v27, v0

    const/4 v12, 0x1

    move-object/from16 v0, p0

    goto :goto_19

    :cond_3f
    move/from16 v0, v27

    .line 104
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v24

    add-int v0, v0, v24

    const/16 v28, 0x0

    :goto_1a
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v24

    move/from16 p9, v8

    if-lez v24, :cond_40

    .line 105
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzf()I

    move-result v8

    if-ne v8, v12, :cond_40

    const/4 v8, 0x1

    .line 106
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    move/from16 v8, v28

    add-int/lit16 v8, v8, 0xff

    move/from16 v28, v8

    move/from16 v8, p9

    goto :goto_1a

    :cond_40
    move/from16 v8, v28

    .line 107
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzm()I

    move-result v12

    add-int v28, v8, v12

    .line 108
    new-array v8, v0, [B

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v1

    const/4 v12, 0x0

    .line 109
    invoke-static {v5, v1, v8, v12, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v0

    array-length v0, v5

    add-int v1, v1, v28

    sub-int/2addr v0, v1

    move/from16 v18, v9

    .line 110
    new-array v9, v0, [B

    .line 111
    invoke-static {v5, v1, v9, v12, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 112
    invoke-static {v8, v9}, Lcom/google/android/gms/internal/ads/zzgbc;->zzo(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    goto :goto_1c

    :cond_41
    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    const-string v0, "audio/mp4a-latm"

    .line 113
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 114
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzacq;->zza([B)Lcom/google/android/gms/internal/ads/zzacp;

    move-result-object v0

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzacp;->zza:I

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzacp;->zzb:I

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzacp;->zzc:Ljava/lang/String;

    goto :goto_1b

    :cond_42
    move-object/from16 v0, p7

    .line 115
    :goto_1b
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v1

    goto :goto_1d

    :cond_43
    move/from16 p9, v8

    move/from16 v18, v9

    const/4 v12, 0x0

    :goto_1c
    move-object/from16 v0, p7

    :goto_1d
    move-object v5, v2

    goto :goto_1f

    :goto_1e
    move-object/from16 v0, p7

    :goto_1f
    add-int v8, p9, v18

    move/from16 v2, p3

    move-object v12, v0

    move-object/from16 v0, p0

    goto/16 :goto_b

    :cond_44
    move-object/from16 p7, v12

    .line 92
    iget-object v0, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    if-nez v0, :cond_46

    if-eqz v5, :cond_46

    new-instance v0, Lcom/google/android/gms/internal/ads/zzal;

    .line 117
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    .line 118
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzal;->zzJ(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 119
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzX(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    move-object/from16 v2, p7

    .line 120
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzz(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    .line 121
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzal;->zzy(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 122
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzal;->zzY(I)Lcom/google/android/gms/internal/ads/zzal;

    move/from16 v9, v23

    .line 123
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzal;->zzR(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 124
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzal;->zzL(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzal;

    .line 125
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzal;->zzE(Lcom/google/android/gms/internal/ads/zzae;)Lcom/google/android/gms/internal/ads/zzal;

    .line 126
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzal;->zzO(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzal;

    if-eqz v16, :cond_45

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzajq;->zza(Lcom/google/android/gms/internal/ads/zzajq;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgea;->zze(J)I

    move-result v1

    .line 127
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzal;->zzx(I)Lcom/google/android/gms/internal/ads/zzal;

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzajq;->zzb(Lcom/google/android/gms/internal/ads/zzajq;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgea;->zze(J)I

    move-result v1

    .line 128
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzal;->zzS(I)Lcom/google/android/gms/internal/ads/zzal;

    .line 129
    :cond_45
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v0

    iput-object v0, v6, Lcom/google/android/gms/internal/ads/zzajs;->zzb:Lcom/google/android/gms/internal/ads/zzan;

    :cond_46
    return-void
.end method
