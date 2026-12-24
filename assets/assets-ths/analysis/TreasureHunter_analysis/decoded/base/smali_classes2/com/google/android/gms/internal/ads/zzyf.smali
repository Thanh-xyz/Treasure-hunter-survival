.class public final synthetic Lcom/google/android/gms/internal/ads/zzyf;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzyz;


# instance fields
.field public final synthetic zza:Lcom/google/android/gms/internal/ads/zzze;

.field public final synthetic zzb:Lcom/google/android/gms/internal/ads/zzys;

.field public final synthetic zzc:Z

.field public final synthetic zzd:[I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzze;Lcom/google/android/gms/internal/ads/zzys;Z[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzyf;->zza:Lcom/google/android/gms/internal/ads/zzze;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzb:Lcom/google/android/gms/internal/ads/zzys;

    iput-boolean p3, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzc:Z

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzd:[I

    return-void
.end method


# virtual methods
.method public final zza(ILcom/google/android/gms/internal/ads/zzde;[I)Ljava/util/List;
    .locals 10

    .line 1
    new-instance v7, Lcom/google/android/gms/internal/ads/zzyc;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzyf;->zza:Lcom/google/android/gms/internal/ads/zzze;

    invoke-direct {v7, v0}, Lcom/google/android/gms/internal/ads/zzyc;-><init>(Lcom/google/android/gms/internal/ads/zzze;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzd:[I

    aget v8, v0, p1

    .line 2
    new-instance v9, Lcom/google/android/gms/internal/ads/zzgaz;

    invoke-direct {v9}, Lcom/google/android/gms/internal/ads/zzgaz;-><init>()V

    const/4 v0, 0x0

    move v3, v0

    .line 3
    :goto_0
    iget v0, p2, Lcom/google/android/gms/internal/ads/zzde;->zzb:I

    if-ge v3, v0, :cond_0

    iget-boolean v6, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzc:Z

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzyf;->zzb:Lcom/google/android/gms/internal/ads/zzys;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzyl;

    .line 4
    aget v5, p3, v3

    move v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzyl;-><init>(ILcom/google/android/gms/internal/ads/zzde;ILcom/google/android/gms/internal/ads/zzys;IZLcom/google/android/gms/internal/ads/zzfyh;I)V

    invoke-virtual {v9, v0}, Lcom/google/android/gms/internal/ads/zzgaz;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgaz;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzgaz;->zzi()Lcom/google/android/gms/internal/ads/zzgbc;

    move-result-object p1

    return-object p1
.end method
