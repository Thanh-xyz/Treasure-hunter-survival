.class final Lcom/google/android/gms/internal/ads/zzams;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"


# instance fields
.field public final zza:Ljava/lang/String;

.field public final zzb:Ljava/lang/String;

.field public final zzc:Z

.field public final zzd:J

.field public final zze:J

.field public final zzf:Lcom/google/android/gms/internal/ads/zzamy;

.field public final zzg:Ljava/lang/String;

.field public final zzh:Ljava/lang/String;

.field public final zzi:Lcom/google/android/gms/internal/ads/zzams;

.field private final zzj:[Ljava/lang/String;

.field private final zzk:Ljava/util/HashMap;

.field private final zzl:Ljava/util/HashMap;

.field private zzm:Ljava/util/List;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzams;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzams;->zzb:Ljava/lang/String;

    iput-object p10, p0, Lcom/google/android/gms/internal/ads/zzams;->zzh:Ljava/lang/String;

    iput-object p7, p0, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iput-object p8, p0, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzc:Z

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzams;->zzd:J

    iput-wide p5, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p9, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    iput-object p11, p0, Lcom/google/android/gms/internal/ads/zzams;->zzi:Lcom/google/android/gms/internal/ads/zzams;

    new-instance p1, Ljava/util/HashMap;

    .line 1
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzk:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    .line 2
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzl:Ljava/util/HashMap;

    return-void
.end method

.method public static zzb(Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzams;)Lcom/google/android/gms/internal/ads/zzams;
    .locals 12

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzams;

    const/4 v2, 0x0

    move-object v1, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/internal/ads/zzams;-><init>(Ljava/lang/String;Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzams;)V

    return-object v0
.end method

.method public static zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzams;
    .locals 12

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzams;

    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " *\n *"

    .line 2
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3
    const-string v1, " "

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "[ \t\\x0B\u000c\r]+"

    .line 4
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v1, 0x0

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 5
    const-string v9, ""

    move-wide v5, v3

    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/internal/ads/zzams;-><init>(Ljava/lang/String;Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzams;)V

    return-object v0
.end method

.method private static zzi(Ljava/lang/String;Ljava/util/Map;)Landroid/text/SpannableStringBuilder;
    .locals 2

    .line 1
    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/google/android/gms/internal/ads/zzeg;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzeg;-><init>()V

    new-instance v1, Landroid/text/SpannableStringBuilder;

    .line 2
    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzeg;->zzl(Ljava/lang/CharSequence;)Lcom/google/android/gms/internal/ads/zzeg;

    .line 3
    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    :cond_0
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/ads/zzeg;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzeg;->zzq()Ljava/lang/CharSequence;

    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    check-cast p0, Landroid/text/SpannableStringBuilder;

    return-object p0
.end method

.method private final zzj(Ljava/util/TreeSet;Z)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    const-string v1, "p"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 2
    const-string v2, "div"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez p2, :cond_0

    if-nez v1, :cond_0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzh:Ljava/lang/String;

    if-eqz v0, :cond_2

    :cond_0
    iget-wide v2, p0, Lcom/google/android/gms/internal/ads/zzams;->zzd:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    .line 3
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-wide v2, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    .line 4
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    .line 5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    .line 6
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzams;

    const/4 v4, 0x1

    if-nez p2, :cond_4

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    move v4, v0

    :cond_4
    :goto_1
    invoke-direct {v3, p1, v4}, Lcom/google/android/gms/internal/ads/zzams;->zzj(Ljava/util/TreeSet;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private final zzk(JLjava/lang/String;Ljava/util/List;)V
    .locals 3

    .line 1
    const-string v0, ""

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzams;->zzg(J)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    const-string v2, "div"

    .line 2
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzh:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    .line 4
    :cond_1
    new-instance p1, Landroid/util/Pair;

    .line 5
    invoke-direct {p1, p3, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 3
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzams;->zza()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 4
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v0

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/ads/zzams;->zzk(JLjava/lang/String;Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private final zzl(JLjava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v4, p3

    .line 1
    invoke-virtual/range {p0 .. p2}, Lcom/google/android/gms/internal/ads/zzams;->zzg(J)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_d

    :cond_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    move-object v6, v1

    goto :goto_0

    :cond_1
    move-object/from16 v6, p5

    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzams;->zzl:Ljava/util/HashMap;

    .line 2
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 3
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzams;->zzk:Ljava/util/HashMap;

    .line 4
    invoke-virtual {v7, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzams;->zzk:Ljava/util/HashMap;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    .line 5
    :goto_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v7, v2, :cond_22

    move-object/from16 v8, p6

    .line 6
    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzeg;

    .line 54
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v9, p4

    .line 7
    invoke-interface {v9, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/ads/zzamw;

    .line 53
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iget-object v11, v0, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    .line 8
    invoke-static {v11, v12, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zza(Lcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v11

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzeg;->zzq()Ljava/lang/CharSequence;

    move-result-object v12

    .line 9
    check-cast v12, Landroid/text/SpannableStringBuilder;

    if-nez v12, :cond_4

    new-instance v12, Landroid/text/SpannableStringBuilder;

    .line 10
    invoke-direct {v12}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 11
    invoke-virtual {v5, v12}, Lcom/google/android/gms/internal/ads/zzeg;->zzl(Ljava/lang/CharSequence;)Lcom/google/android/gms/internal/ads/zzeg;

    :cond_4
    if-eqz v11, :cond_2

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzams;->zzi:Lcom/google/android/gms/internal/ads/zzams;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzh()I

    move-result v14

    const/4 v15, -0x1

    const/16 v3, 0x21

    if-eq v14, v15, :cond_5

    new-instance v14, Landroid/text/style/StyleSpan;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzh()I

    move-result v15

    .line 12
    invoke-direct {v14, v15}, Landroid/text/style/StyleSpan;-><init>(I)V

    .line 13
    invoke-interface {v12, v14, v7, v2, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_5
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzI()Z

    move-result v14

    if-eqz v14, :cond_6

    .line 14
    new-instance v14, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v14}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-interface {v12, v14, v7, v2, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_6
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzJ()Z

    move-result v14

    if-eqz v14, :cond_7

    .line 15
    new-instance v14, Landroid/text/style/UnderlineSpan;

    invoke-direct {v14}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-interface {v12, v14, v7, v2, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_7
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzH()Z

    move-result v14

    if-eqz v14, :cond_8

    .line 16
    new-instance v14, Landroid/text/style/ForegroundColorSpan;

    .line 17
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzd()I

    move-result v15

    invoke-direct {v14, v15}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 16
    invoke-static {v12, v14, v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    :cond_8
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzG()Z

    move-result v14

    if-eqz v14, :cond_9

    .line 18
    new-instance v14, Landroid/text/style/BackgroundColorSpan;

    .line 19
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzc()I

    move-result v15

    invoke-direct {v14, v15}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    .line 18
    invoke-static {v12, v14, v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    :cond_9
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzD()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 20
    new-instance v14, Landroid/text/style/TypefaceSpan;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzD()Ljava/lang/String;

    move-result-object v15

    .line 21
    invoke-direct {v14, v15}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    .line 20
    invoke-static {v12, v14, v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    :cond_a
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzk()Lcom/google/android/gms/internal/ads/zzamr;

    move-result-object v14

    if-eqz v14, :cond_f

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzk()Lcom/google/android/gms/internal/ads/zzamr;

    move-result-object v14

    .line 52
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    iget v3, v14, Lcom/google/android/gms/internal/ads/zzamr;->zza:I

    const/4 v15, -0x1

    if-ne v3, v15, :cond_d

    iget v3, v10, Lcom/google/android/gms/internal/ads/zzamw;->zzj:I

    const/4 v10, 0x2

    if-eq v3, v10, :cond_c

    const/4 v10, 0x1

    if-ne v3, v10, :cond_b

    goto :goto_3

    :cond_b
    const/4 v3, 0x1

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v3, 0x3

    :goto_4
    const/4 v10, 0x1

    goto :goto_5

    .line 37
    :cond_d
    iget v10, v14, Lcom/google/android/gms/internal/ads/zzamr;->zzb:I

    .line 20
    :goto_5
    iget v14, v14, Lcom/google/android/gms/internal/ads/zzamr;->zzc:I

    const/4 v15, -0x2

    if-ne v14, v15, :cond_e

    const/4 v14, 0x1

    .line 22
    :cond_e
    new-instance v15, Lcom/google/android/gms/internal/ads/zzep;

    invoke-direct {v15, v3, v10, v14}, Lcom/google/android/gms/internal/ads/zzep;-><init>(III)V

    const/16 v3, 0x21

    invoke-static {v12, v15, v7, v2, v3}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    :cond_f
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzg()I

    move-result v3

    const/4 v10, 0x2

    if-eq v3, v10, :cond_11

    const/4 v10, 0x3

    if-eq v3, v10, :cond_10

    const/4 v10, 0x4

    if-eq v3, v10, :cond_10

    goto/16 :goto_a

    .line 30
    :cond_10
    new-instance v3, Lcom/google/android/gms/internal/ads/zzamq;

    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzamq;-><init>()V

    const/16 v10, 0x21

    .line 37
    invoke-interface {v12, v3, v7, v2, v10}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_a

    :cond_11
    :goto_6
    if-eqz v13, :cond_13

    .line 41
    iget-object v10, v13, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iget-object v14, v13, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    .line 23
    invoke-static {v10, v14, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zza(Lcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v10

    if-eqz v10, :cond_12

    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzg()I

    move-result v10

    const/4 v14, 0x1

    if-eq v10, v14, :cond_14

    :cond_12
    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzams;->zzi:Lcom/google/android/gms/internal/ads/zzams;

    goto :goto_6

    :cond_13
    const/4 v13, 0x0

    :cond_14
    if-eqz v13, :cond_1b

    new-instance v10, Ljava/util/ArrayDeque;

    .line 24
    invoke-direct {v10}, Ljava/util/ArrayDeque;-><init>()V

    .line 25
    invoke-interface {v10, v13}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 26
    :cond_15
    invoke-interface {v10}, Ljava/util/Deque;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_17

    .line 27
    invoke-interface {v10}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/ads/zzams;

    .line 28
    iget-object v15, v14, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iget-object v3, v14, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    invoke-static {v15, v3, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zza(Lcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v3

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzg()I

    move-result v3

    const/4 v15, 0x3

    if-ne v3, v15, :cond_16

    move-object v3, v14

    goto :goto_8

    .line 29
    :cond_16
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzams;->zza()I

    move-result v3

    const/16 v16, -0x1

    add-int/lit8 v3, v3, -0x1

    :goto_7
    if-ltz v3, :cond_15

    .line 30
    invoke-virtual {v14, v3}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v15

    invoke-interface {v10, v15}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_7

    :cond_17
    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_1b

    .line 31
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzams;->zza()I

    move-result v10

    const/4 v14, 0x1

    if-ne v10, v14, :cond_1a

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v14

    iget-object v14, v14, Lcom/google/android/gms/internal/ads/zzams;->zzb:Ljava/lang/String;

    if-eqz v14, :cond_1a

    .line 33
    invoke-virtual {v3, v10}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v10

    iget-object v10, v10, Lcom/google/android/gms/internal/ads/zzams;->zzb:Ljava/lang/String;

    sget v14, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    iget-object v14, v3, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    .line 34
    invoke-static {v14, v3, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zza(Lcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzf()I

    move-result v15

    goto :goto_9

    :cond_18
    const/4 v15, -0x1

    :goto_9
    const/4 v3, -0x1

    if-ne v15, v3, :cond_19

    iget-object v3, v13, Lcom/google/android/gms/internal/ads/zzams;->zzf:Lcom/google/android/gms/internal/ads/zzamy;

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzams;->zzj:[Ljava/lang/String;

    .line 35
    invoke-static {v3, v13, v4}, Lcom/google/android/gms/internal/ads/zzamx;->zza(Lcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v3

    if-eqz v3, :cond_19

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzf()I

    move-result v15

    .line 36
    :cond_19
    new-instance v3, Lcom/google/android/gms/internal/ads/zzen;

    invoke-direct {v3, v10, v15}, Lcom/google/android/gms/internal/ads/zzen;-><init>(Ljava/lang/String;I)V

    const/16 v10, 0x21

    invoke-interface {v12, v3, v7, v2, v10}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_a

    :cond_1a
    const-string v3, "TtmlRenderUtil"

    const-string v10, "Skipping rubyText node without exactly one text child."

    .line 32
    invoke-static {v3, v10}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_1b
    :goto_a
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzF()Z

    move-result v3

    if-eqz v3, :cond_1c

    new-instance v3, Lcom/google/android/gms/internal/ads/zzem;

    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzem;-><init>()V

    const/16 v10, 0x21

    .line 38
    invoke-static {v12, v3, v7, v2, v10}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    :cond_1c
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zze()I

    move-result v3

    const/high16 v10, 0x42c80000    # 100.0f

    const/4 v14, 0x1

    if-eq v3, v14, :cond_1f

    const/4 v13, 0x2

    if-eq v3, v13, :cond_1e

    const/4 v15, 0x3

    if-eq v3, v15, :cond_1d

    goto :goto_b

    .line 39
    :cond_1d
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zza()F

    move-result v13

    div-float/2addr v13, v10

    .line 40
    invoke-direct {v3, v13}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    const/16 v13, 0x21

    .line 39
    invoke-static {v12, v3, v7, v2, v13}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    goto :goto_b

    :cond_1e
    const/16 v13, 0x21

    .line 41
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zza()F

    move-result v14

    .line 42
    invoke-direct {v3, v14}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    .line 41
    invoke-static {v12, v3, v7, v2, v13}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    goto :goto_b

    :cond_1f
    const/16 v13, 0x21

    .line 43
    new-instance v3, Landroid/text/style/AbsoluteSizeSpan;

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zza()F

    move-result v14

    float-to-int v14, v14

    const/4 v15, 0x1

    .line 44
    invoke-direct {v3, v14, v15}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    .line 43
    invoke-static {v12, v3, v7, v2, v13}, Lcom/google/android/gms/internal/ads/zzeo;->zza(Landroid/text/Spannable;Ljava/lang/Object;III)V

    .line 38
    :goto_b
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    const-string v3, "p"

    .line 45
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzb()F

    move-result v2

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_20

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzb()F

    move-result v2

    const/high16 v3, -0x3d4c0000    # -90.0f

    mul-float/2addr v2, v3

    div-float/2addr v2, v10

    .line 46
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzj(F)Lcom/google/android/gms/internal/ads/zzeg;

    :cond_20
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzj()Landroid/text/Layout$Alignment;

    move-result-object v2

    if-eqz v2, :cond_21

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzj()Landroid/text/Layout$Alignment;

    move-result-object v2

    .line 47
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzm(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzeg;

    :cond_21
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzi()Landroid/text/Layout$Alignment;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzi()Landroid/text/Layout$Alignment;

    move-result-object v2

    .line 48
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzg(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzeg;

    goto/16 :goto_1

    :cond_22
    move-object/from16 v9, p4

    move-object/from16 v8, p6

    goto/16 :goto_1

    :cond_23
    const/4 v10, 0x0

    :goto_c
    move-object/from16 v9, p4

    move-object/from16 v8, p6

    .line 49
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzams;->zza()I

    move-result v1

    if-ge v10, v1, :cond_24

    .line 50
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v1

    move-wide/from16 v2, p1

    move-object v7, v8

    move-object v5, v9

    .line 51
    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzams;->zzl(JLjava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)V

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v4, p3

    goto :goto_c

    :cond_24
    :goto_d
    return-void
.end method

.method private final zzm(JZLjava/lang/String;Ljava/util/Map;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzk:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzl:Ljava/util/HashMap;

    .line 2
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const-string v0, "metadata"

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    .line 3
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    const-string v1, ""

    .line 4
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    :cond_1
    move-object v4, p4

    iget-boolean p4, p0, Lcom/google/android/gms/internal/ads/zzams;->zzc:Z

    if-eqz p4, :cond_2

    if-eqz p3, :cond_2

    .line 24
    invoke-static {v4, p5}, Lcom/google/android/gms/internal/ads/zzams;->zzi(Ljava/lang/String;Ljava/util/Map;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzams;->zzb:Ljava/lang/String;

    .line 25
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-void

    :cond_2
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    const-string v0, "br"

    .line 5
    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/16 v6, 0xa

    if-eqz p4, :cond_4

    if-nez p3, :cond_3

    goto :goto_0

    .line 23
    :cond_3
    invoke-static {v4, p5}, Lcom/google/android/gms/internal/ads/zzams;->zzi(Ljava/lang/String;Ljava/util/Map;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    return-void

    .line 5
    :cond_4
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzams;->zzg(J)Z

    move-result p4

    if-eqz p4, :cond_b

    .line 6
    invoke-interface {p5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzk:Ljava/util/HashMap;

    .line 7
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzeg;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzeg;->zzq()Ljava/lang/CharSequence;

    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 8
    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzams;->zza:Ljava/lang/String;

    const-string v0, "p"

    .line 10
    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v7, 0x0

    move v8, v7

    .line 11
    :goto_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzams;->zza()I

    move-result v0

    if-ge v8, v0, :cond_8

    .line 12
    invoke-virtual {p0, v8}, Lcom/google/android/gms/internal/ads/zzams;->zzd(I)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v0

    const/4 v1, 0x1

    if-nez p3, :cond_7

    if-eqz p4, :cond_6

    goto :goto_3

    :cond_6
    move-wide v1, p1

    move-object v5, p5

    move v3, v7

    goto :goto_4

    :cond_7
    :goto_3
    move-object v5, p5

    move v3, v1

    move-wide v1, p1

    .line 13
    :goto_4
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzams;->zzm(JZLjava/lang/String;Ljava/util/Map;)V

    add-int/lit8 v8, v8, 0x1

    move-wide p1, v1

    move-object p5, v5

    goto :goto_2

    :cond_8
    move-object v5, p5

    if-eqz p4, :cond_a

    .line 14
    invoke-static {v4, v5}, Lcom/google/android/gms/internal/ads/zzams;->zzi(Ljava/lang/String;Ljava/util/Map;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 15
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    :goto_5
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_9

    .line 16
    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result p3

    const/16 p4, 0x20

    if-ne p3, p4, :cond_9

    goto :goto_5

    :cond_9
    if-ltz p2, :cond_a

    .line 17
    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result p2

    if-eq p2, v6, :cond_a

    .line 18
    invoke-virtual {p1, v6}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 19
    :cond_a
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zzams;->zzl:Ljava/util/HashMap;

    .line 20
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/ads/zzeg;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzeg;->zzq()Ljava/lang/CharSequence;

    move-result-object p2

    .line 22
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 21
    invoke-virtual {p3, p4, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_b
    :goto_7
    return-void
.end method


# virtual methods
.method public final zza()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final zzd(I)Lcom/google/android/gms/internal/ads/zzams;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzams;

    return-object p1

    .line 1
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final zze(JLjava/util/Map;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
    .locals 9

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    .line 2
    invoke-direct {p0, p1, p2, v1, v0}, Lcom/google/android/gms/internal/ads/zzams;->zzk(JLjava/lang/String;Ljava/util/List;)V

    new-instance v7, Ljava/util/TreeMap;

    .line 3
    invoke-direct {v7}, Ljava/util/TreeMap;-><init>()V

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    move-object v2, p0

    move-wide v3, p1

    .line 4
    invoke-direct/range {v2 .. v7}, Lcom/google/android/gms/internal/ads/zzams;->zzm(JZLjava/lang/String;Ljava/util/Map;)V

    iget-object p1, v2, Lcom/google/android/gms/internal/ads/zzams;->zzg:Ljava/lang/String;

    move-object v5, p3

    move-object v6, p4

    move-object v8, v7

    move-object v7, p1

    .line 5
    invoke-direct/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzams;->zzl(JLjava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)V

    move-object v7, v8

    new-instance p1, Ljava/util/ArrayList;

    .line 6
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    const/4 p3, 0x0

    move p4, p3

    :goto_0
    if-ge p4, p2, :cond_1

    invoke-interface {v0, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 7
    check-cast v1, Landroid/util/Pair;

    .line 8
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-interface {p5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_1

    .line 9
    :cond_0
    invoke-static {v2, p3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    .line 10
    array-length v3, v2

    invoke-static {v2, p3, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 11
    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzamw;

    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    new-instance v3, Lcom/google/android/gms/internal/ads/zzeg;

    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzeg;-><init>()V

    .line 12
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzc(Landroid/graphics/Bitmap;)Lcom/google/android/gms/internal/ads/zzeg;

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzamw;->zzb:F

    .line 13
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzh(F)Lcom/google/android/gms/internal/ads/zzeg;

    .line 14
    invoke-virtual {v3, p3}, Lcom/google/android/gms/internal/ads/zzeg;->zzi(I)Lcom/google/android/gms/internal/ads/zzeg;

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzamw;->zzc:F

    .line 15
    invoke-virtual {v3, v2, p3}, Lcom/google/android/gms/internal/ads/zzeg;->zze(FI)Lcom/google/android/gms/internal/ads/zzeg;

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    .line 16
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzf(I)Lcom/google/android/gms/internal/ads/zzeg;

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzamw;->zzf:F

    .line 17
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzk(F)Lcom/google/android/gms/internal/ads/zzeg;

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzamw;->zzg:F

    .line 18
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzeg;->zzd(F)Lcom/google/android/gms/internal/ads/zzeg;

    iget v1, v1, Lcom/google/android/gms/internal/ads/zzamw;->zzj:I

    .line 19
    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zzeg;->zzo(I)Lcom/google/android/gms/internal/ads/zzeg;

    .line 20
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzeg;->zzp()Lcom/google/android/gms/internal/ads/zzei;

    move-result-object v1

    .line 21
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 23
    :cond_1
    invoke-virtual {v7}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Map$Entry;

    .line 24
    invoke-interface {p4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p5

    invoke-interface {v6, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/google/android/gms/internal/ads/zzamw;

    .line 54
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/google/android/gms/internal/ads/zzeg;

    .line 26
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzeg;->zzq()Ljava/lang/CharSequence;

    move-result-object v0

    .line 53
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    check-cast v0, Landroid/text/SpannableStringBuilder;

    .line 27
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-class v2, Lcom/google/android/gms/internal/ads/zzamq;

    invoke-virtual {v0, p3, v1, v2}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/google/android/gms/internal/ads/zzamq;

    .line 28
    array-length v2, v1

    move v3, p3

    :goto_3
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 29
    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    const-string v7, ""

    invoke-virtual {v0, v5, v4, v7}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    move v1, p3

    .line 30
    :goto_4
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v3, 0x20

    if-ge v1, v2, :cond_5

    add-int/lit8 v2, v1, 0x1

    .line 31
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_4

    move v4, v2

    .line 32
    :goto_5
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_3
    sub-int/2addr v4, v2

    if-lez v4, :cond_4

    add-int/2addr v4, v1

    .line 33
    invoke-virtual {v0, v1, v4}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_4
    move v1, v2

    goto :goto_4

    .line 34
    :cond_5
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_6

    invoke-virtual {v0, p3}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    .line 35
    invoke-virtual {v0, p3, v1}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_6
    move v1, p3

    .line 36
    :goto_6
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/16 v4, 0xa

    if-ge v1, v2, :cond_8

    add-int/lit8 v2, v1, 0x1

    .line 37
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_7

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_7

    add-int/lit8 v1, v1, 0x2

    .line 38
    invoke-virtual {v0, v2, v1}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_7
    move v1, v2

    goto :goto_6

    .line 39
    :cond_8
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_9

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_9

    .line 40
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_9
    move v1, p3

    .line 41
    :goto_7
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_b

    add-int/lit8 v2, v1, 0x1

    .line 42
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_a

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_a

    .line 43
    invoke-virtual {v0, v1, v2}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_a
    move v1, v2

    goto :goto_7

    .line 44
    :cond_b
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_c

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    if-ne v1, v4, :cond_c

    .line 45
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_c
    iget v0, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzc:F

    iget v1, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzd:I

    .line 46
    invoke-virtual {p4, v0, v1}, Lcom/google/android/gms/internal/ads/zzeg;->zze(FI)Lcom/google/android/gms/internal/ads/zzeg;

    iget v0, p5, Lcom/google/android/gms/internal/ads/zzamw;->zze:I

    .line 47
    invoke-virtual {p4, v0}, Lcom/google/android/gms/internal/ads/zzeg;->zzf(I)Lcom/google/android/gms/internal/ads/zzeg;

    iget v0, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzb:F

    .line 48
    invoke-virtual {p4, v0}, Lcom/google/android/gms/internal/ads/zzeg;->zzh(F)Lcom/google/android/gms/internal/ads/zzeg;

    iget v0, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzf:F

    .line 49
    invoke-virtual {p4, v0}, Lcom/google/android/gms/internal/ads/zzeg;->zzk(F)Lcom/google/android/gms/internal/ads/zzeg;

    iget v0, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzi:F

    iget v1, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzh:I

    .line 50
    invoke-virtual {p4, v0, v1}, Lcom/google/android/gms/internal/ads/zzeg;->zzn(FI)Lcom/google/android/gms/internal/ads/zzeg;

    iget p5, p5, Lcom/google/android/gms/internal/ads/zzamw;->zzj:I

    .line 51
    invoke-virtual {p4, p5}, Lcom/google/android/gms/internal/ads/zzeg;->zzo(I)Lcom/google/android/gms/internal/ads/zzeg;

    .line 52
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzeg;->zzp()Lcom/google/android/gms/internal/ads/zzei;

    move-result-object p4

    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_d
    return-object p1
.end method

.method public final zzf(Lcom/google/android/gms/internal/ads/zzams;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzm:Ljava/util/List;

    .line 2
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final zzg(J)Z
    .locals 8

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zzd:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    const/4 v5, 0x1

    if-nez v4, :cond_1

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    move-wide v0, v2

    goto :goto_0

    :cond_0
    return v5

    :cond_1
    :goto_0
    cmp-long v4, v0, p1

    if-gtz v4, :cond_3

    iget-wide v6, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long v6, v6, v2

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    return v5

    :cond_3
    :goto_1
    cmp-long v0, v0, v2

    if-nez v0, :cond_5

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_4

    goto :goto_2

    :cond_4
    return v5

    :cond_5
    :goto_2
    const/4 v0, 0x0

    if-gtz v4, :cond_6

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long p1, p1, v1

    if-gez p1, :cond_6

    return v5

    :cond_6
    return v0
.end method

.method public final zzh()[J
    .locals 6

    .line 1
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/4 v1, 0x0

    .line 2
    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzams;->zzj(Ljava/util/TreeSet;Z)V

    .line 3
    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v2

    new-array v2, v2, [J

    .line 4
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-int/lit8 v5, v1, 0x1

    .line 5
    aput-wide v3, v2, v1

    move v1, v5

    goto :goto_0

    :cond_0
    return-object v2
.end method
