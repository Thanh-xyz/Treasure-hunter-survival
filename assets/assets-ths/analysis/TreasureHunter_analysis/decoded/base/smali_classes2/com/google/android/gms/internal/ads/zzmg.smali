.class final Lcom/google/android/gms/internal/ads/zzmg;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"


# static fields
.field private static final zzt:Lcom/google/android/gms/internal/ads/zzvo;


# instance fields
.field public final zza:Lcom/google/android/gms/internal/ads/zzdc;

.field public final zzb:Lcom/google/android/gms/internal/ads/zzvo;

.field public final zzc:J

.field public final zzd:J

.field public final zze:I

.field public final zzf:Lcom/google/android/gms/internal/ads/zzjh;

.field public final zzg:Z

.field public final zzh:Lcom/google/android/gms/internal/ads/zzxr;

.field public final zzi:Lcom/google/android/gms/internal/ads/zzzn;

.field public final zzj:Ljava/util/List;

.field public final zzk:Lcom/google/android/gms/internal/ads/zzvo;

.field public final zzl:Z

.field public final zzm:I

.field public final zzn:Lcom/google/android/gms/internal/ads/zzcl;

.field public final zzo:Z

.field public volatile zzp:J

.field public volatile zzq:J

.field public volatile zzr:J

.field public volatile zzs:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/google/android/gms/internal/ads/zzvo;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const-wide/16 v2, -0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzvo;-><init>(Ljava/lang/Object;J)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzmg;->zzt:Lcom/google/android/gms/internal/ads/zzvo;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    iput-wide p5, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    iput p7, p0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    iput-object p8, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    iput-boolean p9, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iput-object p10, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iput-object p11, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iput-object p12, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    iput-object p13, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    iput-boolean p14, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iput p15, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    move-wide/from16 p1, p17

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    move-wide/from16 p1, p19

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    move-wide/from16 p1, p21

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    move-wide/from16 p1, p23

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzo:Z

    return-void
.end method

.method public static zzg(Lcom/google/android/gms/internal/ads/zzzn;)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 26

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzmg;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzdc;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    sget-object v2, Lcom/google/android/gms/internal/ads/zzmg;->zzt:Lcom/google/android/gms/internal/ads/zzvo;

    sget-object v10, Lcom/google/android/gms/internal/ads/zzxr;->zza:Lcom/google/android/gms/internal/ads/zzxr;

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgbc;->zzm()Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object v12

    sget-object v16, Lcom/google/android/gms/internal/ads/zzcl;->zza:Lcom/google/android/gms/internal/ads/zzcl;

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    move-object v13, v2

    move-object/from16 v11, p0

    invoke-direct/range {v0 .. v25}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v0
.end method

.method public static zzh()Lcom/google/android/gms/internal/ads/zzvo;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzmg;->zzt:Lcom/google/android/gms/internal/ads/zzvo;

    return-object v0
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzvo;)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 27

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-boolean v15, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    iget-wide v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    move/from16 v16, v2

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    move-object/from16 v17, v3

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    move-wide/from16 v18, v4

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    move-wide/from16 v20, v6

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    move-wide/from16 v22, v8

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    move-wide/from16 v24, v10

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    const/16 v26, 0x0

    move-object/from16 v14, p1

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v1
.end method

.method public final zzb(Lcom/google/android/gms/internal/ads/zzvo;JJJJLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 27

    move-object/from16 v0, p0

    .line 1
    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    iget-boolean v15, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v24

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    move/from16 v16, v2

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    const/16 v26, 0x0

    move-wide/from16 v22, p2

    move-wide/from16 v6, p6

    move-wide/from16 v20, p8

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v17, v3

    move-wide/from16 v18, v4

    move-object/from16 v3, p1

    move-wide/from16 v4, p4

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v1
.end method

.method public final zzc(ZI)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 27

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    iget-wide v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    move-object/from16 v17, v2

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    move-wide/from16 v18, v3

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    move-wide/from16 v20, v5

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    move-wide/from16 v22, v7

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    move-wide/from16 v24, v9

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    const/16 v26, 0x0

    move/from16 v15, p1

    move/from16 v16, p2

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v1
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzjh;)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 27

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    iget-boolean v15, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    move-object/from16 v16, v1

    move/from16 v17, v2

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    move-wide/from16 v24, v1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    move-object/from16 v1, v16

    move/from16 v16, v17

    move-object/from16 v17, v3

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    move-wide/from16 v18, v4

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    move-wide/from16 v20, v6

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    move-wide/from16 v22, v8

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    const/16 v26, 0x0

    move-object/from16 v9, p1

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v1
.end method

.method public final zze(I)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 27

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    iget-boolean v15, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    move-object v8, v1

    move/from16 v16, v2

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    move-wide/from16 v22, v1

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    move-wide/from16 v24, v1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zza:Lcom/google/android/gms/internal/ads/zzdc;

    move-object/from16 v17, v3

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    move-wide/from16 v18, v4

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    move-wide/from16 v20, v6

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    const/16 v26, 0x0

    move-object v1, v8

    move/from16 v8, p1

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    return-object v1
.end method

.method public final zzf(Lcom/google/android/gms/internal/ads/zzdc;)Lcom/google/android/gms/internal/ads/zzmg;
    .locals 29

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzmg;

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzb:Lcom/google/android/gms/internal/ads/zzvo;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzc:J

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzd:J

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzf:Lcom/google/android/gms/internal/ads/zzjh;

    iget-boolean v10, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzg:Z

    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzh:Lcom/google/android/gms/internal/ads/zzxr;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzi:Lcom/google/android/gms/internal/ads/zzzn;

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzj:Ljava/util/List;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzk:Lcom/google/android/gms/internal/ads/zzvo;

    iget-boolean v15, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzn:Lcom/google/android/gms/internal/ads/zzcl;

    move-object/from16 v18, v1

    move/from16 v17, v2

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzp:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzq:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzr:J

    move-wide/from16 v23, v1

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzmg;->zzs:J

    const/16 v26, 0x0

    move-wide/from16 v27, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v23

    move-wide/from16 v24, v27

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v26}, Lcom/google/android/gms/internal/ads/zzmg;-><init>(Lcom/google/android/gms/internal/ads/zzdc;Lcom/google/android/gms/internal/ads/zzvo;JJILcom/google/android/gms/internal/ads/zzjh;ZLcom/google/android/gms/internal/ads/zzxr;Lcom/google/android/gms/internal/ads/zzzn;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzvo;ZILcom/google/android/gms/internal/ads/zzcl;JJJJZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final zzi()Z
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzmg;->zze:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzl:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzmg;->zzm:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
