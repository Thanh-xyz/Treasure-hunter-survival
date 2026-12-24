.class final Lcom/google/android/gms/internal/ads/zzmk;
.super Lcom/google/android/gms/internal/ads/zzvc;
.source "com.google.android.gms:play-services-ads@@23.2.0"


# instance fields
.field private final zzd:Lcom/google/android/gms/internal/ads/zzdb;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzml;Lcom/google/android/gms/internal/ads/zzdc;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zzvc;-><init>(Lcom/google/android/gms/internal/ads/zzdc;)V

    .line 2
    new-instance p1, Lcom/google/android/gms/internal/ads/zzdb;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzdb;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzmk;->zzd:Lcom/google/android/gms/internal/ads/zzdb;

    return-void
.end method


# virtual methods
.method public final zzd(ILcom/google/android/gms/internal/ads/zzcz;Z)Lcom/google/android/gms/internal/ads/zzcz;
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzc:Lcom/google/android/gms/internal/ads/zzdc;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzdc;->zzd(ILcom/google/android/gms/internal/ads/zzcz;Z)Lcom/google/android/gms/internal/ads/zzcz;

    move-result-object v1

    .line 2
    iget p1, v1, Lcom/google/android/gms/internal/ads/zzcz;->zzd:I

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zzmk;->zzd:Lcom/google/android/gms/internal/ads/zzdb;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzc:Lcom/google/android/gms/internal/ads/zzdc;

    const-wide/16 v2, 0x0

    .line 3
    invoke-virtual {v0, p1, p3, v2, v3}, Lcom/google/android/gms/internal/ads/zzdc;->zze(ILcom/google/android/gms/internal/ads/zzdb;J)Lcom/google/android/gms/internal/ads/zzdb;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzdb;->zzb()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzcz;->zzb:Ljava/lang/Object;

    iget-object v3, p2, Lcom/google/android/gms/internal/ads/zzcz;->zzc:Ljava/lang/Object;

    iget v4, p2, Lcom/google/android/gms/internal/ads/zzcz;->zzd:I

    iget-wide v5, p2, Lcom/google/android/gms/internal/ads/zzcz;->zze:J

    iget-wide p1, p2, Lcom/google/android/gms/internal/ads/zzcz;->zzf:J

    sget-object v9, Lcom/google/android/gms/internal/ads/zzd;->zza:Lcom/google/android/gms/internal/ads/zzd;

    const/4 v10, 0x1

    const-wide/16 v7, 0x0

    invoke-virtual/range {v1 .. v10}, Lcom/google/android/gms/internal/ads/zzcz;->zzl(Ljava/lang/Object;Ljava/lang/Object;IJJLcom/google/android/gms/internal/ads/zzd;Z)Lcom/google/android/gms/internal/ads/zzcz;

    return-object v1

    :cond_0
    const/4 p1, 0x1

    .line 5
    iput-boolean p1, v1, Lcom/google/android/gms/internal/ads/zzcz;->zzg:Z

    return-object v1
.end method
