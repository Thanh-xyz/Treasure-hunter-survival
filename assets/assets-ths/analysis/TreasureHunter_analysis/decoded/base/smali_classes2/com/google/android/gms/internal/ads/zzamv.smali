.class public final Lcom/google/android/gms/internal/ads/zzamv;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzalv;


# static fields
.field static final zza:Ljava/util/regex/Pattern;

.field static final zzb:Ljava/util/regex/Pattern;

.field private static final zzc:Ljava/util/regex/Pattern;

.field private static final zzd:Ljava/util/regex/Pattern;

.field private static final zze:Ljava/util/regex/Pattern;

.field private static final zzf:Ljava/util/regex/Pattern;

.field private static final zzg:Ljava/util/regex/Pattern;

.field private static final zzh:Lcom/google/android/gms/internal/ads/zzamt;


# instance fields
.field private final zzi:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzc:Ljava/util/regex/Pattern;

    const-string v0, "^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzd:Ljava/util/regex/Pattern;

    const-string v0, "^(([0-9]*.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zze:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    sget-object v0, Lcom/google/firebase/encoders/proto/tuA/jMvmBcPM;->evPPtrEYT:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zza:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzb:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+\\.?\\d*?)px (\\d+\\.?\\d*?)px$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzf:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+) (\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzg:Ljava/util/regex/Pattern;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzamt;

    const/high16 v1, 0x41f00000    # 30.0f

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/internal/ads/zzamt;-><init>(FII)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzh:Lcom/google/android/gms/internal/ads/zzamt;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzamv;->zzi:Lorg/xmlpull/v1/XmlPullParserFactory;

    const/4 v1, 0x1

    .line 2
    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 3
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static zzc(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzamt;)J
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzalr;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzc:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-wide v2, 0x412e848000000000L    # 1000000.0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    .line 3
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0xe10

    mul-long/2addr v5, v7

    .line 5
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-double v4, v5

    .line 6
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x3c

    mul-long/2addr v6, v8

    const/4 p0, 0x3

    .line 7
    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-double v6, v6

    add-double/2addr v4, v6

    .line 8
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    long-to-double v6, v6

    const/4 p0, 0x4

    .line 9
    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v8, 0x0

    if-eqz p0, :cond_0

    .line 10
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10

    goto :goto_0

    :cond_0
    move-wide v10, v8

    :goto_0
    add-double/2addr v4, v6

    const/4 p0, 0x5

    .line 11
    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 12
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    long-to-float p0, v6

    iget v1, p1, Lcom/google/android/gms/internal/ads/zzamt;->zza:F

    div-float/2addr p0, v1

    float-to-double v6, p0

    goto :goto_1

    :cond_1
    move-wide v6, v8

    :goto_1
    add-double/2addr v4, v10

    const/4 p0, 0x6

    .line 13
    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 14
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    iget p0, p1, Lcom/google/android/gms/internal/ads/zzamt;->zzb:I

    int-to-double v8, p0

    iget p0, p1, Lcom/google/android/gms/internal/ads/zzamt;->zza:F

    float-to-double p0, p0

    div-double/2addr v0, v8

    div-double v8, v0, p0

    :cond_2
    add-double/2addr v4, v6

    add-double/2addr v4, v8

    mul-double/2addr v4, v2

    double-to-long p0, v4

    return-wide p0

    :cond_3
    sget-object v0, Lcom/google/android/gms/internal/ads/zzamv;->zzd:Ljava/util/regex/Pattern;

    .line 18
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 19
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 20
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    .line 22
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x66

    if-eq v0, v1, :cond_9

    const/16 v1, 0x68

    if-eq v0, v1, :cond_8

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_7

    const/16 v1, 0xda6

    if-eq v0, v1, :cond_6

    const/16 v1, 0x73

    if-eq v0, v1, :cond_5

    const/16 v1, 0x74

    if-eq v0, v1, :cond_4

    goto :goto_4

    .line 23
    :cond_4
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    iget p0, p1, Lcom/google/android/gms/internal/ads/zzamt;->zzc:I

    int-to-double p0, p0

    goto :goto_2

    :cond_5
    const-string p1, "s"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_4

    :cond_6
    const-string p1, "ms"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-wide p0, 0x408f400000000000L    # 1000.0

    :goto_2
    div-double/2addr v5, p0

    goto :goto_4

    :cond_7
    const-string p1, "m"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-wide/high16 p0, 0x404e000000000000L    # 60.0

    goto :goto_3

    :cond_8
    const-string p1, "h"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-wide p0, 0x40ac200000000000L    # 3600.0

    :goto_3
    mul-double/2addr v5, p0

    goto :goto_4

    :cond_9
    const/4 v0, 0x0

    sget-object v0, Lkotlinx/coroutines/future/eK/NbnPfBobFBHtsI;->rhYtQ:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 24
    iget p0, p1, Lcom/google/android/gms/internal/ads/zzamt;->zza:F

    float-to-double p0, p0

    goto :goto_2

    :cond_a
    :goto_4
    mul-double/2addr v5, v2

    double-to-long p0, v5

    return-wide p0

    .line 15
    :cond_b
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lcom/google/android/gms/internal/ads/zzalr;

    const-string v0, "Malformed time expression: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 27
    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/ads/zzalr;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static zzd(Ljava/lang/String;)Landroid/text/Layout$Alignment;
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const-string v0, "start"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :sswitch_1
    const-string v0, "right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_1

    :sswitch_2
    const-string v0, "left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    :goto_0
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    return-object p0

    :sswitch_3
    const-string v0, "end"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    :goto_1
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    return-object p0

    :sswitch_4
    const-string v0, "center"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    return-object p0

    :cond_0
    :goto_2
    const/4 p0, 0x0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x514d33ab -> :sswitch_4
        0x188db -> :sswitch_3
        0x32a007 -> :sswitch_2
        0x677c21c -> :sswitch_1
        0x68ac462 -> :sswitch_0
    .end sparse-switch
.end method

.method private static zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;
    .locals 0

    if-nez p0, :cond_0

    new-instance p0, Lcom/google/android/gms/internal/ads/zzamy;

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzamy;-><init>()V

    :cond_0
    return-object p0
.end method

.method private static zzf(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;
    .locals 14

    .line 1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_f

    .line 2
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 3
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x2

    const-string v9, "TtmlParser"

    const/4 v10, 0x1

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_6

    .line 56
    :sswitch_0
    const-string v5, "multiRowAlign"

    .line 3
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 28
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 31
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzamv;->zzd(Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzv(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_1
    const-string v5, "backgroundColor"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 54
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 56
    :try_start_0
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzet;->zzb(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/google/android/gms/internal/ads/zzamy;->zzm(I)Lcom/google/android/gms/internal/ads/zzamy;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_6

    .line 55
    :catch_0
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Failed parsing background value: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 57
    invoke-static {v9, v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 3
    :sswitch_2
    const-string v5, "rubyPosition"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 20
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, -0x5305c081

    if-eq v4, v5, :cond_1

    const v5, 0x58705dc

    if-eq v4, v5, :cond_0

    goto/16 :goto_6

    .line 22
    :cond_0
    const-string v4, "after"

    .line 20
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 21
    invoke-virtual {p1, v8}, Lcom/google/android/gms/internal/ads/zzamy;->zzw(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 20
    :cond_1
    const-string v4, "before"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 21
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 22
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzw(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_3
    const-string v5, "textEmphasis"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 10
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 14
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzamr;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzamr;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzB(Lcom/google/android/gms/internal/ads/zzamr;)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_4
    const-string v5, "fontSize"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 53
    :try_start_1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    const-string v4, "\\s+"

    .line 35
    sget v5, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    const/4 v5, -0x1

    .line 36
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 37
    array-length v5, v4

    if-ne v5, v10, :cond_2

    sget-object v4, Lcom/google/android/gms/internal/ads/zzamv;->zze:Ljava/util/regex/Pattern;

    .line 41
    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    goto :goto_1

    :cond_2
    if-ne v5, v8, :cond_9

    .line 45
    sget-object v5, Lcom/google/android/gms/internal/ads/zzamv;->zze:Ljava/util/regex/Pattern;

    .line 38
    aget-object v4, v4, v10

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    const-string v5, "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first."

    .line 39
    invoke-static {v9, v5}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :goto_1
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5
    :try_end_1
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1 .. :try_end_1} :catch_1

    const-string v11, "\'."

    if-eqz v5, :cond_8

    .line 43
    :try_start_2
    invoke-virtual {v4, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v12
    :try_end_2
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_2 .. :try_end_2} :catch_1

    const/16 v13, 0x25

    if-eq v12, v13, :cond_4

    const/16 v7, 0xca8

    if-eq v12, v7, :cond_3

    const/16 v7, 0xe08

    if-ne v12, v7, :cond_6

    .line 45
    const-string v7, "px"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 46
    :try_start_3
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzr(I)Lcom/google/android/gms/internal/ads/zzamy;
    :try_end_3
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    .line 45
    :cond_3
    const-string v7, "em"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    :try_start_4
    invoke-virtual {p1, v8}, Lcom/google/android/gms/internal/ads/zzamy;->zzr(I)Lcom/google/android/gms/internal/ads/zzamy;
    :try_end_4
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    :cond_4
    const-string v8, "%"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 44
    :try_start_5
    invoke-virtual {p1, v7}, Lcom/google/android/gms/internal/ads/zzamy;->zzr(I)Lcom/google/android/gms/internal/ads/zzamy;

    .line 47
    :goto_2
    invoke-virtual {v4, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-virtual {p1, v4}, Lcom/google/android/gms/internal/ads/zzamy;->zzq(F)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 48
    :cond_5
    throw v6

    .line 50
    :cond_6
    new-instance v4, Lcom/google/android/gms/internal/ads/zzalr;

    new-instance v6, Ljava/lang/StringBuilder;

    .line 49
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid unit for fontSize: \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/google/android/gms/internal/ads/zzalr;-><init>(Ljava/lang/String;)V

    throw v4

    .line 50
    :cond_7
    throw v6

    .line 52
    :cond_8
    new-instance v4, Lcom/google/android/gms/internal/ads/zzalr;

    new-instance v5, Ljava/lang/StringBuilder;

    .line 51
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid expression for fontSize: \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/google/android/gms/internal/ads/zzalr;-><init>(Ljava/lang/String;)V

    throw v4

    .line 48
    :cond_9
    new-instance v4, Lcom/google/android/gms/internal/ads/zzalr;

    new-instance v6, Ljava/lang/StringBuilder;

    .line 40
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid number of entries for fontSize: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/google/android/gms/internal/ads/zzalr;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_5
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_5 .. :try_end_5} :catch_1

    .line 11
    :catch_1
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Failed parsing fontSize value: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 52
    invoke-static {v9, v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 3
    :sswitch_5
    const-string v5, "textCombine"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 28
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, 0x179a1

    if-eq v4, v5, :cond_b

    const v5, 0x33af38

    if-eq v4, v5, :cond_a

    goto/16 :goto_6

    .line 30
    :cond_a
    const-string v4, "none"

    .line 28
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 29
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 30
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzamy;->zzA(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 28
    :cond_b
    const-string v4, "all"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 29
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzA(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_6
    const-string v5, "shear"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    sget-object v4, Lcom/google/android/gms/internal/ads/zzamv;->zza:Ljava/util/regex/Pattern;

    .line 4
    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 5
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    if-nez v5, :cond_c

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Invalid value for shear: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6
    invoke-static {v9, v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 7
    :cond_c
    :try_start_6
    invoke-virtual {v4, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 8
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, -0x3d380000    # -100.0f

    .line 9
    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x42c80000    # 100.0f

    .line 10
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v7

    goto :goto_3

    .line 11
    :cond_d
    throw v6
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    move-exception v4

    .line 3
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "Failed to parse shear: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 12
    invoke-static {v9, v3, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zzg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 13
    :goto_3
    invoke-virtual {p1, v7}, Lcom/google/android/gms/internal/ads/zzamy;->zzy(F)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_7
    const-string v5, "color"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 59
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 54
    :try_start_7
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzet;->zzb(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/google/android/gms/internal/ads/zzamy;->zzo(I)Lcom/google/android/gms/internal/ads/zzamy;
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_6

    .line 40
    :catch_3
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Failed parsing color value: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 55
    invoke-static {v9, v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 3
    :sswitch_8
    const-string v5, "ruby"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 23
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    goto/16 :goto_6

    .line 27
    :sswitch_9
    const-string v4, "text"

    .line 23
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_4

    :sswitch_a
    const-string v4, "base"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_5

    :sswitch_b
    const-string v4, "textContainer"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 24
    :goto_4
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 25
    invoke-virtual {p1, v7}, Lcom/google/android/gms/internal/ads/zzamy;->zzx(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 23
    :sswitch_c
    const-string v4, "delimiter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    const/4 v3, 0x4

    .line 24
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzx(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 23
    :sswitch_d
    const-string v4, "container"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 26
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 27
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzx(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 23
    :sswitch_e
    const-string v4, "baseContainer"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 25
    :goto_5
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 26
    invoke-virtual {p1, v8}, Lcom/google/android/gms/internal/ads/zzamy;->zzx(I)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_f
    const-string v5, "id"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 58
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "style"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 59
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzs(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_10
    const-string v5, "fontWeight"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 33
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    const-string v4, "bold"

    .line 34
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzn(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto/16 :goto_6

    .line 3
    :sswitch_11
    const-string v5, "textDecoration"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 15
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_2

    goto/16 :goto_6

    .line 19
    :sswitch_12
    const-string v4, "linethrough"

    .line 15
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 18
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 19
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzu(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 15
    :sswitch_13
    const-string v4, "nolinethrough"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 17
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 18
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzamy;->zzu(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 15
    :sswitch_14
    const-string v4, "underline"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 16
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 17
    invoke-virtual {p1, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzC(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 15
    :sswitch_15
    const-string v4, "nounderline"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 16
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzamy;->zzC(Z)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 3
    :sswitch_16
    const-string v5, "textAlign"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 31
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 32
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzamv;->zzd(Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzz(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 3
    :sswitch_17
    const-string v5, "fontFamily"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 34
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    .line 53
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzp(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzamy;

    goto :goto_6

    .line 3
    :sswitch_18
    const-string v5, "fontStyle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 32
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzamv;->zze(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object p1

    const-string v4, "italic"

    .line 33
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ads/zzamy;->zzt(Z)Lcom/google/android/gms/internal/ads/zzamy;

    :cond_e
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_f
    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5c71855e -> :sswitch_18
        -0x48ff636d -> :sswitch_17
        -0x3f826a28 -> :sswitch_16
        -0x3468fa43 -> :sswitch_11
        -0x2bc67c59 -> :sswitch_10
        0xd1b -> :sswitch_f
        0x3595da -> :sswitch_8
        0x5a72f63 -> :sswitch_7
        0x6855ce1 -> :sswitch_6
        0x6909352 -> :sswitch_5
        0x15caa0f0 -> :sswitch_4
        0x36e741c9 -> :sswitch_3
        0x42841923 -> :sswitch_2
        0x4cb7f6d5 -> :sswitch_1
        0x6899f5a4 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x24de7f50 -> :sswitch_e
        -0x187eb37f -> :sswitch_d
        -0xeee99f9 -> :sswitch_c
        -0x81c562c -> :sswitch_b
        0x2e06d1 -> :sswitch_a
        0x36452d -> :sswitch_9
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x57195dd5 -> :sswitch_15
        -0x3d363934 -> :sswitch_14
        0x36723ff0 -> :sswitch_13
        0x641ec051 -> :sswitch_12
    .end sparse-switch
.end method

.method private static zzg(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0

    :cond_0
    sget v0, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    const-string v0, "\\s+"

    const/4 v1, -0x1

    .line 3
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final zza([BIILcom/google/android/gms/internal/ads/zzalu;Lcom/google/android/gms/internal/ads/zzev;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzamv;->zzb([BII)Lcom/google/android/gms/internal/ads/zzalq;

    move-result-object p1

    .line 2
    invoke-static {p1, p4, p5}, Lcom/google/android/gms/internal/ads/zzalp;->zza(Lcom/google/android/gms/internal/ads/zzalq;Lcom/google/android/gms/internal/ads/zzalu;Lcom/google/android/gms/internal/ads/zzev;)V

    return-void
.end method

.method public final zzb([BII)Lcom/google/android/gms/internal/ads/zzalq;
    .locals 39

    .line 1
    const-string v1, ""

    const-string v2, "http://www.w3.org/ns/ttml#parameter"

    move-object/from16 v3, p0

    :try_start_0
    iget-object v0, v3, Lcom/google/android/gms/internal/ads/zzamv;->zzi:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    new-instance v5, Ljava/util/HashMap;

    .line 2
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    .line 3
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v7, Ljava/util/HashMap;

    .line 4
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Lcom/google/android/gms/internal/ads/zzamw;

    const-string v9, ""

    const v10, -0x800001

    const/high16 v12, -0x80000000

    move v11, v10

    move v13, v12

    move v14, v10

    move v15, v10

    move/from16 v16, v12

    move/from16 v17, v10

    move/from16 v18, v12

    invoke-direct/range {v8 .. v18}, Lcom/google/android/gms/internal/ads/zzamw;-><init>(Ljava/lang/String;FFIIFFIFI)V

    .line 5
    invoke-interface {v6, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    .line 6
    invoke-direct {v0, v8, v9, v10}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/4 v8, 0x0

    .line 7
    invoke-interface {v4, v0, v8}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance v9, Ljava/util/ArrayDeque;

    .line 8
    invoke-direct {v9}, Ljava/util/ArrayDeque;-><init>()V

    .line 9
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    sget-object v10, Lcom/google/android/gms/internal/ads/zzamv;->zzh:Lcom/google/android/gms/internal/ads/zzamt;

    move-object v13, v8

    move-object v15, v13

    const/4 v14, 0x0

    const/16 v16, 0xf

    :goto_0
    const/4 v11, 0x1

    if-eq v0, v11, :cond_4b

    .line 10
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v17

    const/16 p2, 0x0

    move-object/from16 v12, v17

    check-cast v12, Lcom/google/android/gms/internal/ads/zzams;

    move-object/from16 p3, v8

    const/4 v8, 0x2

    if-nez v14, :cond_48

    move/from16 v18, v11

    .line 11
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_f

    move-object/from16 v19, v1

    const-string v1, "tt"

    if-ne v0, v8, :cond_42

    .line 12
    :try_start_1
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_10
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_f

    const/high16 v17, 0x3f800000    # 1.0f

    const-string v8, "TtmlParser"

    if-eqz v0, :cond_f

    :try_start_2
    const-string v0, "frameRate"

    .line 13
    invoke-interface {v4, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_0
    const/16 v0, 0x1e

    :goto_1
    const-string v10, "frameRateMultiplier"

    .line 15
    invoke-interface {v4, v2, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_10
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_f

    const-string v15, " "

    if-eqz v10, :cond_2

    .line 16
    :try_start_3
    sget v16, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    const/4 v3, -0x1

    .line 17
    invoke-virtual {v10, v15, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 18
    array-length v10, v3

    move-object/from16 v16, v3

    const/4 v3, 0x2

    if-ne v10, v3, :cond_1

    move/from16 v3, v18

    goto :goto_2

    :cond_1
    move/from16 v3, p2

    :goto_2
    const-string v10, "frameRateMultiplier doesn\'t have 2 parts"

    invoke-static {v3, v10}, Lcom/google/android/gms/internal/ads/zzeq;->zze(ZLjava/lang/Object;)V

    .line 19
    aget-object v3, v16, p2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    .line 20
    aget-object v10, v16, v18

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v3, v10

    goto :goto_3

    :cond_2
    move/from16 v3, v17

    :goto_3
    sget-object v10, Lcom/google/android/gms/internal/ads/zzamv;->zzh:Lcom/google/android/gms/internal/ads/zzamt;

    move/from16 v16, v3

    .line 21
    iget v3, v10, Lcom/google/android/gms/internal/ads/zzamt;->zzb:I

    move/from16 v20, v3

    const-string v3, "subFrameRate"

    .line 22
    invoke-interface {v4, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 23
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_4

    :cond_3
    move/from16 v3, v20

    .line 24
    :goto_4
    iget v10, v10, Lcom/google/android/gms/internal/ads/zzamt;->zzc:I

    move/from16 v20, v10

    const-string v10, "tickRate"

    .line 25
    invoke-interface {v4, v2, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4

    .line 26
    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    goto :goto_5

    :cond_4
    move/from16 v10, v20

    :goto_5
    move-object/from16 v20, v13

    new-instance v13, Lcom/google/android/gms/internal/ads/zzamt;

    int-to-float v0, v0

    mul-float v0, v0, v16

    invoke-direct {v13, v0, v3, v10}, Lcom/google/android/gms/internal/ads/zzamt;-><init>(FII)V

    const-string v0, "cellResolution"

    .line 27
    invoke-interface {v4, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    :goto_6
    move-object/from16 v21, v2

    move-object/from16 v16, v13

    move/from16 v22, v14

    :goto_7
    const/16 v2, 0xf

    goto/16 :goto_a

    .line 42
    :cond_5
    sget-object v3, Lcom/google/android/gms/internal/ads/zzamv;->zzg:Ljava/util/regex/Pattern;

    .line 28
    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 29
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_6

    const-string v3, "Ignoring malformed cell resolution: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_10
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_f

    goto :goto_6

    :cond_6
    move/from16 v10, v18

    .line 31
    :try_start_4
    invoke-virtual {v3, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_a

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_10
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_f

    move-object/from16 v21, v2

    const/4 v2, 0x2

    .line 32
    :try_start_5
    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_10
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_f

    if-eqz v10, :cond_8

    if-eqz v2, :cond_7

    move-object/from16 v16, v13

    const/4 v3, 0x1

    goto :goto_9

    :cond_7
    move/from16 v2, p2

    move v3, v2

    goto :goto_8

    :cond_8
    move/from16 v3, p2

    :goto_8
    move-object/from16 v16, v13

    :goto_9
    :try_start_6
    new-instance v13, Ljava/lang/StringBuilder;

    .line 33
    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_10
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_f

    move/from16 v22, v14

    :try_start_7
    const-string v14, "Invalid cell resolution "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Lcom/google/android/gms/internal/ads/zzeq;->zze(ZLjava/lang/Object;)V

    goto :goto_a

    :cond_9
    move-object/from16 v16, v13

    move/from16 v22, v14

    .line 34
    throw p3

    :cond_a
    move-object/from16 v21, v2

    move-object/from16 v16, v13

    move/from16 v22, v14

    .line 35
    throw p3
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_10
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_f

    :catch_0
    move-object/from16 v21, v2

    :catch_1
    move-object/from16 v16, v13

    :catch_2
    move/from16 v22, v14

    .line 147
    :catch_3
    :try_start_8
    const-string v2, "Ignoring malformed cell resolution: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 36
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 27
    :goto_a
    const-string v0, "extent"

    .line 37
    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    :goto_b
    move-object/from16 v15, p3

    goto :goto_c

    .line 139
    :cond_b
    sget-object v3, Lcom/google/android/gms/internal/ads/zzamv;->zzf:Ljava/util/regex/Pattern;

    .line 38
    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 39
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_c

    const-string v3, "Ignoring non-pixel tts extent: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_8 .. :try_end_8} :catch_10
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_f

    goto :goto_b

    :cond_c
    const/4 v10, 0x1

    .line 41
    :try_start_9
    invoke-virtual {v3, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_e

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 v13, 0x2

    .line 42
    invoke-virtual {v3, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    new-instance v13, Lcom/google/android/gms/internal/ads/zzamu;

    invoke-direct {v13, v10, v3}, Lcom/google/android/gms/internal/ads/zzamu;-><init>(II)V

    move-object v15, v13

    goto :goto_c

    .line 43
    :cond_d
    throw p3

    .line 44
    :cond_e
    throw p3
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_9} :catch_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9 .. :try_end_9} :catch_10
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_f

    .line 138
    :catch_4
    :try_start_a
    const-string v3, "Ignoring malformed tts extent: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    :goto_c
    move-object/from16 v10, v16

    goto :goto_d

    :cond_f
    move-object/from16 v21, v2

    move-object/from16 v20, v13

    move/from16 v22, v14

    move/from16 v2, v16

    .line 46
    :goto_d
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_a} :catch_10
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_f

    const-string v1, "image"

    const-string v3, "metadata"

    const-string v13, "region"

    const-string v14, "head"

    move-object/from16 v23, v9

    const-string v9, "style"

    if-nez v0, :cond_11

    .line 47
    :try_start_b
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "body"

    .line 48
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "div"

    .line 49
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "p"

    .line 50
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    sget-object v0, Lcom/google/firebase/components/qA/UjWRcYtOK;->exUZt:Ljava/lang/String;

    .line 51
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "br"

    .line 52
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 53
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "styling"

    .line 54
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "layout"

    .line 55
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 56
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 57
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 58
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "data"

    .line 59
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "information"

    .line 60
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_e

    .line 139
    :cond_10
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignoring unsupported tag: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zze(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v16, v2

    move-object v1, v5

    move-object/from16 v13, v20

    move-object/from16 v9, v23

    goto/16 :goto_2a

    .line 61
    :cond_11
    :goto_e
    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 62
    :goto_f
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 63
    invoke-static {v4, v9}, Lcom/google/android/gms/internal/ads/zzge;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 64
    invoke-static {v4, v9}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v11, Lcom/google/android/gms/internal/ads/zzamy;

    invoke-direct {v11}, Lcom/google/android/gms/internal/ads/zzamy;-><init>()V

    .line 65
    invoke-static {v4, v11}, Lcom/google/android/gms/internal/ads/zzamv;->zzf(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v11

    if-eqz v0, :cond_12

    .line 66
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzamv;->zzg(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v12, v0

    move-object/from16 v16, v10

    move/from16 v10, p2

    :goto_10
    if-ge v10, v12, :cond_13

    move/from16 v24, v10

    aget-object v10, v0, v24

    .line 67
    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/ads/zzamy;

    invoke-virtual {v11, v10}, Lcom/google/android/gms/internal/ads/zzamy;->zzl(Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    add-int/lit8 v10, v24, 0x1

    goto :goto_10

    :cond_12
    move-object/from16 v16, v10

    .line 68
    :cond_13
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzamy;->zzE()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 69
    invoke-interface {v5, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_14
    move-object/from16 v16, v10

    .line 70
    invoke-static {v4, v13}, Lcom/google/android/gms/internal/ads/zzge;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0
    :try_end_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_b .. :try_end_b} :catch_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_f

    const-string v10, "id"

    if-nez v0, :cond_18

    .line 113
    :try_start_c
    invoke-static {v4, v3}, Lcom/google/android/gms/internal/ads/zzge;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 114
    :cond_15
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 115
    invoke-static {v4, v1}, Lcom/google/android/gms/internal/ads/zzge;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 116
    invoke-static {v4, v10}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 117
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v11

    .line 118
    invoke-interface {v7, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    :cond_16
    invoke-static {v4, v3}, Lcom/google/android/gms/internal/ads/zzge;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_17
    :goto_11
    move-object/from16 v35, v1

    move-object/from16 v36, v3

    move-object/from16 v37, v5

    goto/16 :goto_1c

    .line 71
    :cond_18
    invoke-static {v4, v10}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    if-nez v25, :cond_19

    move-object/from16 v0, p3

    move-object/from16 v35, v1

    move-object/from16 v36, v3

    move-object/from16 v37, v5

    goto/16 :goto_1b

    .line 112
    :cond_19
    const-string v0, "origin"

    .line 72
    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    sget-object v10, Lcom/google/android/gms/internal/ads/zzamv;->zzb:Ljava/util/regex/Pattern;

    .line 73
    invoke-virtual {v10, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    sget-object v12, Lcom/google/android/gms/internal/ads/zzamv;->zzf:Ljava/util/regex/Pattern;

    move-object/from16 v35, v1

    .line 74
    invoke-virtual {v12, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 75
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v24
    :try_end_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_c} :catch_10
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_f

    move-object/from16 v36, v3

    const-string v3, "Ignoring region with missing tts:extent: "

    const/high16 v26, 0x42c80000    # 100.0f

    if-eqz v24, :cond_1c

    move-object/from16 v37, v5

    const/4 v5, 0x1

    .line 76
    :try_start_d
    invoke-virtual {v11, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1b

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    div-float v1, v1, v26

    const/4 v5, 0x2

    .line 77
    invoke-virtual {v11, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1a

    invoke-static {v11}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    div-float v5, v5, v26

    goto :goto_12

    .line 78
    :cond_1a
    throw p3

    .line 79
    :cond_1b
    throw p3
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_d} :catch_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_d} :catch_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_f

    .line 149
    :catch_5
    :try_start_e
    const-string v1, "Ignoring region with malformed origin: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_1c
    move-object/from16 v37, v5

    .line 81
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_2f

    if-nez v15, :cond_1d

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_e} :catch_10
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_f

    goto/16 :goto_1a

    :cond_1d
    const/4 v5, 0x1

    .line 83
    :try_start_f
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_2e

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v11, 0x2

    .line 84
    invoke-virtual {v1, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2d

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v5, v5

    iget v11, v15, Lcom/google/android/gms/internal/ads/zzamu;->zza:I

    int-to-float v11, v11

    div-float/2addr v5, v11

    int-to-float v1, v1

    iget v11, v15, Lcom/google/android/gms/internal/ads/zzamu;->zzb:I
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_f .. :try_end_f} :catch_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_f} :catch_10
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_f

    int-to-float v11, v11

    div-float/2addr v1, v11

    move/from16 v38, v5

    move v5, v1

    move/from16 v1, v38

    .line 77
    :goto_12
    :try_start_10
    const-string v11, "extent"

    .line 85
    invoke-static {v4, v11}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_2c

    .line 86
    invoke-virtual {v10, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 87
    invoke-virtual {v12, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 88
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12
    :try_end_10
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_10 .. :try_end_10} :catch_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_f

    if-eqz v12, :cond_20

    const/4 v12, 0x1

    .line 89
    :try_start_11
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1f

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v26

    const/4 v11, 0x2

    .line 90
    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1e

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float v0, v0, v26

    :goto_13
    move/from16 v31, v0

    move/from16 v30, v3

    goto :goto_14

    .line 91
    :cond_1e
    throw p3

    .line 92
    :cond_1f
    throw p3
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_11} :catch_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_11} :catch_10
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_f

    .line 78
    :catch_6
    :try_start_12
    const-string v1, "Ignoring region with malformed extent: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1a

    .line 94
    :cond_20
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_2b

    if-nez v15, :cond_21

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12 .. :try_end_12} :catch_10
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_f

    goto/16 :goto_1a

    :cond_21
    const/4 v10, 0x1

    .line 96
    :try_start_13
    invoke-virtual {v11, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2a

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v10, 0x2

    .line 97
    invoke-virtual {v11, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_29

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    int-to-float v3, v3

    iget v11, v15, Lcom/google/android/gms/internal/ads/zzamu;->zza:I

    int-to-float v11, v11

    div-float/2addr v3, v11

    int-to-float v10, v10

    iget v0, v15, Lcom/google/android/gms/internal/ads/zzamu;->zzb:I
    :try_end_13
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_13} :catch_7
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_13 .. :try_end_13} :catch_10
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_f

    int-to-float v0, v0

    div-float v0, v10, v0

    goto :goto_13

    .line 90
    :goto_14
    :try_start_14
    const-string v0, "displayAlign"

    .line 98
    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 99
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3
    :try_end_14
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_14 .. :try_end_14} :catch_10
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_f

    const v10, -0x514d33ab

    if-eq v3, v10, :cond_23

    const v10, 0x58705dc

    if-eq v3, v10, :cond_22

    goto :goto_15

    .line 101
    :cond_22
    const-string v3, "after"

    .line 99
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    add-float v5, v5, v31

    move/from16 v27, v5

    const/16 v29, 0x2

    goto :goto_16

    :cond_23
    const-string v3, "center"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v31, v0

    add-float/2addr v5, v0

    move/from16 v27, v5

    const/16 v29, 0x1

    goto :goto_16

    :cond_24
    :goto_15
    move/from16 v29, p2

    move/from16 v27, v5

    :goto_16
    int-to-float v0, v2

    div-float v33, v17, v0

    :try_start_15
    const-string v0, "writingMode"

    .line 100
    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zzge;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 101
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzfxm;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3
    :try_end_15
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_15 .. :try_end_15} :catch_10
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_f

    const/16 v5, 0xe6e

    if-eq v3, v5, :cond_27

    const v5, 0x363874

    if-eq v3, v5, :cond_26

    const v5, 0x363928

    if-eq v3, v5, :cond_25

    goto :goto_18

    :cond_25
    const-string v3, "tbrl"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/16 v34, 0x1

    goto :goto_19

    :cond_26
    const-string v3, "tblr"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_17

    :cond_27
    const-string v3, "tb"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    :goto_17
    const/16 v34, 0x2

    goto :goto_19

    :cond_28
    :goto_18
    const/high16 v3, -0x80000000

    move/from16 v34, v3

    :goto_19
    :try_start_16
    new-instance v24, Lcom/google/android/gms/internal/ads/zzamw;

    const/16 v28, 0x0

    const/16 v32, 0x1

    move/from16 v26, v1

    invoke-direct/range {v24 .. v34}, Lcom/google/android/gms/internal/ads/zzamw;-><init>(Ljava/lang/String;FFIIFFIFI)V
    :try_end_16
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_16 .. :try_end_16} :catch_10
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_f

    move-object/from16 v0, v24

    goto :goto_1b

    .line 102
    :cond_29
    :try_start_17
    throw p3

    .line 103
    :cond_2a
    throw p3
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_17 .. :try_end_17} :catch_7
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_17 .. :try_end_17} :catch_10
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_f

    .line 91
    :catch_7
    :try_start_18
    const-string v1, "Ignoring region with malformed extent: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1a

    .line 97
    :cond_2b
    const-string v1, "Ignoring region with unsupported extent: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1a

    :cond_2c
    const-string v0, "Ignoring region without an extent"

    .line 106
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_18
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_18 .. :try_end_18} :catch_10
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_f

    goto :goto_1a

    .line 107
    :cond_2d
    :try_start_19
    throw p3

    .line 108
    :cond_2e
    throw p3
    :try_end_19
    .catch Ljava/lang/NumberFormatException; {:try_start_19 .. :try_end_19} :catch_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_19 .. :try_end_19} :catch_10
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_f

    .line 102
    :catch_8
    :try_start_1a
    const-string v1, "Ignoring region with malformed origin: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1a

    .line 84
    :cond_2f
    const-string v1, "Ignoring region with unsupported origin: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1a

    :cond_30
    move-object/from16 v35, v1

    move-object/from16 v36, v3

    move-object/from16 v37, v5

    const-string v0, "Ignoring region without an origin"

    .line 111
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzf(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1a
    move-object/from16 v0, p3

    :goto_1b
    if-eqz v0, :cond_31

    .line 71
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzamw;->zza:Ljava/lang/String;

    .line 112
    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    :cond_31
    :goto_1c
    invoke-static {v4, v14}, Lcom/google/android/gms/internal/ads/zzge;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0
    :try_end_1a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1a .. :try_end_1a} :catch_10
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_f

    if-eqz v0, :cond_32

    move-object v3, v15

    move-object/from16 v10, v16

    move-object/from16 v9, v23

    goto/16 :goto_26

    :cond_32
    move-object/from16 v10, v16

    move-object/from16 v1, v35

    move-object/from16 v3, v36

    move-object/from16 v5, v37

    goto/16 :goto_f

    :cond_33
    move-object/from16 v37, v5

    move-object/from16 v16, v10

    .line 121
    :try_start_1b
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    move-object/from16 v1, p3

    .line 122
    invoke-static {v4, v1}, Lcom/google/android/gms/internal/ads/zzamv;->zzf(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzamy;)Lcom/google/android/gms/internal/ads/zzamy;

    move-result-object v29
    :try_end_1b
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1b .. :try_end_1b} :catch_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1b .. :try_end_1b} :catch_10
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_f

    move/from16 v1, p2

    move-object/from16 v31, v19

    const-wide v24, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v26, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v30, 0x0

    const/16 v32, 0x0

    const-wide v33, -0x7fffffffffffffffL    # -4.9E-324

    :goto_1d
    if-ge v1, v0, :cond_38

    .line 123
    :try_start_1c
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 124
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 125
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v14
    :try_end_1c
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1c .. :try_end_1c} :catch_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1c .. :try_end_1c} :catch_10
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_f

    sparse-switch v14, :sswitch_data_0

    move-object/from16 v10, v16

    const/4 v14, 0x1

    goto :goto_1f

    .line 133
    :sswitch_0
    const-string v14, "backgroundImage"

    .line 125
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    :try_start_1d
    const-string v3, "#"

    .line 126
    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_1d
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1d .. :try_end_1d} :catch_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1d .. :try_end_1d} :catch_10
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_f

    if-eqz v3, :cond_34

    const/4 v14, 0x1

    .line 127
    :try_start_1e
    invoke-virtual {v5, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1e
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1e .. :try_end_1e} :catch_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1e .. :try_end_1e} :catch_10
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_f

    move-object/from16 v32, v3

    goto :goto_1e

    :catch_9
    move-exception v0

    const/4 v14, 0x1

    goto/16 :goto_27

    :cond_34
    const/4 v14, 0x1

    goto :goto_1e

    :sswitch_1
    const/4 v14, 0x1

    .line 125
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 129
    :try_start_1f
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzamv;->zzg(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 130
    array-length v5, v3
    :try_end_1f
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_1f .. :try_end_1f} :catch_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1f .. :try_end_1f} :catch_10
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_1f} :catch_f

    if-lez v5, :cond_35

    move-object/from16 v30, v3

    :cond_35
    :goto_1e
    move-object/from16 v10, v16

    :goto_1f
    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_20

    :sswitch_2
    const/4 v14, 0x1

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 125
    const-string v10, "begin"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    move-object/from16 v10, v16

    .line 133
    :try_start_20
    invoke-static {v5, v10}, Lcom/google/android/gms/internal/ads/zzamv;->zzc(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzamt;)J

    move-result-wide v26
    :try_end_20
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_20 .. :try_end_20} :catch_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_20 .. :try_end_20} :catch_10
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_20} :catch_f

    goto :goto_20

    :cond_36
    move-object/from16 v10, v16

    goto :goto_20

    :sswitch_3
    move-object/from16 v10, v16

    const/4 v14, 0x1

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 125
    const-string v11, "end"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 132
    :try_start_21
    invoke-static {v5, v10}, Lcom/google/android/gms/internal/ads/zzamv;->zzc(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzamt;)J

    move-result-wide v24
    :try_end_21
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_21 .. :try_end_21} :catch_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_21 .. :try_end_21} :catch_10
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_f

    goto :goto_20

    :sswitch_4
    move-object/from16 v10, v16

    const/4 v14, 0x1

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 125
    const-string v11, "dur"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 131
    :try_start_22
    invoke-static {v5, v10}, Lcom/google/android/gms/internal/ads/zzamv;->zzc(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzamt;)J

    move-result-wide v33
    :try_end_22
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_22 .. :try_end_22} :catch_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_22 .. :try_end_22} :catch_10
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_22} :catch_f

    goto :goto_20

    :sswitch_5
    move-object/from16 v10, v16

    const/4 v14, 0x1

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 125
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 128
    :try_start_23
    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    move-object/from16 v31, v5

    :cond_37
    :goto_20
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v16, v10

    goto/16 :goto_1d

    :catch_a
    move-exception v0

    move-object/from16 v10, v16

    const/4 v14, 0x1

    :goto_21
    move-object v3, v15

    goto/16 :goto_28

    :cond_38
    move-object/from16 v10, v16

    const/4 v14, 0x1

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v12, :cond_3c

    .line 125
    iget-wide v0, v12, Lcom/google/android/gms/internal/ads/zzams;->zzd:J
    :try_end_23
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_23 .. :try_end_23} :catch_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_23 .. :try_end_23} :catch_10
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_f

    cmp-long v3, v0, v17

    if-eqz v3, :cond_3b

    cmp-long v3, v26, v17

    if-eqz v3, :cond_39

    add-long v26, v26, v0

    goto :goto_22

    :cond_39
    move-wide/from16 v26, v17

    :goto_22
    cmp-long v3, v24, v17

    if-eqz v3, :cond_3a

    add-long v24, v24, v0

    goto :goto_23

    :cond_3a
    move-object v0, v12

    move-wide/from16 v24, v17

    goto :goto_24

    :cond_3b
    :goto_23
    move-object v0, v12

    goto :goto_24

    :catch_b
    move-exception v0

    goto :goto_21

    :cond_3c
    const/4 v0, 0x0

    :goto_24
    cmp-long v1, v24, v17

    if-nez v1, :cond_3f

    cmp-long v1, v33, v17

    if-eqz v1, :cond_3d

    add-long v16, v26, v33

    move-object v3, v15

    move-wide/from16 v17, v16

    goto :goto_25

    :cond_3d
    if-eqz v0, :cond_3e

    move-object v3, v15

    .line 137
    :try_start_24
    iget-wide v14, v0, Lcom/google/android/gms/internal/ads/zzams;->zze:J

    cmp-long v1, v14, v17

    if-eqz v1, :cond_40

    move-wide/from16 v17, v14

    goto :goto_25

    :cond_3e
    move-object v3, v15

    goto :goto_25

    :cond_3f
    move-object v3, v15

    move-wide/from16 v17, v24

    .line 134
    :cond_40
    :goto_25
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v33, v0

    move-wide/from16 v25, v26

    move-wide/from16 v27, v17

    .line 135
    invoke-static/range {v24 .. v33}, Lcom/google/android/gms/internal/ads/zzams;->zzb(Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzamy;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzams;)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v0
    :try_end_24
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_24 .. :try_end_24} :catch_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_24 .. :try_end_24} :catch_10
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_24} :catch_f

    move-object/from16 v9, v23

    .line 136
    :try_start_25
    invoke-virtual {v9, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    if-eqz v12, :cond_41

    .line 137
    invoke-virtual {v12, v0}, Lcom/google/android/gms/internal/ads/zzams;->zzf(Lcom/google/android/gms/internal/ads/zzams;)V
    :try_end_25
    .catch Lcom/google/android/gms/internal/ads/zzalr; {:try_start_25 .. :try_end_25} :catch_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_25 .. :try_end_25} :catch_10
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_25} :catch_f

    :cond_41
    :goto_26
    move/from16 v16, v2

    move-object v15, v3

    move-object/from16 v13, v20

    move/from16 v14, v22

    move-object/from16 v1, v37

    goto/16 :goto_30

    :catch_c
    move-exception v0

    goto :goto_29

    :catch_d
    move-exception v0

    goto :goto_28

    :catch_e
    move-exception v0

    :goto_27
    move-object v3, v15

    move-object/from16 v10, v16

    :goto_28
    move-object/from16 v9, v23

    .line 107
    :goto_29
    :try_start_26
    const-string v1, "Suppressing parser error"

    .line 138
    invoke-static {v8, v1, v0}, Lcom/google/android/gms/internal/ads/zzfk;->zzg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move/from16 v16, v2

    move-object v15, v3

    move-object/from16 v13, v20

    move-object/from16 v1, v37

    :goto_2a
    const/4 v14, 0x1

    goto/16 :goto_30

    :cond_42
    move-object/from16 v21, v2

    move-object/from16 v37, v5

    move-object/from16 v20, v13

    move/from16 v22, v14

    const/4 v2, 0x4

    if-ne v0, v2, :cond_44

    if-eqz v12, :cond_43

    .line 140
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzams;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzams;

    move-result-object v0

    invoke-virtual {v12, v0}, Lcom/google/android/gms/internal/ads/zzams;->zzf(Lcom/google/android/gms/internal/ads/zzams;)V

    goto :goto_2c

    :cond_43
    const/4 v1, 0x0

    .line 147
    throw v1

    :cond_44
    const/4 v2, 0x3

    if-ne v0, v2, :cond_47

    .line 141
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    new-instance v13, Lcom/google/android/gms/internal/ads/zzamz;

    .line 142
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzams;

    if-eqz v0, :cond_45

    move-object/from16 v1, v37

    invoke-direct {v13, v0, v1, v6, v7}, Lcom/google/android/gms/internal/ads/zzamz;-><init>(Lcom/google/android/gms/internal/ads/zzams;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_2b

    :cond_45
    const/4 v1, 0x0

    .line 148
    throw v1

    :cond_46
    move-object/from16 v1, v37

    move-object/from16 v13, v20

    .line 143
    :goto_2b
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    goto :goto_2f

    :cond_47
    :goto_2c
    move-object/from16 v1, v37

    goto :goto_2e

    :cond_48
    move-object/from16 v19, v1

    move-object/from16 v21, v2

    move-object v1, v5

    move v11, v8

    move-object/from16 v20, v13

    move/from16 v22, v14

    if-ne v0, v11, :cond_49

    add-int/lit8 v14, v22, 0x1

    :goto_2d
    move-object/from16 v13, v20

    goto :goto_30

    :cond_49
    const/4 v2, 0x3

    if-ne v0, v2, :cond_4a

    add-int/lit8 v14, v22, -0x1

    goto :goto_2d

    :cond_4a
    :goto_2e
    move-object/from16 v13, v20

    :goto_2f
    move/from16 v14, v22

    .line 144
    :goto_30
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 145
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    move-object/from16 v3, p0

    move-object v5, v1

    move-object/from16 v1, v19

    move-object/from16 v2, v21

    const/4 v8, 0x0

    goto/16 :goto_0

    :cond_4b
    move-object/from16 v20, v13

    if-eqz v20, :cond_4c

    return-object v20

    :cond_4c
    const/4 v1, 0x0

    .line 146
    throw v1
    :try_end_26
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_26 .. :try_end_26} :catch_10
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_26} :catch_f

    :catch_f
    move-exception v0

    .line 150
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error when reading input."

    .line 149
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_10
    move-exception v0

    .line 146
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to decode source"

    .line 150
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :sswitch_data_0
    .sparse-switch
        -0x37b7d90c -> :sswitch_5
        0x18601 -> :sswitch_4
        0x188db -> :sswitch_3
        0x59478a9 -> :sswitch_2
        0x68b1db1 -> :sswitch_1
        0x4d0b70cd -> :sswitch_0
    .end sparse-switch
.end method
