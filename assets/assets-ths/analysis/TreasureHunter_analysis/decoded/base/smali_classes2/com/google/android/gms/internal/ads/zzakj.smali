.class public final Lcom/google/android/gms/internal/ads/zzakj;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzadu;
.implements Lcom/google/android/gms/internal/ads/zzaet;


# static fields
.field public static final zza:Lcom/google/android/gms/internal/ads/zzaea;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private zzA:I

.field private zzB:Lcom/google/android/gms/internal/ads/zzaie;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzalt;

.field private final zzc:I

.field private final zzd:Lcom/google/android/gms/internal/ads/zzfu;

.field private final zze:Lcom/google/android/gms/internal/ads/zzfu;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzfu;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzfu;

.field private final zzh:Ljava/util/ArrayDeque;

.field private final zzi:Lcom/google/android/gms/internal/ads/zzakn;

.field private final zzj:Ljava/util/List;

.field private zzk:Lcom/google/android/gms/internal/ads/zzgbc;

.field private zzl:I

.field private zzm:I

.field private zzn:J

.field private zzo:I

.field private zzp:Lcom/google/android/gms/internal/ads/zzfu;

.field private zzq:I

.field private zzr:I

.field private zzs:I

.field private zzt:I

.field private zzu:Z

.field private zzv:Lcom/google/android/gms/internal/ads/zzadx;

.field private zzw:[Lcom/google/android/gms/internal/ads/zzaki;

.field private zzx:[[J

.field private zzy:I

.field private zzz:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzakh;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzakh;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzakj;->zza:Lcom/google/android/gms/internal/ads/zzaea;

    return-void
.end method

.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzalt;->zza:Lcom/google/android/gms/internal/ads/zzalt;

    const/16 v1, 0x10

    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzakj;-><init>(Lcom/google/android/gms/internal/ads/zzalt;I)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzalt;I)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzb:Lcom/google/android/gms/internal/ads/zzalt;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgbc;->zzm()Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzk:Lcom/google/android/gms/internal/ads/zzgbc;

    const/4 p1, 0x4

    and-int/2addr p2, p1

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    iput p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    new-instance p2, Lcom/google/android/gms/internal/ads/zzakn;

    .line 3
    invoke-direct {p2}, Lcom/google/android/gms/internal/ads/zzakn;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzi:Lcom/google/android/gms/internal/ads/zzakn;

    new-instance p2, Ljava/util/ArrayList;

    .line 4
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzj:Ljava/util/List;

    .line 5
    new-instance p2, Lcom/google/android/gms/internal/ads/zzfu;

    const/16 v1, 0x10

    invoke-direct {p2, v1}, Lcom/google/android/gms/internal/ads/zzfu;-><init>(I)V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    new-instance p2, Ljava/util/ArrayDeque;

    .line 6
    invoke-direct {p2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    new-instance p2, Lcom/google/android/gms/internal/ads/zzfu;

    .line 7
    sget-object v1, Lcom/google/android/gms/internal/ads/zzgr;->zza:[B

    invoke-direct {p2, v1}, Lcom/google/android/gms/internal/ads/zzfu;-><init>([B)V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzd:Lcom/google/android/gms/internal/ads/zzfu;

    new-instance p2, Lcom/google/android/gms/internal/ads/zzfu;

    .line 8
    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/ads/zzfu;-><init>(I)V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzakj;->zze:Lcom/google/android/gms/internal/ads/zzfu;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzfu;

    .line 9
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzfu;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzq:I

    sget-object p1, Lcom/google/android/gms/internal/ads/zzadx;->zza:Lcom/google/android/gms/internal/ads/zzadx;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    new-array p1, v0, [Lcom/google/android/gms/internal/ads/zzaki;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    return-void
.end method

.method private static zzi(I)I
    .locals 1

    const v0, 0x68656963

    if-eq p0, v0, :cond_1

    const v0, 0x71742020

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method private static zzj(Lcom/google/android/gms/internal/ads/zzaks;J)I
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzaks;->zza(J)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzaks;->zzb(J)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private static zzk(Lcom/google/android/gms/internal/ads/zzaks;JJ)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzakj;->zzj(Lcom/google/android/gms/internal/ads/zzaks;J)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return-wide p3

    .line 2
    :cond_0
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzaks;->zzc:[J

    aget-wide p1, p0, p1

    .line 3
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private final zzl()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    return-void
.end method

.method private final zzm(J)V
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzch;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    :cond_0
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzajm;

    iget-wide v3, v1, Lcom/google/android/gms/internal/ads/zzajm;->zza:J

    cmp-long v1, v3, p1

    if-nez v1, :cond_1c

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/internal/ads/zzajm;

    .line 3
    iget v1, v3, Lcom/google/android/gms/internal/ads/zzajm;->zzd:I

    const v4, 0x6d6f6f76

    if-ne v1, v4, :cond_1b

    new-instance v1, Ljava/util/ArrayList;

    .line 4
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzA:I

    new-instance v5, Lcom/google/android/gms/internal/ads/zzaej;

    invoke-direct {v5}, Lcom/google/android/gms/internal/ads/zzaej;-><init>()V

    const v6, 0x75647461

    .line 5
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 6
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzajw;->zzb(Lcom/google/android/gms/internal/ads/zzajn;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v6

    .line 7
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzaej;->zzb(Lcom/google/android/gms/internal/ads/zzcd;)Z

    move-object v12, v6

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    :goto_1
    const v6, 0x6d657461

    .line 8
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzajm;->zza(I)Lcom/google/android/gms/internal/ads/zzajm;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 9
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzajw;->zza(Lcom/google/android/gms/internal/ads/zzajm;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v6

    move-object v13, v6

    goto :goto_2

    :cond_2
    const/4 v13, 0x0

    :goto_2
    new-instance v14, Lcom/google/android/gms/internal/ads/zzcd;

    const/4 v15, 0x1

    new-array v6, v15, [Lcom/google/android/gms/internal/ads/zzcc;

    const v7, 0x6d766864

    .line 10
    invoke-virtual {v3, v7}, Lcom/google/android/gms/internal/ads/zzajm;->zzb(I)Lcom/google/android/gms/internal/ads/zzajn;

    move-result-object v7

    .line 64
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v8, 0x0

    if-ne v4, v15, :cond_3

    move v9, v15

    goto :goto_3

    :cond_3
    move v9, v8

    .line 10
    :goto_3
    iget-object v4, v7, Lcom/google/android/gms/internal/ads/zzajn;->zza:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzajw;->zzc(Lcom/google/android/gms/internal/ads/zzfu;)Lcom/google/android/gms/internal/ads/zzgn;

    move-result-object v4

    aput-object v4, v6, v8

    move-object/from16 v16, v12

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v14, v11, v12, v6}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    and-int/2addr v4, v15

    if-eq v15, v4, :cond_4

    move v4, v8

    goto :goto_4

    :cond_4
    move v4, v8

    move v8, v15

    :goto_4
    new-instance v10, Lcom/google/android/gms/internal/ads/zzakg;

    invoke-direct {v10}, Lcom/google/android/gms/internal/ads/zzakg;-><init>()V

    move v7, v4

    move-object v4, v5

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    move/from16 v17, v7

    const/4 v7, 0x0

    move-wide/from16 v18, v11

    move/from16 v11, v17

    .line 11
    invoke-static/range {v3 .. v10}, Lcom/google/android/gms/internal/ads/zzajw;->zzd(Lcom/google/android/gms/internal/ads/zzajm;Lcom/google/android/gms/internal/ads/zzaej;JLcom/google/android/gms/internal/ads/zzae;ZZLcom/google/android/gms/internal/ads/zzfxu;)Ljava/util/List;

    move-result-object v3

    move v6, v11

    move v8, v6

    move-wide/from16 v9, v18

    const/4 v7, -0x1

    .line 12
    :goto_5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v12

    const-wide/16 v20, 0x0

    if-ge v8, v12, :cond_15

    .line 13
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzaks;

    move/from16 v17, v11

    .line 14
    iget v11, v12, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    if-nez v11, :cond_5

    move-object/from16 v23, v3

    move/from16 v26, v8

    const/4 v8, -0x1

    goto/16 :goto_e

    .line 15
    :cond_5
    iget-object v11, v12, Lcom/google/android/gms/internal/ads/zzaks;->zza:Lcom/google/android/gms/internal/ads/zzakp;

    move-object/from16 v23, v3

    iget-wide v2, v11, Lcom/google/android/gms/internal/ads/zzakp;->zze:J

    cmp-long v24, v2, v18

    if-eqz v24, :cond_6

    goto :goto_6

    .line 16
    :cond_6
    iget-wide v2, v12, Lcom/google/android/gms/internal/ads/zzaks;->zzh:J

    .line 17
    :goto_6
    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    new-instance v15, Lcom/google/android/gms/internal/ads/zzaki;

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    add-int/lit8 v25, v6, 0x1

    move/from16 v26, v8

    iget v8, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    .line 18
    invoke-interface {v5, v6, v8}, Lcom/google/android/gms/internal/ads/zzadx;->zzw(II)Lcom/google/android/gms/internal/ads/zzafa;

    move-result-object v5

    invoke-direct {v15, v11, v12, v5}, Lcom/google/android/gms/internal/ads/zzaki;-><init>(Lcom/google/android/gms/internal/ads/zzakp;Lcom/google/android/gms/internal/ads/zzaks;Lcom/google/android/gms/internal/ads/zzafa;)V

    iget-object v5, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    const-string v6, "audio/true-hd"

    .line 19
    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzan;->zzn:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 20
    iget v5, v12, Lcom/google/android/gms/internal/ads/zzaks;->zze:I

    mul-int/lit8 v5, v5, 0x10

    goto :goto_7

    .line 21
    :cond_7
    iget v5, v12, Lcom/google/android/gms/internal/ads/zzaks;->zze:I

    add-int/lit8 v5, v5, 0x1e

    .line 20
    :goto_7
    iget-object v6, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    .line 22
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzan;->zzb()Lcom/google/android/gms/internal/ads/zzal;

    move-result-object v6

    .line 23
    invoke-virtual {v6, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzP(I)Lcom/google/android/gms/internal/ads/zzal;

    iget v5, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    const/4 v8, 0x2

    if-ne v5, v8, :cond_a

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    and-int/lit8 v5, v5, 0x8

    if-eqz v5, :cond_9

    iget-object v5, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    const/4 v8, -0x1

    if-ne v7, v8, :cond_8

    const/4 v8, 0x1

    goto :goto_8

    :cond_8
    const/4 v8, 0x2

    .line 24
    :goto_8
    iget v5, v5, Lcom/google/android/gms/internal/ads/zzan;->zzg:I

    or-int/2addr v5, v8

    invoke-virtual {v6, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzV(I)Lcom/google/android/gms/internal/ads/zzal;

    :cond_9
    cmp-long v5, v2, v20

    if-lez v5, :cond_a

    .line 25
    iget v5, v12, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    if-lez v5, :cond_a

    long-to-float v2, v2

    int-to-float v3, v5

    const v5, 0x49742400    # 1000000.0f

    div-float/2addr v2, v5

    div-float/2addr v3, v2

    .line 26
    invoke-virtual {v6, v3}, Lcom/google/android/gms/internal/ads/zzal;->zzH(F)Lcom/google/android/gms/internal/ads/zzal;

    :cond_a
    iget v2, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    .line 27
    sget v3, Lcom/google/android/gms/internal/ads/zzakf;->zzb:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_b

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzaej;->zza()Z

    move-result v2

    if-eqz v2, :cond_b

    iget v2, v4, Lcom/google/android/gms/internal/ads/zzaej;->zza:I

    .line 28
    invoke-virtual {v6, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzF(I)Lcom/google/android/gms/internal/ads/zzal;

    iget v2, v4, Lcom/google/android/gms/internal/ads/zzaej;->zzb:I

    .line 29
    invoke-virtual {v6, v2}, Lcom/google/android/gms/internal/ads/zzal;->zzG(I)Lcom/google/android/gms/internal/ads/zzal;

    :cond_b
    iget v2, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzj:Ljava/util/List;

    const/4 v5, 0x3

    new-array v8, v5, [Lcom/google/android/gms/internal/ads/zzcd;

    .line 30
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v12, 0x0

    goto :goto_9

    .line 42
    :cond_c
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzj:Ljava/util/List;

    new-instance v12, Lcom/google/android/gms/internal/ads/zzcd;

    .line 30
    invoke-direct {v12, v3}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(Ljava/util/List;)V

    :goto_9
    aput-object v12, v8, v17

    const/16 v24, 0x1

    aput-object v16, v8, v24

    const/16 v22, 0x2

    aput-object v14, v8, v22

    new-instance v3, Lcom/google/android/gms/internal/ads/zzcd;

    move/from16 v12, v17

    new-array v5, v12, [Lcom/google/android/gms/internal/ads/zzcc;

    move-wide/from16 v27, v9

    move-object v10, v8

    move-wide/from16 v8, v18

    invoke-direct {v3, v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V

    if-eqz v13, :cond_10

    const/4 v5, 0x0

    .line 31
    :goto_a
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzcd;->zza()I

    move-result v12

    if-ge v5, v12, :cond_10

    .line 32
    invoke-virtual {v13, v5}, Lcom/google/android/gms/internal/ads/zzcd;->zzb(I)Lcom/google/android/gms/internal/ads/zzcc;

    move-result-object v12

    instance-of v8, v12, Lcom/google/android/gms/internal/ads/zzgh;

    if-eqz v8, :cond_f

    .line 33
    check-cast v12, Lcom/google/android/gms/internal/ads/zzgh;

    .line 34
    iget-object v8, v12, Lcom/google/android/gms/internal/ads/zzgh;->zza:Ljava/lang/String;

    const-string v9, "com.android.capture.fps"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    const/4 v8, 0x2

    if-ne v2, v8, :cond_d

    const/4 v8, 0x1

    new-array v9, v8, [Lcom/google/android/gms/internal/ads/zzcc;

    const/16 v17, 0x0

    aput-object v12, v9, v17

    .line 35
    invoke-virtual {v3, v9}, Lcom/google/android/gms/internal/ads/zzcd;->zzc([Lcom/google/android/gms/internal/ads/zzcc;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v3

    goto :goto_b

    :cond_d
    const/16 v17, 0x0

    goto :goto_b

    :cond_e
    const/4 v8, 0x1

    const/16 v17, 0x0

    new-array v9, v8, [Lcom/google/android/gms/internal/ads/zzcc;

    aput-object v12, v9, v17

    .line 36
    invoke-virtual {v3, v9}, Lcom/google/android/gms/internal/ads/zzcd;->zzc([Lcom/google/android/gms/internal/ads/zzcc;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v3

    :cond_f
    :goto_b
    add-int/lit8 v5, v5, 0x1

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_a

    :cond_10
    const/4 v2, 0x3

    const/4 v8, 0x0

    :goto_c
    if-ge v8, v2, :cond_11

    aget-object v5, v10, v8

    .line 37
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzcd;->zzd(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzcd;

    move-result-object v3

    add-int/lit8 v8, v8, 0x1

    goto :goto_c

    .line 38
    :cond_11
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzcd;->zza()I

    move-result v2

    if-lez v2, :cond_12

    .line 39
    invoke-virtual {v6, v3}, Lcom/google/android/gms/internal/ads/zzal;->zzQ(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzal;

    :cond_12
    iget-object v2, v15, Lcom/google/android/gms/internal/ads/zzaki;->zzc:Lcom/google/android/gms/internal/ads/zzafa;

    .line 40
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zzafa;->zzl(Lcom/google/android/gms/internal/ads/zzan;)V

    iget v2, v11, Lcom/google/android/gms/internal/ads/zzakp;->zzb:I

    const/4 v8, 0x2

    if-ne v2, v8, :cond_13

    const/4 v8, -0x1

    if-ne v7, v8, :cond_14

    .line 41
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    move v7, v2

    goto :goto_d

    :cond_13
    const/4 v8, -0x1

    .line 42
    :cond_14
    :goto_d
    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v6, v25

    move-wide/from16 v9, v27

    :goto_e
    add-int/lit8 v2, v26, 0x1

    move v8, v2

    move-object/from16 v3, v23

    const/4 v11, 0x0

    const/4 v15, 0x1

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_5

    :cond_15
    const/4 v8, -0x1

    .line 16
    iput v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzy:I

    iput-wide v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzz:J

    const/4 v4, 0x0

    new-array v2, v4, [Lcom/google/android/gms/internal/ads/zzaki;

    .line 43
    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/google/android/gms/internal/ads/zzaki;

    iput-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    .line 44
    array-length v2, v1

    new-array v3, v2, [[J

    new-array v4, v2, [I

    new-array v5, v2, [J

    new-array v2, v2, [Z

    const/4 v6, 0x0

    .line 45
    :goto_f
    array-length v7, v1

    if-ge v6, v7, :cond_16

    .line 46
    aget-object v7, v1, v6

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget v7, v7, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    new-array v7, v7, [J

    aput-object v7, v3, v6

    .line 47
    aget-object v7, v1, v6

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzaks;->zzf:[J

    const/16 v17, 0x0

    aget-wide v9, v7, v17

    aput-wide v9, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    :cond_16
    const/16 v17, 0x0

    move/from16 v6, v17

    .line 48
    :goto_10
    array-length v7, v1

    if-ge v6, v7, :cond_1a

    const-wide v9, 0x7fffffffffffffffL

    move-wide v10, v9

    move/from16 v7, v17

    move v9, v8

    .line 49
    :goto_11
    array-length v12, v1

    if-ge v7, v12, :cond_18

    .line 50
    aget-boolean v12, v2, v7

    if-nez v12, :cond_17

    aget-wide v12, v5, v7

    cmp-long v14, v12, v10

    if-gtz v14, :cond_17

    move v9, v7

    move-wide v10, v12

    :cond_17
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    .line 51
    :cond_18
    aget v7, v4, v9

    .line 52
    aget-object v10, v3, v9

    aput-wide v20, v10, v7

    .line 53
    aget-object v11, v1, v9

    iget-object v11, v11, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget-object v12, v11, Lcom/google/android/gms/internal/ads/zzaks;->zzd:[I

    aget v12, v12, v7

    int-to-long v12, v12

    add-long v20, v20, v12

    const/16 v24, 0x1

    add-int/lit8 v7, v7, 0x1

    .line 54
    aput v7, v4, v9

    .line 55
    array-length v10, v10

    if-ge v7, v10, :cond_19

    .line 56
    iget-object v10, v11, Lcom/google/android/gms/internal/ads/zzaks;->zzf:[J

    aget-wide v11, v10, v7

    aput-wide v11, v5, v9

    goto :goto_10

    .line 57
    :cond_19
    aput-boolean v24, v2, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    :cond_1a
    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzx:[[J

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    .line 58
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadx;->zzD()V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    .line 59
    invoke-interface {v1, v0}, Lcom/google/android/gms/internal/ads/zzadx;->zzO(Lcom/google/android/gms/internal/ads/zzaet;)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 60
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    const/4 v8, 0x2

    iput v8, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    goto/16 :goto_0

    :cond_1b
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 61
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 62
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzajm;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzajm;->zzc(Lcom/google/android/gms/internal/ads/zzajm;)V

    goto/16 :goto_0

    :cond_1c
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    const/4 v8, 0x2

    if-eq v1, v8, :cond_1d

    .line 63
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzakj;->zzl()V

    :cond_1d
    return-void
.end method


# virtual methods
.method public final zza()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzz:J

    return-wide v0
.end method

.method public final zzb(Lcom/google/android/gms/internal/ads/zzadv;Lcom/google/android/gms/internal/ads/zzaeq;)I
    .locals 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 73
    :cond_0
    :goto_0
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    const v4, 0x66747970

    const/4 v6, 0x4

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, -0x1

    const/16 v11, 0x8

    const/4 v12, 0x1

    if-eqz v3, :cond_24

    if-eq v3, v12, :cond_1b

    if-eq v3, v9, :cond_2

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzi:Lcom/google/android/gms/internal/ads/zzakn;

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzj:Ljava/util/List;

    invoke-virtual {v3, v1, v2, v4}, Lcom/google/android/gms/internal/ads/zzakn;->zza(Lcom/google/android/gms/internal/ads/zzadv;Lcom/google/android/gms/internal/ads/zzaeq;Ljava/util/List;)I

    iget-wide v1, v2, Lcom/google/android/gms/internal/ads/zzaeq;->zza:J

    cmp-long v1, v1, v7

    if-nez v1, :cond_1

    .line 74
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzakj;->zzl()V

    :cond_1
    return v12

    .line 35
    :cond_2
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v3

    iget v11, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzq:I

    if-ne v11, v10, :cond_c

    const-wide v16, 0x7fffffffffffffffL

    move/from16 v25, v10

    move/from16 v26, v25

    move/from16 v20, v12

    move/from16 v27, v20

    move-wide/from16 v18, v16

    move-wide/from16 v21, v18

    move-wide/from16 v23, v21

    const/4 v11, 0x0

    const-wide/32 v28, 0x40000

    :goto_1
    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    .line 36
    array-length v15, v14

    if-ge v11, v15, :cond_a

    .line 37
    aget-object v14, v14, v11

    .line 38
    iget v15, v14, Lcom/google/android/gms/internal/ads/zzaki;->zze:I

    .line 39
    iget-object v14, v14, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    move-wide/from16 v30, v7

    iget v7, v14, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    if-ne v15, v7, :cond_3

    goto :goto_6

    .line 40
    :cond_3
    iget-object v7, v14, Lcom/google/android/gms/internal/ads/zzaks;->zzc:[J

    aget-wide v32, v7, v15

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzx:[[J

    .line 41
    sget v8, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    aget-object v7, v7, v11

    aget-wide v14, v7, v15

    sub-long v32, v32, v3

    cmp-long v7, v32, v30

    if-ltz v7, :cond_5

    cmp-long v7, v32, v28

    if-ltz v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    move v7, v12

    :goto_3
    if-nez v7, :cond_6

    if-nez v27, :cond_7

    const/4 v8, 0x0

    goto :goto_4

    :cond_6
    move/from16 v8, v27

    :goto_4
    if-ne v7, v8, :cond_8

    cmp-long v27, v32, v23

    if-gez v27, :cond_8

    :cond_7
    move/from16 v27, v7

    move/from16 v26, v11

    move-wide/from16 v21, v14

    move-wide/from16 v23, v32

    goto :goto_5

    :cond_8
    move/from16 v27, v8

    :goto_5
    cmp-long v8, v14, v18

    if-gez v8, :cond_9

    move/from16 v20, v7

    move/from16 v25, v11

    move-wide/from16 v18, v14

    :cond_9
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v7, v30

    goto :goto_1

    :cond_a
    move-wide/from16 v30, v7

    cmp-long v7, v18, v16

    if-eqz v7, :cond_b

    if-eqz v20, :cond_b

    const-wide/32 v7, 0xa00000

    add-long v18, v18, v7

    cmp-long v7, v21, v18

    if-ltz v7, :cond_b

    move/from16 v11, v25

    goto :goto_7

    :cond_b
    move/from16 v11, v26

    :goto_7
    iput v11, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzq:I

    if-ne v11, v10, :cond_d

    return v10

    :cond_c
    move-wide/from16 v30, v7

    const-wide/32 v28, 0x40000

    :cond_d
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    .line 42
    aget-object v7, v7, v11

    .line 43
    iget-object v14, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzc:Lcom/google/android/gms/internal/ads/zzafa;

    .line 44
    iget v8, v7, Lcom/google/android/gms/internal/ads/zzaki;->zze:I

    .line 45
    iget-object v11, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget-object v15, v11, Lcom/google/android/gms/internal/ads/zzaks;->zzc:[J

    move/from16 v16, v9

    aget-wide v9, v15, v8

    .line 46
    iget-object v11, v11, Lcom/google/android/gms/internal/ads/zzaks;->zzd:[I

    aget v11, v11, v8

    .line 47
    iget-object v15, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzd:Lcom/google/android/gms/internal/ads/zzafb;

    sub-long v3, v9, v3

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    move-object/from16 v17, v14

    const/16 v24, 0x0

    int-to-long v13, v5

    add-long/2addr v3, v13

    cmp-long v5, v3, v30

    if-ltz v5, :cond_1a

    cmp-long v5, v3, v28

    if-ltz v5, :cond_e

    goto/16 :goto_c

    .line 48
    :cond_e
    iget-object v2, v7, Lcom/google/android/gms/internal/ads/zzaki;->zza:Lcom/google/android/gms/internal/ads/zzakp;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzakp;->zzg:I

    if-ne v2, v12, :cond_f

    const-wide/16 v9, 0x8

    add-long/2addr v3, v9

    add-int/lit8 v11, v11, -0x8

    :cond_f
    long-to-int v2, v3

    .line 49
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzadv;->zzk(I)V

    .line 50
    iget-object v2, v7, Lcom/google/android/gms/internal/ads/zzaki;->zza:Lcom/google/android/gms/internal/ads/zzakp;

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzakp;->zzj:I

    if-eqz v3, :cond_14

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zze:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v2

    .line 51
    aput-byte v24, v2, v24

    .line 52
    aput-byte v24, v2, v12

    .line 53
    aput-byte v24, v2, v16

    rsub-int/lit8 v4, v3, 0x4

    :goto_8
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    if-ge v5, v11, :cond_12

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    if-nez v5, :cond_11

    .line 54
    invoke-interface {v1, v2, v4, v3}, Lcom/google/android/gms/internal/ads/zzadv;->zzi([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    add-int/2addr v5, v3

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zze:Lcom/google/android/gms/internal/ads/zzfu;

    move/from16 v9, v24

    .line 55
    invoke-virtual {v5, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zze:Lcom/google/android/gms/internal/ads/zzfu;

    .line 56
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v5

    if-ltz v5, :cond_10

    .line 60
    iput v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzd:Lcom/google/android/gms/internal/ads/zzfu;

    .line 57
    invoke-virtual {v5, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzd:Lcom/google/android/gms/internal/ads/zzfu;

    move-object/from16 v14, v17

    .line 58
    invoke-interface {v14, v5, v6}, Lcom/google/android/gms/internal/ads/zzafa;->zzq(Lcom/google/android/gms/internal/ads/zzfu;I)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    add-int/2addr v5, v6

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    add-int/2addr v11, v4

    move/from16 v24, v9

    goto :goto_8

    .line 56
    :cond_10
    const-string v1, "Invalid NAL length"

    const/4 v2, 0x0

    .line 60
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzch;->zza(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzch;

    move-result-object v1

    throw v1

    :cond_11
    move-object/from16 v14, v17

    move/from16 v9, v24

    .line 59
    invoke-interface {v14, v1, v5, v9}, Lcom/google/android/gms/internal/ads/zzafa;->zzf(Lcom/google/android/gms/internal/ads/zzu;IZ)I

    move-result v5

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    add-int/2addr v9, v5

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    add-int/2addr v9, v5

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    sub-int/2addr v9, v5

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    const/16 v24, 0x0

    goto :goto_8

    :cond_12
    move-object/from16 v14, v17

    :cond_13
    move/from16 v18, v11

    goto :goto_a

    :cond_14
    move-object/from16 v14, v17

    .line 71
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzakp;->zzf:Lcom/google/android/gms/internal/ads/zzan;

    const-string v3, "audio/ac4"

    .line 61
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzan;->zzn:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    if-nez v2, :cond_15

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    .line 62
    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzacw;->zzb(ILcom/google/android/gms/internal/ads/zzfu;)V

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    const/4 v3, 0x7

    .line 63
    invoke-interface {v14, v2, v3}, Lcom/google/android/gms/internal/ads/zzafa;->zzq(Lcom/google/android/gms/internal/ads/zzfu;I)V

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    :cond_15
    add-int/lit8 v11, v11, 0x7

    goto :goto_9

    :cond_16
    if-eqz v15, :cond_17

    .line 64
    invoke-virtual {v15, v1}, Lcom/google/android/gms/internal/ads/zzafb;->zzd(Lcom/google/android/gms/internal/ads/zzadv;)V

    .line 63
    :cond_17
    :goto_9
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    if-ge v2, v11, :cond_13

    sub-int v2, v11, v2

    const/4 v9, 0x0

    .line 65
    invoke-interface {v14, v1, v2, v9}, Lcom/google/android/gms/internal/ads/zzafa;->zzf(Lcom/google/android/gms/internal/ads/zzu;IZ)I

    move-result v2

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    sub-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    goto :goto_9

    .line 66
    :goto_a
    iget-object v1, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzaks;->zzf:[J

    aget-wide v16, v2, v8

    .line 67
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzaks;->zzg:[I

    aget v1, v1, v8

    if-eqz v15, :cond_18

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v15

    move-object v15, v14

    move-object/from16 v14, v19

    move/from16 v19, v18

    move/from16 v18, v1

    .line 68
    invoke-virtual/range {v14 .. v21}, Lcom/google/android/gms/internal/ads/zzafb;->zzc(Lcom/google/android/gms/internal/ads/zzafa;JIIILcom/google/android/gms/internal/ads/zzaez;)V

    move-object v1, v14

    move-object v14, v15

    add-int/2addr v8, v12

    .line 69
    iget-object v2, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    if-ne v8, v2, :cond_19

    const/4 v2, 0x0

    .line 70
    invoke-virtual {v1, v14, v2}, Lcom/google/android/gms/internal/ads/zzafb;->zza(Lcom/google/android/gms/internal/ads/zzafa;Lcom/google/android/gms/internal/ads/zzaez;)V

    goto :goto_b

    :cond_18
    move-wide/from16 v15, v16

    move/from16 v17, v1

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 71
    invoke-interface/range {v14 .. v20}, Lcom/google/android/gms/internal/ads/zzafa;->zzs(JIIILcom/google/android/gms/internal/ads/zzaez;)V

    .line 72
    :cond_19
    :goto_b
    iget v1, v7, Lcom/google/android/gms/internal/ads/zzaki;->zze:I

    add-int/2addr v1, v12

    iput v1, v7, Lcom/google/android/gms/internal/ads/zzaki;->zze:I

    const/4 v1, -0x1

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzq:I

    const/4 v9, 0x0

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    return v9

    .line 47
    :cond_1a
    :goto_c
    iput-wide v9, v2, Lcom/google/android/gms/internal/ads/zzaeq;->zza:J

    return v12

    :cond_1b
    move/from16 v16, v9

    const-wide/32 v28, 0x40000

    .line 64
    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v9, v3

    sub-long/2addr v7, v9

    .line 24
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v9

    add-long/2addr v9, v7

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzp:Lcom/google/android/gms/internal/ads/zzfu;

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v5

    iget v13, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    long-to-int v7, v7

    .line 25
    invoke-interface {v1, v5, v13, v7}, Lcom/google/android/gms/internal/ads/zzadv;->zzi([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    if-ne v5, v4, :cond_1f

    iput-boolean v12, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzu:Z

    .line 26
    invoke-virtual {v3, v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    .line 27
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzakj;->zzi(I)I

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_d

    .line 28
    :cond_1c
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzfu;->zzL(I)V

    :cond_1d
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()I

    move-result v4

    if-lez v4, :cond_1e

    .line 29
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzakj;->zzi(I)I

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_d

    :cond_1e
    const/4 v4, 0x0

    .line 27
    :goto_d
    iput v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzA:I

    goto :goto_e

    .line 29
    :cond_1f
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 30
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_22

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 31
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzajm;

    new-instance v5, Lcom/google/android/gms/internal/ads/zzajn;

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    invoke-direct {v5, v6, v3}, Lcom/google/android/gms/internal/ads/zzajn;-><init>(ILcom/google/android/gms/internal/ads/zzfu;)V

    invoke-virtual {v4, v5}, Lcom/google/android/gms/internal/ads/zzajm;->zzd(Lcom/google/android/gms/internal/ads/zzajn;)V

    goto :goto_e

    :cond_20
    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzu:Z

    if-nez v3, :cond_21

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    const v4, 0x6d646174

    if-ne v3, v4, :cond_21

    iput v12, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzA:I

    :cond_21
    cmp-long v3, v7, v28

    if-gez v3, :cond_23

    long-to-int v3, v7

    .line 32
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zzadv;->zzk(I)V

    :cond_22
    :goto_e
    const/4 v13, 0x0

    goto :goto_f

    .line 33
    :cond_23
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v3

    add-long/2addr v3, v7

    iput-wide v3, v2, Lcom/google/android/gms/internal/ads/zzaeq;->zza:J

    move v13, v12

    .line 34
    :goto_f
    invoke-direct {v0, v9, v10}, Lcom/google/android/gms/internal/ads/zzakj;->zzm(J)V

    if-eqz v13, :cond_0

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    move/from16 v5, v16

    if-eq v3, v5, :cond_0

    return v12

    :cond_24
    move-wide/from16 v30, v7

    move v5, v9

    .line 33
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    if-nez v3, :cond_28

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v3

    const/4 v9, 0x0

    .line 1
    invoke-interface {v1, v3, v9, v11, v12}, Lcom/google/android/gms/internal/ads/zzadv;->zzn([BIIZ)Z

    move-result v3

    if-nez v3, :cond_27

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzA:I

    if-ne v1, v5, :cond_26

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    and-int/2addr v1, v5

    if-eqz v1, :cond_26

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    .line 75
    invoke-interface {v1, v9, v6}, Lcom/google/android/gms/internal/ads/zzadx;->zzw(II)Lcom/google/android/gms/internal/ads/zzafa;

    move-result-object v1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzB:Lcom/google/android/gms/internal/ads/zzaie;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v2, :cond_25

    const/4 v5, 0x0

    goto :goto_10

    .line 79
    :cond_25
    new-instance v5, Lcom/google/android/gms/internal/ads/zzcd;

    new-array v6, v12, [Lcom/google/android/gms/internal/ads/zzcc;

    aput-object v2, v6, v9

    .line 76
    invoke-direct {v5, v3, v4, v6}, Lcom/google/android/gms/internal/ads/zzcd;-><init>(J[Lcom/google/android/gms/internal/ads/zzcc;)V

    .line 75
    :goto_10
    new-instance v2, Lcom/google/android/gms/internal/ads/zzal;

    .line 77
    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzal;-><init>()V

    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzal;->zzQ(Lcom/google/android/gms/internal/ads/zzcd;)Lcom/google/android/gms/internal/ads/zzal;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzal;->zzad()Lcom/google/android/gms/internal/ads/zzan;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafa;->zzl(Lcom/google/android/gms/internal/ads/zzan;)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    .line 78
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadx;->zzD()V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzaes;

    move-wide/from16 v5, v30

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/google/android/gms/internal/ads/zzaes;-><init>(JJ)V

    .line 79
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzadx;->zzO(Lcom/google/android/gms/internal/ads/zzaet;)V

    :cond_26
    const/16 v22, -0x1

    return v22

    .line 76
    :cond_27
    iput v11, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    const/4 v9, 0x0

    .line 2
    invoke-virtual {v3, v9}, Lcom/google/android/gms/internal/ads/zzfu;->zzK(I)V

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    .line 3
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzu()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    .line 4
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzg()I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    :cond_28
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    const-wide/16 v7, 0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_29

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v3

    .line 5
    invoke-interface {v1, v3, v11, v11}, Lcom/google/android/gms/internal/ads/zzadv;->zzi([BII)V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    add-int/2addr v3, v11

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    .line 6
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzv()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    goto :goto_12

    :cond_29
    const-wide/16 v30, 0x0

    cmp-long v3, v5, v30

    if-nez v3, :cond_2c

    .line 7
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzd()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_2b

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    .line 8
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzajm;

    if-eqz v3, :cond_2a

    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzajm;->zza:J

    goto :goto_11

    :cond_2a
    move-wide v5, v7

    :cond_2b
    :goto_11
    cmp-long v3, v5, v7

    if-eqz v3, :cond_2c

    .line 9
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v7, v3

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    .line 6
    :cond_2c
    :goto_12
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v7, v3

    cmp-long v5, v5, v7

    if-ltz v5, :cond_36

    .line 80
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    const v6, 0x6d6f6f76

    const v7, 0x6d657461

    if-eq v5, v6, :cond_33

    const v6, 0x7472616b

    if-eq v5, v6, :cond_33

    const v6, 0x6d646961

    if-eq v5, v6, :cond_33

    const v6, 0x6d696e66

    if-eq v5, v6, :cond_33

    const v6, 0x7374626c

    if-eq v5, v6, :cond_33

    const v6, 0x65647473

    if-eq v5, v6, :cond_33

    if-ne v5, v7, :cond_2d

    goto/16 :goto_16

    :cond_2d
    const v6, 0x6d646864

    if-eq v5, v6, :cond_30

    const v6, 0x6d766864

    if-eq v5, v6, :cond_30

    const v6, 0x68646c72    # 4.3148E24f

    if-eq v5, v6, :cond_30

    const v6, 0x73747364

    if-eq v5, v6, :cond_30

    const v6, 0x73747473

    if-eq v5, v6, :cond_30

    const v6, 0x73747373

    if-eq v5, v6, :cond_30

    const v6, 0x63747473

    if-eq v5, v6, :cond_30

    const v6, 0x656c7374

    if-eq v5, v6, :cond_30

    const v6, 0x73747363

    if-eq v5, v6, :cond_30

    const v6, 0x7374737a

    if-eq v5, v6, :cond_30

    const v6, 0x73747a32

    if-eq v5, v6, :cond_30

    const v6, 0x7374636f

    if-eq v5, v6, :cond_30

    const v6, 0x636f3634

    if-eq v5, v6, :cond_30

    const v6, 0x746b6864

    if-eq v5, v6, :cond_30

    if-eq v5, v4, :cond_30

    const v4, 0x75647461

    if-eq v5, v4, :cond_30

    const v4, 0x6b657973

    if-eq v5, v4, :cond_30

    const v4, 0x696c7374

    if-ne v5, v4, :cond_2e

    goto :goto_13

    .line 23
    :cond_2e
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v3

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v5, v5

    sub-long v27, v3, v5

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    const v4, 0x6d707664

    if-ne v3, v4, :cond_2f

    add-long v31, v27, v5

    new-instance v24, Lcom/google/android/gms/internal/ads/zzaie;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    sub-long v33, v3, v5

    const-wide/16 v25, 0x0

    const-wide v29, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v24 .. v34}, Lcom/google/android/gms/internal/ads/zzaie;-><init>(JJJJJ)V

    move-object/from16 v3, v24

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzB:Lcom/google/android/gms/internal/ads/zzaie;

    :cond_2f
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzp:Lcom/google/android/gms/internal/ads/zzfu;

    iput v12, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    goto/16 :goto_0

    :cond_30
    :goto_13
    if-ne v3, v11, :cond_31

    move v3, v12

    goto :goto_14

    :cond_31
    const/4 v3, 0x0

    .line 19
    :goto_14
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzeq;->zzf(Z)V

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_32

    move v3, v12

    goto :goto_15

    :cond_32
    const/4 v3, 0x0

    .line 20
    :goto_15
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzeq;->zzf(Z)V

    .line 21
    new-instance v3, Lcom/google/android/gms/internal/ads/zzfu;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    long-to-int v4, v4

    invoke-direct {v3, v4}, Lcom/google/android/gms/internal/ads/zzfu;-><init>(I)V

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzg:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v5

    const/4 v9, 0x0

    .line 22
    invoke-static {v4, v9, v5, v9, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzp:Lcom/google/android/gms/internal/ads/zzfu;

    iput v12, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    goto/16 :goto_0

    .line 10
    :cond_33
    :goto_16
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzf()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    add-long/2addr v3, v5

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v8, v8

    cmp-long v5, v5, v8

    if-eqz v5, :cond_34

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    if-ne v5, v7, :cond_34

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    .line 11
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzfu;->zzH(I)V

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzM()[B

    move-result-object v5

    const/4 v6, 0x0

    .line 12
    invoke-interface {v1, v5, v6, v11}, Lcom/google/android/gms/internal/ads/zzadv;->zzh([BII)V

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    .line 13
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzajw;->zze(Lcom/google/android/gms/internal/ads/zzfu;)V

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzf:Lcom/google/android/gms/internal/ads/zzfu;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzd()I

    move-result v5

    .line 14
    invoke-interface {v1, v5}, Lcom/google/android/gms/internal/ads/zzadv;->zzk(I)V

    .line 15
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzadv;->zzj()V

    :cond_34
    sub-long/2addr v3, v8

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzajm;

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzm:I

    .line 16
    invoke-direct {v6, v7, v3, v4}, Lcom/google/android/gms/internal/ads/zzajm;-><init>(IJ)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzn:J

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-nez v5, :cond_35

    .line 17
    invoke-direct {v0, v3, v4}, Lcom/google/android/gms/internal/ads/zzakj;->zzm(J)V

    goto/16 :goto_0

    .line 18
    :cond_35
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzakj;->zzl()V

    goto/16 :goto_0

    .line 6
    :cond_36
    const-string v1, "Atom size less than header length (unsupported)."

    .line 80
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzch;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzch;

    move-result-object v1

    throw v1
.end method

.method public final synthetic zzc()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzk:Lcom/google/android/gms/internal/ads/zzgbc;

    return-object v0
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzadx;)V
    .locals 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzb:Lcom/google/android/gms/internal/ads/zzalt;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzalw;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/ads/zzalw;-><init>(Lcom/google/android/gms/internal/ads/zzadx;Lcom/google/android/gms/internal/ads/zzalt;)V

    move-object p1, v1

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzv:Lcom/google/android/gms/internal/ads/zzadx;

    return-void
.end method

.method public final zze(JJ)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzo:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzq:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzr:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzs:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzt:I

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-nez p1, :cond_1

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzl:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzakj;->zzl()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzi:Lcom/google/android/gms/internal/ads/zzakn;

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzakn;->zzb()V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzj:Ljava/util/List;

    .line 4
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    .line 5
    array-length p2, p1

    :goto_0
    if-ge v0, p2, :cond_4

    aget-object v2, p1, v0

    .line 6
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    .line 7
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzaks;->zza(J)I

    move-result v4

    if-ne v4, v1, :cond_2

    .line 8
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzaks;->zzb(J)I

    move-result v4

    .line 9
    :cond_2
    iput v4, v2, Lcom/google/android/gms/internal/ads/zzaki;->zze:I

    .line 10
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzaki;->zzd:Lcom/google/android/gms/internal/ads/zzafb;

    if-eqz v2, :cond_3

    .line 11
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzafb;->zzb()V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final zzf(Lcom/google/android/gms/internal/ads/zzadv;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzc:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzako;->zzb(Lcom/google/android/gms/internal/ads/zzadv;Z)Lcom/google/android/gms/internal/ads/zzaex;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgbc;->zzn(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgbc;->zzm()Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzk:Lcom/google/android/gms/internal/ads/zzgbc;

    if-nez p1, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method public final zzg(J)Lcom/google/android/gms/internal/ads/zzaer;
    .locals 12

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    array-length v1, v0

    if-nez v1, :cond_0

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaer;

    sget-object p2, Lcom/google/android/gms/internal/ads/zzaeu;->zza:Lcom/google/android/gms/internal/ads/zzaeu;

    invoke-direct {p1, p2, p2}, Lcom/google/android/gms/internal/ads/zzaer;-><init>(Lcom/google/android/gms/internal/ads/zzaeu;Lcom/google/android/gms/internal/ads/zzaeu;)V

    return-object p1

    :cond_0
    iget v1, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzy:I

    const/4 v2, -0x1

    const-wide/16 v3, -0x1

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v1, v2, :cond_3

    .line 2
    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    .line 3
    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzakj;->zzj(Lcom/google/android/gms/internal/ads/zzaks;J)I

    move-result v1

    if-ne v1, v2, :cond_1

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaer;

    sget-object p2, Lcom/google/android/gms/internal/ads/zzaeu;->zza:Lcom/google/android/gms/internal/ads/zzaeu;

    invoke-direct {p1, p2, p2}, Lcom/google/android/gms/internal/ads/zzaer;-><init>(Lcom/google/android/gms/internal/ads/zzaeu;Lcom/google/android/gms/internal/ads/zzaeu;)V

    return-object p1

    .line 4
    :cond_1
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzaks;->zzf:[J

    aget-wide v8, v7, v1

    .line 5
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzaks;->zzc:[J

    aget-wide v10, v7, v1

    cmp-long v7, v8, p1

    if-gez v7, :cond_2

    .line 6
    iget v7, v0, Lcom/google/android/gms/internal/ads/zzaks;->zzb:I

    add-int/2addr v7, v2

    if-ge v1, v7, :cond_2

    .line 7
    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzaks;->zzb(J)I

    move-result p1

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_2

    .line 8
    iget-object p2, v0, Lcom/google/android/gms/internal/ads/zzaks;->zzf:[J

    aget-wide v1, p2, p1

    .line 9
    iget-object p2, v0, Lcom/google/android/gms/internal/ads/zzaks;->zzc:[J

    aget-wide p1, p2, p1

    move-wide v3, p1

    goto :goto_0

    :cond_2
    move-wide v1, v5

    :goto_0
    move-wide p1, v8

    goto :goto_1

    :cond_3
    const-wide v10, 0x7fffffffffffffffL

    move-wide v1, v5

    :goto_1
    const/4 v0, 0x0

    :goto_2
    iget-object v7, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzw:[Lcom/google/android/gms/internal/ads/zzaki;

    .line 10
    array-length v8, v7

    if-ge v0, v8, :cond_6

    iget v8, p0, Lcom/google/android/gms/internal/ads/zzakj;->zzy:I

    if-eq v0, v8, :cond_5

    .line 11
    aget-object v7, v7, v0

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzaki;->zzb:Lcom/google/android/gms/internal/ads/zzaks;

    .line 12
    invoke-static {v7, p1, p2, v10, v11}, Lcom/google/android/gms/internal/ads/zzakj;->zzk(Lcom/google/android/gms/internal/ads/zzaks;JJ)J

    move-result-wide v8

    cmp-long v10, v1, v5

    if-eqz v10, :cond_4

    .line 13
    invoke-static {v7, v1, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzakj;->zzk(Lcom/google/android/gms/internal/ads/zzaks;JJ)J

    move-result-wide v3

    :cond_4
    move-wide v10, v8

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    new-instance v0, Lcom/google/android/gms/internal/ads/zzaeu;

    .line 14
    invoke-direct {v0, p1, p2, v10, v11}, Lcom/google/android/gms/internal/ads/zzaeu;-><init>(JJ)V

    cmp-long p1, v1, v5

    if-nez p1, :cond_7

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaer;

    invoke-direct {p1, v0, v0}, Lcom/google/android/gms/internal/ads/zzaer;-><init>(Lcom/google/android/gms/internal/ads/zzaeu;Lcom/google/android/gms/internal/ads/zzaeu;)V

    return-object p1

    :cond_7
    new-instance p1, Lcom/google/android/gms/internal/ads/zzaeu;

    .line 15
    invoke-direct {p1, v1, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzaeu;-><init>(JJ)V

    new-instance p2, Lcom/google/android/gms/internal/ads/zzaer;

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/ads/zzaer;-><init>(Lcom/google/android/gms/internal/ads/zzaeu;Lcom/google/android/gms/internal/ads/zzaeu;)V

    return-object p2
.end method

.method public final zzh()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
