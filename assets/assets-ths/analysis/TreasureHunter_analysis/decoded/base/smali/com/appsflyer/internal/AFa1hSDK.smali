.class public Lcom/appsflyer/internal/AFa1hSDK;
.super Ljava/lang/Object;


# static fields
.field private static final $$a:[B = null

.field private static final $$b:I = 0x0

.field private static $10:I = 0x0

.field private static $11:I = 0x1

.field private static $12:I = 0x0

.field private static $13:I = 0x1

.field public static final AFInAppEventType:Ljava/util/Map;

.field private static afDebugLog:J

.field private static afErrorLog:I

.field private static afErrorLogForExcManagerOnly:[B

.field private static afInfoLog:I

.field private static afVerboseLog:I

.field private static afWarnLog:I

.field public static final d:Ljava/util/Map;

.field private static e:Ljava/lang/Object;

.field private static force:J

.field private static i:Ljava/lang/Object;

.field private static unregisterClient:[B

.field private static v:J

.field private static w:[B


# direct methods
.method private static $$c(SSI)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x2

    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$13:I

    add-int/lit8 v2, v1, 0x73

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFa1hSDK;->$12:I

    rem-int/2addr v2, v0

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    add-int/lit8 v3, p0, 0x1

    rsub-int p2, p2, 0x495

    rsub-int/lit8 p1, p1, 0x77

    new-array v3, v3, [B

    const/4 v4, 0x0

    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x79

    rem-int/lit16 v5, v1, 0x80

    sput v5, Lcom/appsflyer/internal/AFa1hSDK;->$12:I

    rem-int/2addr v1, v0

    if-eqz v1, :cond_0

    const/16 v0, 0x3c

    div-int/2addr v0, v4

    :cond_0
    move v0, p2

    move v1, v4

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_0
    int-to-byte v1, p1

    aput-byte v1, v3, v0

    if-ne v0, p0, :cond_2

    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v3, v4}, Ljava/lang/String;-><init>([BI)V

    return-object p0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    aget-byte v1, v2, p2

    move v6, v0

    move v0, p2

    move p2, v1

    move v1, v6

    :goto_1
    add-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x3

    add-int/lit8 p2, v0, 0x1

    move v0, v1

    goto :goto_0
.end method

.method static constructor <clinit>()V
    .locals 58

    const-class v1, [B

    invoke-static {}, Lcom/appsflyer/internal/AFa1hSDK;->init$0()V

    const/4 v2, 0x2

    .line 2000
    :try_start_0
    new-array v0, v2, [Ljava/lang/Object;

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v0, v5

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v0, v7

    sget-object v6, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v8, 0xc2

    aget-byte v8, v6, v8

    int-to-byte v8, v8

    const/16 v9, 0x69

    aget-byte v10, v6, v9

    int-to-byte v10, v10

    const/16 v11, 0x491

    int-to-short v11, v11

    invoke-static {v8, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const/16 v10, 0x1a

    aget-byte v11, v6, v10

    int-to-byte v11, v11

    const/16 v12, 0x2e

    aget-byte v13, v6, v12

    int-to-byte v13, v13

    const/16 v14, 0x470

    int-to-short v14, v14

    invoke-static {v11, v13, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v11

    new-array v13, v2, [Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v14, v13, v7

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v14, v13, v5

    invoke-virtual {v8, v11, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    const/4 v11, 0x0

    invoke-virtual {v8, v11, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_59

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    long-to-int v8, v13

    const v13, -0x20000893

    xor-int v14, v13, v8

    and-int/2addr v13, v8

    or-int/2addr v13, v14

    not-int v13, v13

    mul-int/lit16 v13, v13, 0x26f

    neg-int v13, v13

    neg-int v13, v13

    const v14, 0x854cf16

    or-int v15, v14, v13

    shl-int/2addr v15, v5

    xor-int/2addr v13, v14

    sub-int/2addr v15, v13

    not-int v13, v8

    const v14, 0x50b8c304

    or-int/2addr v13, v14

    mul-int/lit16 v13, v13, -0x26f

    and-int v14, v15, v13

    or-int/2addr v13, v15

    add-int/2addr v14, v13

    const v13, -0x23072c9c

    or-int/2addr v13, v8

    not-int v13, v13

    const v15, 0x20000892

    or-int/2addr v13, v15

    const v15, 0x53bfe70d

    xor-int v16, v15, v8

    and-int/2addr v8, v15

    or-int v8, v16, v8

    not-int v8, v8

    or-int/2addr v8, v13

    mul-int/lit16 v8, v8, 0x26f

    neg-int v8, v8

    neg-int v8, v8

    or-int v13, v14, v8

    shl-int/2addr v13, v5

    xor-int/2addr v8, v14

    sub-int/2addr v13, v8

    not-int v8, v0

    const v14, 0x10dedcae

    xor-int v15, v14, v8

    and-int/2addr v8, v14

    or-int/2addr v8, v15

    not-int v8, v8

    const v14, 0x9200351

    xor-int v15, v14, v8

    and-int/2addr v8, v14

    or-int/2addr v8, v15

    const v14, -0x10c01c89

    xor-int v15, v14, v0

    and-int/2addr v14, v0

    or-int/2addr v14, v15

    not-int v15, v14

    xor-int v16, v8, v15

    and-int/2addr v8, v15

    or-int v8, v16, v8

    mul-int/lit16 v8, v8, -0xfc

    neg-int v8, v8

    neg-int v8, v8

    xor-int v15, v13, v8

    and-int/2addr v8, v13

    shl-int/2addr v8, v5

    add-int/2addr v15, v8

    const v8, 0x7d1c16dc

    add-int/2addr v15, v8

    not-int v0, v0

    const v8, 0x10dedcae

    xor-int v13, v8, v0

    and-int/2addr v0, v8

    or-int/2addr v0, v13

    const v8, 0x93ec377

    or-int/2addr v0, v8

    not-int v0, v0

    not-int v8, v14

    or-int/2addr v0, v8

    mul-int/lit16 v8, v0, 0xfc

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    long-to-int v13, v13

    const v14, 0x34e90

    mul-int/2addr v0, v14

    mul-int/lit16 v14, v15, -0x35a

    add-int/2addr v0, v14

    or-int v14, v8, v13

    mul-int/lit16 v14, v14, -0x35b

    not-int v14, v14

    sub-int/2addr v0, v14

    sub-int/2addr v0, v5

    not-int v14, v13

    xor-int v16, v14, v8

    and-int/2addr v14, v8

    or-int v14, v16, v14

    not-int v14, v14

    move/from16 v16, v9

    not-int v9, v8

    move/from16 v17, v4

    not-int v4, v15

    xor-int v18, v9, v4

    and-int/2addr v9, v4

    or-int v9, v18, v9

    xor-int v18, v9, v13

    and-int/2addr v9, v13

    or-int v9, v18, v9

    not-int v9, v9

    xor-int v18, v14, v9

    and-int/2addr v9, v14

    or-int v9, v18, v9

    mul-int/lit16 v9, v9, 0x35b

    add-int/2addr v0, v9

    not-int v9, v13

    or-int/2addr v4, v9

    not-int v4, v4

    not-int v9, v15

    xor-int v13, v9, v8

    and-int/2addr v8, v9

    or-int/2addr v8, v13

    not-int v8, v8

    xor-int v9, v4, v8

    and-int/2addr v4, v8

    or-int/2addr v4, v9

    mul-int/lit16 v4, v4, 0x35b

    not-int v4, v4

    sub-int/2addr v0, v4

    sub-int/2addr v0, v5

    if-nez v0, :cond_0

    goto/16 :goto_51

    :cond_0
    const-wide v8, -0x35639f66afc09726L    # -2.654305789685746E51

    sput-wide v8, Lcom/appsflyer/internal/AFa1hSDK;->v:J

    const v0, 0x227a1884

    sput v0, Lcom/appsflyer/internal/AFa1hSDK;->afWarnLog:I

    sput v17, Lcom/appsflyer/internal/AFa1hSDK;->afVerboseLog:I

    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->afErrorLogForExcManagerOnly:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->AFInAppEventType:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->d:Ljava/util/Map;

    const/16 v0, 0x1ff

    :try_start_1
    aget-byte v0, v6, v0

    int-to-byte v0, v0

    const/16 v4, 0x6b

    aget-byte v8, v6, v4

    int-to-byte v8, v8

    const/16 v9, 0x463

    int-to-short v9, v9

    invoke-static {v0, v8, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v8

    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    if-nez v0, :cond_1

    const/16 v0, 0x7b

    aget-byte v0, v6, v0

    int-to-byte v0, v0

    aget-byte v9, v6, v4

    int-to-byte v9, v9

    const/16 v13, 0x443

    int-to-short v13, v13

    invoke-static {v0, v9, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_15

    goto :goto_0

    .line 0
    :cond_1
    rem-int v0, v2, v2

    move-object v0, v11

    :goto_0
    const/16 v9, 0x17

    const/4 v13, 0x6

    .line 3000
    :try_start_2
    aget-byte v9, v6, v9

    int-to-byte v9, v9

    aget-byte v15, v6, v16
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    int-to-byte v15, v15

    move/from16 v18, v4

    or-int/lit16 v4, v15, 0x421

    int-to-short v4, v4

    :try_start_3
    invoke-static {v9, v15, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aget-byte v9, v6, v13

    int-to-byte v9, v9

    aget-byte v6, v6, v18
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    int-to-byte v6, v6

    xor-int/lit16 v15, v6, 0x40a

    const/16 v19, 0x4

    and-int/lit16 v14, v6, 0x40a

    or-int/2addr v14, v15

    int-to-short v14, v14

    :try_start_4
    invoke-static {v9, v6, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    new-array v9, v7, [Ljava/lang/Class;

    invoke-virtual {v4, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    move-object v6, v11

    check-cast v6, [Ljava/lang/Object;

    invoke-virtual {v4, v11, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    if-eqz v4, :cond_2

    :catch_0
    move/from16 v20, v13

    goto :goto_1

    :catch_1
    move/from16 v18, v4

    :catch_2
    const/16 v19, 0x4

    :catch_3
    move-object v4, v11

    :cond_2
    :try_start_5
    sget-object v6, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v9, 0x48

    aget-byte v9, v6, v9

    int-to-byte v9, v9

    aget-byte v14, v6, v16

    int-to-byte v14, v14

    const/16 v15, 0x40d

    int-to-short v15, v15

    invoke-static {v9, v14, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aget-byte v14, v6, v18

    int-to-byte v14, v14

    aget-byte v6, v6, v19
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    int-to-byte v6, v6

    xor-int/lit16 v15, v6, 0x3e8

    move/from16 v20, v13

    and-int/lit16 v13, v6, 0x3e8

    or-int/2addr v13, v15

    int-to-short v13, v13

    :try_start_6
    invoke-static {v14, v6, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    new-array v13, v7, [Ljava/lang/Class;

    invoke-virtual {v9, v6, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    move-object v9, v11

    check-cast v9, [Ljava/lang/Object;

    invoke-virtual {v6, v11, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    :goto_1
    const/16 v6, 0x4f

    if-eqz v4, :cond_3

    .line 0
    :try_start_7
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    sget-object v13, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v14, v13, v6

    int-to-byte v14, v14

    aget-byte v13, v13, v19

    int-to-byte v13, v13

    const/16 v15, 0x3e4

    int-to-short v15, v15

    invoke-static {v14, v13, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v13

    move-object v14, v11

    check-cast v14, [Ljava/lang/Class;

    invoke-virtual {v9, v13, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    move-object v13, v11

    check-cast v13, [Ljava/lang/Object;

    invoke-virtual {v9, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_2

    :catch_5
    :cond_3
    move-object v9, v11

    :goto_2
    if-eqz v4, :cond_4

    :try_start_8
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v15, 0xc

    aget-byte v15, v14, v15

    int-to-byte v15, v15

    aget-byte v14, v14, v19
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    int-to-byte v14, v14

    move/from16 v21, v6

    or-int/lit16 v6, v14, 0x3ca

    int-to-short v6, v6

    :try_start_9
    invoke-static {v15, v14, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    move-object v14, v11

    check-cast v14, [Ljava/lang/Class;

    invoke-virtual {v13, v6, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    move-object v13, v11

    check-cast v13, [Ljava/lang/Object;

    invoke-virtual {v6, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    rem-int v13, v2, v2

    goto :goto_4

    :catch_6
    :goto_3
    move-object v6, v11

    goto :goto_4

    :catch_7
    :cond_4
    move/from16 v21, v6

    goto :goto_3

    :goto_4
    if-eqz v4, :cond_5

    :try_start_a
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v15, v14, v21

    int-to-byte v15, v15

    aget-byte v14, v14, v19
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    int-to-byte v14, v14

    move/from16 v22, v7

    const/16 v7, 0x3cc

    int-to-short v7, v7

    :try_start_b
    invoke-static {v15, v14, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    move-object v14, v11

    check-cast v14, [Ljava/lang/Class;

    invoke-virtual {v13, v7, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    move-object v13, v11

    check-cast v13, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    goto :goto_6

    :catch_8
    :goto_5
    move-object v4, v11

    goto :goto_6

    :catch_9
    :cond_5
    move/from16 v22, v7

    goto :goto_5

    :goto_6
    if-eqz v9, :cond_6

    :goto_7
    const/16 v23, 0x50

    goto :goto_8

    :cond_6
    if-nez v0, :cond_7

    move-object v9, v11

    goto :goto_7

    :cond_7
    :try_start_c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v14, v13, v21

    int-to-byte v14, v14

    const/16 v15, 0x2b6

    aget-byte v15, v13, v15

    int-to-byte v15, v15

    const/16 v23, 0x50

    const/16 v7, 0x3c2

    int-to-short v7, v7

    invoke-static {v14, v15, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_15

    :try_start_d
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v7, v13, v23

    int-to-byte v7, v7

    aget-byte v9, v13, v10

    int-to-byte v9, v9

    const/16 v13, 0x3b8

    int-to-short v13, v13

    invoke-static {v7, v9, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    new-array v9, v5, [Ljava/lang/Class;

    const-class v13, Ljava/lang/String;

    aput-object v13, v9, v22

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_58

    :goto_8
    if-eqz v4, :cond_8

    goto :goto_9

    :cond_8
    :try_start_e
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v4, v0, v10

    int-to-byte v4, v4

    int-to-byte v7, v4

    or-int/lit16 v13, v7, 0x3a0

    int-to-short v13, v13

    invoke-static {v4, v7, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_15

    :try_start_f
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    aget-byte v7, v0, v22

    int-to-byte v7, v7

    aget-byte v13, v0, v10

    int-to-byte v13, v13

    const/16 v14, 0x3a0

    int-to-short v14, v14

    invoke-static {v7, v13, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    aget-byte v13, v0, v21

    int-to-byte v13, v13

    aget-byte v14, v0, v19

    int-to-byte v14, v14

    xor-int/lit16 v15, v14, 0x381

    and-int/lit16 v12, v14, 0x381

    or-int/2addr v12, v15

    int-to-short v12, v12

    invoke-static {v13, v14, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v12

    new-array v13, v5, [Ljava/lang/Class;

    const-class v14, Ljava/lang/String;

    aput-object v14, v13, v22

    invoke-virtual {v7, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v11, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_57

    :try_start_10
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    aget-byte v7, v0, v23

    int-to-byte v7, v7

    aget-byte v0, v0, v10

    int-to-byte v0, v0

    const/16 v12, 0x3b8

    int-to-short v12, v12

    invoke-static {v7, v0, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v7, v5, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    aput-object v12, v7, v22

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_56

    :goto_9
    if-nez v6, :cond_a

    sget v0, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    or-int/lit8 v7, v0, 0x1

    shl-int/2addr v7, v5

    xor-int/2addr v0, v5

    sub-int/2addr v7, v0

    rem-int/lit16 v0, v7, 0x80

    sput v0, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr v7, v2

    if-eqz v9, :cond_a

    add-int/2addr v0, v3

    rem-int/lit16 v6, v0, 0x80

    sput v6, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v0, v2

    :try_start_11
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v6, 0x2f

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    aget-byte v7, v0, v18

    int-to-byte v7, v7

    const/16 v12, 0x387

    int-to-short v12, v12

    invoke-static {v6, v7, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_15

    :try_start_12
    new-array v7, v2, [Ljava/lang/Object;

    aput-object v6, v7, v5

    aput-object v9, v7, v22

    aget-byte v6, v0, v23

    int-to-byte v6, v6

    aget-byte v12, v0, v10

    int-to-byte v12, v12

    const/16 v13, 0x3b8

    int-to-short v13, v13

    invoke-static {v6, v12, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    new-array v12, v2, [Ljava/lang/Class;

    aget-byte v14, v0, v23

    int-to-byte v14, v14

    aget-byte v0, v0, v10

    int-to-byte v0, v0

    invoke-static {v14, v0, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aput-object v0, v12, v22

    const-class v0, Ljava/lang/String;

    aput-object v0, v12, v5

    invoke-virtual {v6, v12}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    goto :goto_a

    :catchall_0
    move-exception v0

    :try_start_13
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_9

    throw v1

    :cond_9
    throw v0

    :cond_a
    :goto_a
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v7, v0, v23

    int-to-byte v7, v7

    aget-byte v12, v0, v10

    int-to-byte v12, v12

    const/16 v13, 0x3b8

    int-to-short v13, v13

    invoke-static {v7, v12, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    invoke-static {v7, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/Object;

    aput-object v11, v7, v22

    aput-object v6, v7, v5

    aput-object v9, v7, v2

    aput-object v4, v7, v17

    aput-object v6, v7, v19

    const/4 v6, 0x5

    aput-object v9, v7, v6

    aput-object v4, v7, v20

    new-array v4, v3, [Z

    fill-array-data v4, :array_1

    new-array v9, v3, [Z

    fill-array-data v9, :array_2

    new-array v12, v3, [Z

    aput-boolean v22, v12, v22

    aput-boolean v22, v12, v5

    aput-boolean v5, v12, v2

    aput-boolean v5, v12, v17

    aput-boolean v22, v12, v19

    aput-boolean v5, v12, v6

    aput-boolean v5, v12, v20
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_15

    const/16 v14, 0x72

    :try_start_14
    aget-byte v14, v0, v14

    int-to-byte v14, v14

    aget-byte v15, v0, v16
    :try_end_14
    .catch Ljava/lang/ClassNotFoundException; {:try_start_14 .. :try_end_14} :catch_a
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_15

    int-to-byte v15, v15

    move/from16 v25, v3

    xor-int/lit16 v3, v15, 0x368

    and-int/lit16 v6, v15, 0x368

    or-int/2addr v3, v6

    int-to-short v3, v3

    :try_start_15
    invoke-static {v14, v15, v3}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v6, 0x38

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    const/16 v14, 0x2c

    aget-byte v0, v0, v14

    int-to-byte v0, v0

    or-int/lit16 v14, v0, 0x343

    int-to-short v14, v14

    invoke-static {v6, v0, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_15
    .catch Ljava/lang/ClassNotFoundException; {:try_start_15 .. :try_end_15} :catch_b
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_15

    const/16 v3, 0x22

    if-lt v0, v3, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move v3, v5

    goto :goto_b

    :cond_b
    move/from16 v3, v22

    :goto_b
    const/16 v6, 0x1d

    if-ne v0, v6, :cond_c

    goto :goto_c

    :cond_c
    if-lt v0, v10, :cond_d

    move v6, v5

    goto :goto_d

    :cond_d
    :goto_c
    move/from16 v6, v22

    :goto_d
    :try_start_16
    aput-boolean v6, v12, v22

    const/16 v6, 0x15

    if-lt v0, v6, :cond_e

    move v6, v5

    goto :goto_e

    :cond_e
    move/from16 v6, v22

    :goto_e
    aput-boolean v6, v12, v5
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_16 .. :try_end_16} :catch_c
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_15

    const/16 v6, 0x15

    if-lt v0, v6, :cond_f

    move v0, v5

    goto :goto_f

    :cond_f
    rem-int v0, v2, v2

    move/from16 v0, v22

    :goto_f
    :try_start_17
    aput-boolean v0, v12, v19
    :try_end_17
    .catch Ljava/lang/ClassNotFoundException; {:try_start_17 .. :try_end_17} :catch_c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_15

    goto :goto_10

    :catch_a
    move/from16 v25, v3

    :catch_b
    move/from16 v3, v22

    :catch_c
    :goto_10
    move/from16 v6, v22

    move v14, v6

    :goto_11
    if-nez v6, :cond_5f

    const/16 v0, 0x9

    if-ge v14, v0, :cond_5f

    sget v0, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v0, v0, 0x61

    rem-int/lit16 v15, v0, 0x80

    sput v15, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v0, v2

    if-nez v0, :cond_5e

    :try_start_18
    aget-boolean v0, v12, v14
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_15

    if-eqz v0, :cond_5d

    :try_start_19
    aget-boolean v27, v4, v14

    aget-object v0, v7, v14

    aget-boolean v28, v9, v14
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_53

    const/16 v29, 0x10

    if-eqz v27, :cond_14

    if-eqz v0, :cond_11

    .line 4000
    :try_start_1a
    sget-object v30, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_4

    const/16 v31, 0xe

    :try_start_1b
    aget-byte v15, v30, v23
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_3

    int-to-byte v15, v15

    move/from16 v32, v2

    :try_start_1c
    aget-byte v2, v30, v10

    int-to-byte v2, v2

    invoke-static {v15, v2, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v15, 0x112

    aget-byte v15, v30, v15
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_2

    int-to-byte v15, v15

    move/from16 v33, v10

    :try_start_1d
    aget-byte v10, v30, v18

    int-to-byte v10, v10

    const/16 v5, 0x361

    int-to-short v5, v5

    invoke-static {v15, v10, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_1

    if-eqz v2, :cond_12

    goto/16 :goto_14

    :catchall_1
    move-exception v0

    goto :goto_13

    :catchall_2
    move-exception v0

    goto :goto_12

    :catchall_3
    move-exception v0

    move/from16 v32, v2

    :goto_12
    move/from16 v33, v10

    goto :goto_13

    :catchall_4
    move-exception v0

    move/from16 v32, v2

    move/from16 v33, v10

    const/16 v31, 0xe

    :goto_13
    :try_start_1e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_10

    throw v2

    :cond_10
    throw v0

    :cond_11
    move/from16 v32, v2

    move/from16 v33, v10

    const/16 v31, 0xe

    :cond_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v10, v5, v29

    int-to-byte v10, v10

    const/16 v15, 0x7e

    aget-byte v15, v5, v15

    int-to-byte v15, v15

    const/16 v11, 0x35a

    int-to-short v11, v11

    invoke-static {v10, v15, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-byte v2, v5, v25

    int-to-byte v2, v2

    aget-byte v10, v5, v17

    int-to-byte v10, v10

    const/16 v11, 0x356

    int-to-short v11, v11

    invoke-static {v2, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    :try_start_1f
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v2, v5, v31

    int-to-byte v2, v2

    aget-byte v5, v5, v33

    int-to-byte v5, v5

    invoke-static {v2, v5, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x1

    new-array v10, v5, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v10, v22

    invoke-virtual {v2, v10}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_5

    :catchall_5
    move-exception v0

    :try_start_20
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_13

    throw v2

    :cond_13
    throw v0

    :cond_14
    move/from16 v32, v2

    move/from16 v33, v10

    const/16 v31, 0xe

    :goto_14
    if-eqz v27, :cond_29

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    .line 0
    rem-int v5, v32, v32

    .line 4000
    :try_start_21
    sget-object v5, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v10, v5, v22

    int-to-byte v10, v10

    aget-byte v11, v5, v33

    int-to-byte v11, v11

    const/16 v15, 0x3a0

    int-to-short v15, v15

    invoke-static {v10, v11, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    aget-byte v11, v5, v19

    int-to-byte v11, v11

    aget-byte v5, v5, v18

    int-to-byte v5, v5

    const/16 v15, 0x344

    int-to-short v15, v15

    invoke-static {v11, v5, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x0

    invoke-virtual {v10, v5, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v11, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v10
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_10

    const-wide/32 v35, -0x6069e416

    xor-long v10, v10, v35

    :try_start_22
    invoke-virtual {v2, v10, v11}, Ljava/util/Random;->setSeed(J)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_11

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    :goto_15
    if-nez v5, :cond_27

    .line 0
    sget v35, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    move-object/from16 v36, v1

    add-int/lit8 v1, v35, 0x19

    move/from16 v35, v3

    rem-int/lit16 v3, v1, 0x80

    sput v3, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_26

    if-nez v10, :cond_15

    move-object/from16 v38, v4

    move-object/from16 v37, v5

    move v3, v6

    move/from16 v1, v20

    goto/16 :goto_17

    :cond_15
    if-nez v11, :cond_17

    move-object v1, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    long-to-int v3, v3

    not-int v3, v3

    const v4, -0x768b448

    xor-int v37, v4, v3

    and-int/2addr v4, v3

    or-int v4, v37, v4

    not-int v4, v4

    const v37, 0x132302cf

    or-int v4, v37, v4

    mul-int/lit16 v4, v4, -0x3a5

    const v37, -0x4c8807b6

    add-int v37, v37, v4

    const v4, 0x132302cf

    or-int/2addr v3, v4

    not-int v3, v3

    const v4, -0x176bb6d0

    xor-int v38, v3, v4

    and-int/2addr v3, v4

    or-int v3, v38, v3

    mul-int/lit16 v3, v3, 0x3a5

    add-int v37, v37, v3

    const v3, 0x5af839a8

    and-int v4, v37, v3

    or-int v3, v37, v3

    add-int/2addr v4, v3

    move-object/from16 v37, v5

    move v3, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-int v5, v5

    const v6, 0x59dca44d

    xor-int v38, v6, v5

    and-int v39, v6, v5

    move/from16 v40, v6

    or-int v6, v38, v39

    move-object/from16 v38, v1

    not-int v1, v6

    const v39, 0x1162a0e0

    or-int v1, v39, v1

    mul-int/lit16 v1, v1, -0x29c

    neg-int v1, v1

    neg-int v1, v1

    const v41, -0x51a3a350

    or-int v42, v41, v1

    const/16 v30, 0x1

    shl-int/lit8 v42, v42, 0x1

    xor-int v1, v41, v1

    sub-int v42, v42, v1

    const v1, 0x1162a0e0

    xor-int v41, v1, v5

    and-int/2addr v1, v5

    or-int v1, v41, v1

    not-int v1, v1

    xor-int v5, v40, v1

    and-int v1, v40, v1

    or-int/2addr v1, v5

    mul-int/lit16 v1, v1, 0x538

    neg-int v1, v1

    neg-int v1, v1

    xor-int v5, v42, v1

    and-int v1, v42, v1

    const/16 v30, 0x1

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v5, v1

    or-int v1, v6, v39

    mul-int/lit16 v1, v1, 0x29c

    add-int/2addr v5, v1

    if-le v4, v5, :cond_16

    goto :goto_16

    :cond_16
    const/4 v1, 0x5

    goto :goto_17

    :cond_17
    move-object/from16 v38, v4

    move-object/from16 v37, v5

    move v3, v6

    if-nez v15, :cond_18

    :goto_16
    move/from16 v1, v19

    goto :goto_17

    :cond_18
    move/from16 v1, v17

    .line 4000
    :goto_17
    :try_start_23
    new-instance v4, Ljava/lang/StringBuilder;

    xor-int/lit8 v5, v1, 0x1

    and-int/lit8 v6, v1, 0x1

    const/16 v30, 0x1

    shl-int/lit8 v6, v6, 0x1

    add-int/2addr v5, v6

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v5, v22

    :goto_18
    if-ge v5, v1, :cond_1b

    move/from16 v39, v1

    if-eqz v28, :cond_1a

    move/from16 v6, v33

    invoke-virtual {v2, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-virtual {v2}, Ljava/util/Random;->nextBoolean()Z

    move-result v6

    if-eqz v6, :cond_19

    neg-int v1, v1

    neg-int v1, v1

    xor-int/lit8 v6, v1, 0x41

    and-int/lit8 v1, v1, 0x41

    const/16 v30, 0x1

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v6, v1

    move/from16 v40, v5

    goto :goto_19

    :cond_19
    move/from16 v40, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-int v5, v5

    mul-int/lit16 v6, v1, 0x212

    not-int v6, v6

    rsub-int v6, v6, 0x421

    const v41, 0xc6c0

    xor-int v42, v6, v41

    and-int v6, v6, v41

    const/16 v30, 0x1

    shl-int/lit8 v6, v6, 0x1

    add-int v42, v42, v6

    not-int v6, v5

    or-int/2addr v6, v1

    not-int v6, v6

    xor-int/lit8 v41, v1, 0x60

    and-int/lit8 v43, v1, 0x60

    move/from16 v44, v1

    or-int v1, v41, v43

    not-int v1, v1

    or-int/2addr v1, v6

    mul-int/lit16 v1, v1, 0x211

    xor-int v6, v42, v1

    and-int v1, v42, v1

    const/16 v30, 0x1

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v6, v1

    xor-int v1, v44, v5

    and-int v5, v44, v5

    or-int/2addr v1, v5

    not-int v1, v1

    const/16 v5, -0x61

    xor-int v41, v5, v1

    and-int/2addr v1, v5

    or-int v1, v41, v1

    mul-int/lit16 v1, v1, 0x211

    neg-int v1, v1

    neg-int v1, v1

    and-int v5, v6, v1

    or-int/2addr v1, v6

    add-int v6, v5, v1

    :goto_19
    int-to-char v1, v6

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object/from16 v41, v2

    goto :goto_1a

    :cond_1a
    move/from16 v40, v5

    const/16 v1, 0xc

    invoke-virtual {v2, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-int v5, v5

    mul-int/lit8 v6, v1, 0x46

    const v41, -0x88000

    and-int v42, v6, v41

    or-int v6, v6, v41

    add-int v42, v42, v6

    not-int v6, v1

    move-object/from16 v41, v2

    xor-int/lit16 v2, v6, -0x2001

    and-int/lit16 v6, v6, -0x2001

    or-int/2addr v2, v6

    xor-int v6, v2, v5

    and-int/2addr v2, v5

    or-int/2addr v2, v6

    not-int v2, v2

    xor-int/lit16 v6, v1, 0x2000

    move/from16 v43, v2

    and-int/lit16 v2, v1, 0x2000

    or-int/2addr v2, v6

    xor-int v6, v2, v5

    and-int/2addr v2, v5

    or-int/2addr v2, v6

    not-int v2, v2

    or-int v2, v43, v2

    mul-int/lit8 v2, v2, 0x45

    and-int v6, v42, v2

    or-int v2, v42, v2

    add-int/2addr v6, v2

    not-int v2, v1

    move/from16 v42, v1

    xor-int/lit16 v1, v2, 0x2000

    move/from16 v43, v1

    and-int/lit16 v1, v2, 0x2000

    or-int v1, v43, v1

    not-int v1, v1

    xor-int v43, v2, v5

    and-int/2addr v2, v5

    or-int v2, v43, v2

    not-int v2, v2

    xor-int v43, v1, v2

    and-int/2addr v1, v2

    or-int v1, v43, v1

    xor-int/lit16 v2, v5, 0x2000

    and-int/lit16 v5, v5, 0x2000

    or-int/2addr v2, v5

    not-int v2, v2

    or-int/2addr v1, v2

    mul-int/lit8 v1, v1, -0x45

    add-int/2addr v6, v1

    const/16 v1, -0x2001

    or-int v1, v1, v42

    not-int v1, v1

    mul-int/lit8 v1, v1, 0x45

    add-int/2addr v6, v1

    int-to-char v1, v6

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1a
    add-int/lit8 v5, v40, 0x1

    move/from16 v1, v39

    move-object/from16 v2, v41

    const/16 v33, 0x1a

    goto/16 :goto_18

    :cond_1b
    move-object/from16 v41, v2

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_f

    if-nez v10, :cond_1d

    move/from16 v2, v32

    :try_start_24
    new-array v4, v2, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v1, v4, v30

    aput-object v0, v4, v22

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v5, v1, v33

    int-to-byte v5, v5

    invoke-static {v2, v5, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    aget-byte v5, v1, v23

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v1, v1, v33

    int-to-byte v1, v1

    invoke-static {v5, v1, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v6, v22

    const-class v1, Ljava/lang/String;

    const/16 v30, 0x1

    aput-object v1, v6, v30

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_6

    move-object v10, v1

    :goto_1b
    move/from16 v39, v3

    move-object/from16 v40, v7

    move-object/from16 v5, v37

    goto/16 :goto_1c

    :catchall_6
    move-exception v0

    :try_start_25
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1c

    throw v1

    :cond_1c
    throw v0
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_f

    :cond_1d
    if-nez v11, :cond_1f

    .line 0
    sget v2, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    or-int/lit8 v4, v2, 0x55

    const/16 v30, 0x1

    shl-int/lit8 v4, v4, 0x1

    xor-int/lit8 v2, v2, 0x55

    sub-int/2addr v4, v2

    rem-int/lit16 v2, v4, 0x80

    sput v2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/4 v2, 0x2

    rem-int/2addr v4, v2

    .line 4000
    :try_start_26
    new-array v4, v2, [Ljava/lang/Object;

    aput-object v1, v4, v30

    aput-object v0, v4, v22

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v5, v1, v33

    int-to-byte v5, v5

    invoke-static {v2, v5, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    aget-byte v5, v1, v23

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v1, v1, v33

    int-to-byte v1, v1

    invoke-static {v5, v1, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v6, v22

    const-class v1, Ljava/lang/String;

    const/16 v30, 0x1

    aput-object v1, v6, v30

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_7

    move-object v11, v1

    goto :goto_1b

    :catchall_7
    move-exception v0

    :try_start_27
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1e

    throw v1

    :cond_1e
    throw v0
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_f

    :cond_1f
    if-nez v15, :cond_21

    const/4 v2, 0x2

    :try_start_28
    new-array v4, v2, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v1, v4, v30

    aput-object v0, v4, v22

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v5, v1, v33

    int-to-byte v5, v5

    invoke-static {v2, v5, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    aget-byte v5, v1, v23

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v1, v1, v33

    int-to-byte v1, v1

    invoke-static {v5, v1, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v6, v22

    const-class v1, Ljava/lang/String;

    const/16 v30, 0x1

    aput-object v1, v6, v30

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_8

    move-object v15, v1

    goto/16 :goto_1b

    :catchall_8
    move-exception v0

    :try_start_29
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_20

    throw v1

    :cond_20
    throw v0
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_f

    :cond_21
    const/4 v2, 0x2

    :try_start_2a
    new-array v4, v2, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v1, v4, v30

    aput-object v0, v4, v22

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v5, v1, v33

    int-to-byte v5, v5

    invoke-static {v2, v5, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    aget-byte v5, v1, v23

    int-to-byte v5, v5

    move-object/from16 v37, v1

    const/16 v33, 0x1a

    aget-byte v1, v37, v33

    int-to-byte v1, v1

    invoke-static {v5, v1, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v6, v22

    const-class v1, Ljava/lang/String;

    const/16 v30, 0x1

    aput-object v1, v6, v30

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_e

    :try_start_2b
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v4, 0x72

    aget-byte v4, v37, v4

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v5, v37, v33

    int-to-byte v5, v5

    const/16 v6, 0x334

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_c

    move/from16 v39, v3

    const/4 v5, 0x1

    :try_start_2c
    new-array v3, v5, [Ljava/lang/Class;

    aget-byte v5, v37, v23
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_b

    int-to-byte v5, v5

    move-object/from16 v40, v7

    const/16 v33, 0x1a

    :try_start_2d
    aget-byte v7, v37, v33

    int-to-byte v7, v7

    invoke-static {v5, v7, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v3, v22

    invoke-virtual {v4, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_a

    const/16 v3, 0x72

    :try_start_2e
    aget-byte v3, v37, v3

    int-to-byte v3, v3

    const/16 v33, 0x1a

    aget-byte v4, v37, v33

    int-to-byte v4, v4

    invoke-static {v3, v4, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aget-byte v4, v37, v29

    int-to-byte v4, v4

    aget-byte v5, v37, v18

    int-to-byte v5, v5

    xor-int/lit16 v6, v5, 0x309

    and-int/lit16 v7, v5, 0x309

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_9

    move-object v5, v1

    :goto_1c
    move/from16 v3, v35

    move-object/from16 v1, v36

    move-object/from16 v4, v38

    move/from16 v6, v39

    move-object/from16 v7, v40

    move-object/from16 v2, v41

    const/16 v32, 0x2

    const/16 v33, 0x1a

    goto/16 :goto_15

    :catchall_9
    move-exception v0

    :try_start_2f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_22

    throw v2

    :cond_22
    throw v0

    :catchall_a
    move-exception v0

    goto :goto_1e

    :catchall_b
    move-exception v0

    goto :goto_1d

    :catchall_c
    move-exception v0

    move/from16 v39, v3

    :goto_1d
    move-object/from16 v40, v7

    :goto_1e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_23

    throw v2

    :cond_23
    throw v0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_d
    .catchall {:try_start_2f .. :try_end_2f} :catchall_52

    :catch_d
    move-exception v0

    :try_start_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v4, v3, v29

    int-to-byte v4, v4

    const/16 v5, 0x7e

    aget-byte v5, v3, v5

    int-to-byte v5, v5

    const/16 v6, 0x319

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-byte v2, v3, v25

    int-to-byte v2, v2

    aget-byte v4, v3, v17

    int-to-byte v4, v4

    const/16 v5, 0x356

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_52

    const/4 v2, 0x2

    :try_start_31
    new-array v4, v2, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v0, v4, v30

    aput-object v1, v4, v22

    aget-byte v0, v3, v31

    int-to-byte v0, v0

    const/16 v33, 0x1a

    aget-byte v1, v3, v33

    int-to-byte v1, v1

    invoke-static {v0, v1, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x2

    new-array v1, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v1, v22

    const-class v2, Ljava/lang/Throwable;

    const/16 v30, 0x1

    aput-object v2, v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_d

    :catchall_d
    move-exception v0

    :try_start_32
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_24

    throw v1

    :cond_24
    throw v0

    :catchall_e
    move-exception v0

    move/from16 v39, v3

    move-object/from16 v40, v7

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_25

    throw v1

    :cond_25
    throw v0

    :catchall_f
    move-exception v0

    move/from16 v39, v3

    goto :goto_1f

    :cond_26
    move-object/from16 v38, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    const/16 v34, 0x0

    .line 0
    invoke-virtual/range {v34 .. v34}, Ljava/lang/Object;->hashCode()I

    throw v34

    :cond_27
    move-object/from16 v37, v5

    goto :goto_20

    :catchall_10
    move-exception v0

    move-object/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    .line 4000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_28

    throw v1

    :cond_28
    throw v0

    :catchall_11
    move-exception v0

    move-object/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v39, v6

    :goto_1f
    move-object/from16 v40, v7

    goto/16 :goto_4b

    :cond_29
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v37, 0x0

    :goto_20
    move-object/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v1, 0x1aa

    aget-byte v1, v0, v1

    int-to-byte v1, v1

    const/16 v2, 0x2b6

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v3, 0x315

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/appsflyer/internal/AFa1hSDK;
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_52

    :try_start_33
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    const-class v4, Ljava/lang/Class;

    aget-byte v5, v0, v21

    int-to-byte v5, v5

    aget-byte v6, v0, v19

    int-to-byte v6, v6

    const/16 v7, 0x2e5

    int-to-short v7, v7

    invoke-static {v5, v6, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v7, v22

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_50

    :try_start_34
    aget-byte v3, v0, v23

    int-to-byte v3, v3

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    const/16 v5, 0x2db

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v4, 0x38

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    aget-byte v5, v0, v19

    int-to-byte v5, v5

    xor-int/lit16 v6, v5, 0x2c0

    and-int/lit16 v7, v5, 0x2c0

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_4f

    :try_start_35
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v4, v0, v25

    int-to-byte v4, v4

    xor-int/lit8 v5, v4, 0x56

    and-int/lit8 v6, v4, 0x56

    or-int/2addr v5, v6

    int-to-byte v5, v5

    const/16 v6, 0x2ca

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_52

    const/4 v4, 0x5

    :try_start_36
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_4e

    :try_start_37
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_52

    const/16 v2, 0x1c8c

    :try_start_38
    new-array v2, v2, [B

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_4c

    .line 0
    sget v4, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 v4, v4, 0x21

    rem-int/lit16 v5, v4, 0x80

    sput v5, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v4, v4, 0x2

    .line 4000
    :try_start_39
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v4, 0x308

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v5, v0, v33

    int-to-byte v5, v5

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x1

    new-array v7, v5, [Ljava/lang/Class;

    aget-byte v5, v0, v31

    int-to-byte v5, v5

    move-object/from16 v28, v2

    const/16 v33, 0x1a

    aget-byte v2, v0, v33
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_4a

    int-to-byte v2, v2

    move-object/from16 v41, v8

    const/16 v8, 0x2b0

    int-to-short v8, v8

    :try_start_3a
    invoke-static {v5, v2, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v7, v22

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_49

    :try_start_3b
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    aget-byte v2, v0, v16

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    const/16 v5, 0x29e

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x1

    new-array v7, v4, [Ljava/lang/Class;

    aget-byte v4, v0, v31
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_48

    int-to-byte v4, v4

    move-object/from16 v42, v9

    const/16 v33, 0x1a

    :try_start_3c
    aget-byte v9, v0, v33

    int-to-byte v9, v9

    invoke-static {v4, v9, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v7, v22

    invoke-virtual {v2, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_47

    .line 0
    sget v2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v2, v2, 0x9

    rem-int/lit16 v4, v2, 0x80

    sput v4, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v2, v2, 0x2

    .line 4000
    :try_start_3d
    filled-new-array/range {v28 .. v28}, [Ljava/lang/Object;

    move-result-object v2

    aget-byte v4, v0, v16

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    invoke-static {v4, v7, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v7, 0x31

    aget-byte v7, v0, v7
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_46

    int-to-byte v7, v7

    const/16 v24, 0x2e

    :try_start_3e
    aget-byte v8, v0, v24
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_45

    int-to-byte v8, v8

    const/16 v9, 0x288

    int-to-short v9, v9

    :try_start_3f
    invoke-static {v7, v8, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Class;

    aput-object v36, v9, v22

    invoke-virtual {v4, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_46

    :try_start_40
    aget-byte v2, v0, v16

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aget-byte v4, v0, v29

    int-to-byte v4, v4

    aget-byte v0, v0, v18

    int-to-byte v0, v0

    xor-int/lit16 v5, v0, 0x309

    and-int/lit16 v7, v0, 0x309

    or-int/2addr v5, v7

    int-to-short v5, v5

    invoke-static {v4, v0, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_44

    const/16 v0, 0x14

    const/16 v1, 0x1c5a

    move v2, v1

    move v1, v0

    move v0, v2

    move-object v7, v10

    move-object/from16 v2, v28

    move-object/from16 v5, v41

    const/4 v4, 0x0

    :goto_21
    const/4 v8, 0x1

    int-to-long v9, v8

    .line 5000
    :try_start_41
    array-length v8, v2
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_43

    move-object/from16 v28, v7

    move/from16 v7, v22

    :goto_22
    if-ge v7, v8, :cond_2a

    move/from16 v43, v7

    :try_start_42
    aget-byte v7, v2, v43
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_12

    move/from16 v44, v8

    int-to-long v7, v7

    shl-long v45, v9, v20

    add-long v7, v7, v45

    shl-long v45, v9, v29

    add-long v7, v7, v45

    sub-long v9, v7, v9

    add-int/lit8 v7, v43, 0x34

    xor-int/lit8 v8, v7, -0x33

    and-int/lit8 v7, v7, -0x33

    const/16 v30, 0x1

    shl-int/lit8 v7, v7, 0x1

    add-int/2addr v7, v8

    move/from16 v8, v44

    goto :goto_22

    :catchall_12
    move-exception v0

    move-object v1, v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    goto/16 :goto_49

    :cond_2a
    add-int/lit8 v7, v1, 0x56

    add-int/lit16 v8, v1, 0x1c77

    .line 4000
    :try_start_43
    aget-byte v8, v2, v8

    add-int/lit8 v8, v8, -0x62

    int-to-byte v8, v8

    aput-byte v8, v2, v7

    array-length v7, v2

    neg-int v8, v1

    move/from16 v43, v1

    move-object/from16 v44, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_43

    long-to-int v1, v1

    mul-int/lit16 v2, v8, -0xa7

    move/from16 v45, v2

    mul-int/lit16 v2, v7, -0xa7

    or-int v46, v45, v2

    const/16 v30, 0x1

    shl-int/lit8 v46, v46, 0x1

    xor-int v2, v45, v2

    sub-int v46, v46, v2

    not-int v2, v8

    move/from16 v45, v2

    not-int v2, v7

    xor-int v47, v45, v2

    and-int v45, v45, v2

    move/from16 v48, v2

    or-int v2, v47, v45

    not-int v2, v2

    xor-int v45, v48, v1

    and-int v47, v48, v1

    move/from16 v48, v2

    or-int v2, v45, v47

    not-int v2, v2

    xor-int v45, v48, v2

    and-int v2, v48, v2

    or-int v2, v45, v2

    mul-int/lit16 v2, v2, 0x150

    and-int v45, v46, v2

    or-int v2, v46, v2

    add-int v45, v45, v2

    or-int v2, v8, v7

    not-int v2, v2

    move/from16 v46, v2

    or-int v2, v8, v1

    not-int v2, v2

    xor-int v47, v46, v2

    and-int v2, v46, v2

    or-int v2, v47, v2

    mul-int/lit16 v2, v2, -0xa8

    neg-int v2, v2

    neg-int v2, v2

    and-int v46, v45, v2

    or-int v2, v45, v2

    add-int v46, v46, v2

    not-int v2, v7

    not-int v1, v1

    or-int/2addr v1, v8

    not-int v1, v1

    xor-int v7, v2, v1

    and-int/2addr v1, v2

    or-int/2addr v1, v7

    mul-int/lit16 v1, v1, 0xa8

    and-int v2, v46, v1

    or-int v1, v46, v1

    add-int/2addr v2, v1

    move/from16 v1, v17

    :try_start_44
    new-array v7, v1, [Ljava/lang/Object;
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_42

    :try_start_45
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v32, 0x2

    aput-object v1, v7, v32

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v30, 0x1

    aput-object v1, v7, v30

    aput-object v44, v7, v22

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v2, 0xe4

    aget-byte v2, v1, v2

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v8, v1, v33

    int-to-byte v8, v8

    move-object/from16 v44, v1

    const/16 v1, 0x280

    int-to-short v1, v1

    invoke-static {v2, v8, v1}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_41

    const/4 v2, 0x3

    :try_start_46
    new-array v8, v2, [Ljava/lang/Class;
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_40

    :try_start_47
    aput-object v36, v8, v22

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x1

    aput-object v2, v8, v30

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v2, v8, v32

    invoke-virtual {v1, v8}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_41

    :try_start_48
    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_3f

    if-nez v2, :cond_2c

    :try_start_49
    sput-wide v9, Lcom/appsflyer/internal/AFa1hSDK;->force:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    const/16 v2, 0x30

    shr-long/2addr v7, v2

    const-wide v45, 0x2f92266f62980b64L    # 1.5307387042288393E-79

    add-long v7, v7, v45

    xor-long/2addr v7, v9

    long-to-int v2, v7

    sget-wide v7, Lcom/appsflyer/internal/AFa1hSDK;->force:J

    invoke-static {}, Landroid/view/ViewConfiguration;->getGlobalActionKeyTimeout()J

    move-result-wide v9

    const/16 v45, 0x20

    shr-long v9, v9, v45

    const-wide v45, -0x2f92266f449a2a03L    # -2.765102556299299E79

    sub-long v45, v45, v9

    xor-long v7, v7, v45

    long-to-int v7, v7

    sget-wide v8, Lcom/appsflyer/internal/AFa1hSDK;->force:J

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v45

    const/16 v10, 0x30

    shr-long v45, v45, v10

    const-wide v47, -0x2f92266f449a2a06L    # -2.765102556299298E79

    add-long v45, v45, v47

    xor-long v8, v8, v45

    long-to-int v8, v8

    new-array v8, v8, [I

    sget-wide v9, Lcom/appsflyer/internal/AFa1hSDK;->force:J

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v45

    const/16 v47, 0x30

    shr-long v45, v45, v47

    const-wide v47, -0x2f92266f449a2a08L    # -2.7651025562992973E79

    sub-long v47, v47, v45

    xor-long v9, v9, v47

    long-to-int v9, v9

    sget-wide v45, Lcom/appsflyer/internal/AFa1hSDK;->v:J

    move-object/from16 v47, v1

    move/from16 v10, v22

    invoke-static {v10, v10}, Landroid/view/View;->getDefaultSize(II)I

    move-result v1

    neg-int v1, v1

    move v10, v7

    move-object/from16 v48, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    long-to-int v7, v7

    mul-int/lit16 v8, v1, -0x13d

    add-int/lit16 v8, v8, 0x27e0

    move/from16 v49, v8

    not-int v8, v1

    xor-int/lit8 v50, v8, -0x21

    and-int/lit8 v8, v8, -0x21

    or-int v8, v50, v8

    or-int/2addr v8, v7

    not-int v8, v8

    move/from16 v50, v8

    not-int v8, v7

    or-int/2addr v8, v1

    xor-int/lit8 v51, v8, 0x20

    and-int/lit8 v8, v8, 0x20

    or-int v8, v51, v8

    not-int v8, v8

    xor-int v51, v50, v8

    and-int v8, v50, v8

    or-int v8, v51, v8

    mul-int/lit16 v8, v8, -0x13e

    add-int v8, v49, v8

    const/16 v49, -0x21

    xor-int v50, v49, v1

    and-int v49, v49, v1

    move/from16 v51, v7

    or-int v7, v50, v49

    not-int v7, v7

    move/from16 v49, v7

    or-int v7, v1, v51

    not-int v7, v7

    xor-int v50, v49, v7

    and-int v7, v49, v7

    or-int v7, v50, v7

    mul-int/lit16 v7, v7, -0x13e

    add-int/2addr v8, v7

    not-int v1, v1

    xor-int v7, v1, v51

    and-int v1, v1, v51

    or-int/2addr v1, v7

    not-int v1, v1

    const/16 v7, -0x21

    xor-int v49, v7, v1

    and-int/2addr v1, v7

    or-int v1, v49, v1

    mul-int/lit16 v1, v1, 0x13e

    neg-int v1, v1

    neg-int v1, v1

    and-int v7, v8, v1

    or-int/2addr v1, v8

    add-int/2addr v7, v1

    int-to-byte v1, v7

    ushr-long v7, v45, v1

    long-to-int v1, v7

    and-int v7, v1, v2

    not-int v7, v7

    or-int/2addr v1, v2

    and-int/2addr v1, v7

    aput v1, v48, v9

    sget-wide v7, Lcom/appsflyer/internal/AFa1hSDK;->force:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v45

    const/16 v1, 0x3c

    shr-long v45, v45, v1

    const-wide v49, -0x2f92266f449a2a07L    # -2.7651025562992976E79

    add-long v45, v45, v49

    xor-long v7, v7, v45

    long-to-int v1, v7

    sget-wide v7, Lcom/appsflyer/internal/AFa1hSDK;->v:J

    long-to-int v7, v7

    not-int v8, v2

    and-int/2addr v8, v7

    not-int v7, v7

    and-int/2addr v2, v7

    or-int/2addr v2, v8

    aput v2, v48, v1

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->afWarnLog:I

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->afErrorLogForExcManagerOnly:[B

    sget v7, Lcom/appsflyer/internal/AFa1hSDK;->afVerboseLog:I
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_16

    move/from16 v8, v20

    :try_start_4a
    new-array v9, v8, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_14

    const/16 v26, 0x5

    :try_start_4b
    aput-object v7, v9, v26
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_13

    :try_start_4c
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v9, v19

    const/16 v17, 0x3

    aput-object v2, v9, v17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v32, 0x2

    aput-object v1, v9, v32

    const/16 v30, 0x1

    aput-object v48, v9, v30

    const/16 v22, 0x0

    aput-object v47, v9, v22

    const/16 v1, 0x4a

    aget-byte v1, v44, v1

    int-to-byte v1, v1

    aget-byte v2, v44, v18

    int-to-byte v2, v2

    const/16 v7, 0x265

    int-to-short v7, v7

    invoke-static {v1, v2, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v8, 0x6

    new-array v2, v8, [Ljava/lang/Class;

    aget-byte v7, v44, v31

    int-to-byte v7, v7

    const/16 v33, 0x1a

    aget-byte v10, v44, v33

    int-to-byte v10, v10

    const/16 v8, 0x2b0

    int-to-short v8, v8

    invoke-static {v7, v10, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/16 v22, 0x0

    aput-object v7, v2, v22

    const-class v7, [I

    const/16 v30, 0x1

    aput-object v7, v2, v30

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v7, v2, v32

    const/16 v17, 0x3

    aput-object v36, v2, v17

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v19

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_14

    const/16 v26, 0x5

    :try_start_4d
    aput-object v7, v2, v26

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_13

    move-object/from16 v45, v11

    move-object/from16 v46, v12

    goto/16 :goto_27

    :catchall_13
    move-exception v0

    goto :goto_23

    :catchall_14
    move-exception v0

    const/16 v26, 0x5

    :goto_23
    :try_start_4e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_2b

    throw v1

    :cond_2b
    throw v0
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_15

    :catchall_15
    move-exception v0

    goto :goto_24

    :catchall_16
    move-exception v0

    const/16 v26, 0x5

    :goto_24
    move-object v1, v0

    move-object/from16 v46, v12

    :goto_25
    move/from16 v44, v13

    move/from16 v50, v14

    :goto_26
    const/16 v17, 0x3

    const/16 v24, 0x2e

    goto/16 :goto_49

    :cond_2c
    move-object/from16 v47, v1

    const/16 v26, 0x5

    :try_start_4f
    sput-wide v9, Lcom/appsflyer/internal/AFa1hSDK;->afDebugLog:J

    invoke-static {}, Landroid/view/ViewConfiguration;->getZoomControlsTimeout()J

    move-result-wide v7

    const/16 v1, 0x20

    shr-long/2addr v7, v1

    const-wide v45, 0x791fb5156f022122L    # 2.7444550020748604E275

    sub-long v45, v45, v7

    xor-long v7, v9, v45

    long-to-int v1, v7

    sget-wide v7, Lcom/appsflyer/internal/AFa1hSDK;->afDebugLog:J

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v9
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_3e

    const/16 v45, 0x30

    shr-long v9, v9, v45

    const-wide v45, -0x791fb51537dd1116L

    sub-long v45, v45, v9

    xor-long v7, v7, v45

    long-to-int v7, v7

    const/4 v8, 0x3

    :try_start_50
    new-array v9, v8, [Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_3d

    :try_start_51
    invoke-static {v7}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v7

    const/16 v32, 0x2

    aput-object v7, v9, v32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v30, 0x1

    aput-object v1, v9, v30

    const/16 v22, 0x0

    aput-object v47, v9, v22

    const/16 v1, 0x1ff

    aget-byte v1, v44, v1

    int-to-byte v1, v1

    aget-byte v7, v44, v18

    int-to-byte v7, v7

    const/16 v8, 0x247

    int-to-short v8, v8

    invoke-static {v1, v7, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    sget-object v7, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;

    check-cast v7, Ljava/lang/ClassLoader;

    const/4 v8, 0x1

    invoke-static {v1, v8, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const/16 v7, 0xc

    aget-byte v7, v44, v7

    int-to-byte v7, v7

    const/16 v8, 0x55

    aget-byte v8, v44, v8

    int-to-byte v8, v8

    const/16 v10, 0x227

    int-to-short v10, v10

    invoke-static {v7, v8, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7
    :try_end_51
    .catchall {:try_start_51 .. :try_end_51} :catchall_3c

    const/4 v8, 0x3

    :try_start_52
    new-array v10, v8, [Ljava/lang/Class;
    :try_end_52
    .catchall {:try_start_52 .. :try_end_52} :catchall_3d

    :try_start_53
    aget-byte v8, v44, v31

    int-to-byte v8, v8

    move-object/from16 v45, v11

    const/16 v33, 0x1a

    aget-byte v11, v44, v33
    :try_end_53
    .catchall {:try_start_53 .. :try_end_53} :catchall_3c

    int-to-byte v11, v11

    move-object/from16 v46, v12

    const/16 v12, 0x2b0

    int-to-short v12, v12

    :try_start_54
    invoke-static {v8, v11, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const/16 v22, 0x0

    aput-object v8, v10, v22

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x1

    aput-object v8, v10, v30

    sget-object v8, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v8, v10, v32

    invoke-virtual {v1, v7, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_54
    .catchall {:try_start_54 .. :try_end_54} :catchall_3b

    :goto_27
    :try_start_55
    aget-byte v2, v44, v31

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v7, v44, v33

    int-to-byte v7, v7

    const/16 v8, 0x2b0

    int-to-short v8, v8

    invoke-static {v2, v7, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v7, 0x37

    aget-byte v9, v44, v7

    int-to-byte v9, v9

    aget-byte v10, v44, v29

    int-to-byte v10, v10

    const/16 v11, 0x219

    int-to-short v11, v11

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v10, v11, v22

    invoke-virtual {v2, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v9, 0x16

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_55
    .catchall {:try_start_55 .. :try_end_55} :catchall_3a

    if-eqz v27, :cond_3d

    :try_start_56
    sget-object v9, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;
    :try_end_56
    .catchall {:try_start_56 .. :try_end_56} :catchall_25

    if-nez v9, :cond_2d

    .line 0
    sget v10, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    or-int/lit8 v11, v10, 0x7d

    const/16 v30, 0x1

    shl-int/lit8 v11, v11, 0x1

    xor-int/lit8 v10, v10, 0x7d

    sub-int/2addr v11, v10

    rem-int/lit16 v10, v11, 0x80

    sput v10, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v11, v11, 0x2

    move-object/from16 v10, v28

    goto :goto_28

    :cond_2d
    move-object/from16 v10, v45

    :goto_28
    if-nez v9, :cond_2f

    sget v9, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    xor-int/lit8 v11, v9, 0x55

    and-int/lit8 v9, v9, 0x55

    const/16 v30, 0x1

    shl-int/lit8 v9, v9, 0x1

    add-int/2addr v11, v9

    rem-int/lit16 v9, v11, 0x80

    sput v9, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v11, v11, 0x2

    if-nez v11, :cond_2e

    const/16 v9, 0x57

    const/16 v22, 0x0

    :try_start_57
    div-int/lit8 v9, v9, 0x0
    :try_end_57
    .catchall {:try_start_57 .. :try_end_57} :catchall_17

    goto :goto_29

    :catchall_17
    move-exception v0

    move-object v1, v0

    goto/16 :goto_25

    :cond_2e
    :goto_29
    move-object v9, v15

    goto :goto_2a

    :cond_2f
    move-object/from16 v9, v37

    .line 6000
    :goto_2a
    :try_start_58
    aget-byte v11, v44, v31

    int-to-byte v11, v11

    const/16 v33, 0x1a

    aget-byte v12, v44, v33

    int-to-byte v12, v12

    invoke-static {v11, v12, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    aget-byte v12, v44, v7

    int-to-byte v12, v12

    const/16 v24, 0x2e

    const/16 v47, 0x12

    aget-byte v2, v44, v24

    int-to-byte v2, v2

    move/from16 v48, v7

    const/16 v7, 0x216

    int-to-short v7, v7

    invoke-static {v12, v2, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x3

    new-array v12, v7, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v36, v12, v22

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x1

    aput-object v7, v12, v30

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v7, v12, v32

    invoke-virtual {v11, v2, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v7, 0x72

    aget-byte v7, v44, v7

    int-to-byte v7, v7

    const/16 v33, 0x1a

    aget-byte v11, v44, v33

    int-to-byte v11, v11

    const/16 v12, 0x334

    int-to-short v12, v12

    invoke-static {v7, v11, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7
    :try_end_58
    .catchall {:try_start_58 .. :try_end_58} :catchall_25

    const/4 v11, 0x1

    :try_start_59
    new-array v12, v11, [Ljava/lang/Class;

    aget-byte v11, v44, v23

    int-to-byte v11, v11

    move-object/from16 v49, v15

    const/16 v33, 0x1a

    aget-byte v15, v44, v33

    int-to-byte v15, v15

    invoke-static {v11, v15, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    const/16 v22, 0x0

    aput-object v11, v12, v22

    invoke-virtual {v7, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v11

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_59} :catch_f
    .catchall {:try_start_59 .. :try_end_59} :catchall_1f

    if-eqz v35, :cond_31

    .line 0
    sget v12, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    and-int/lit8 v15, v12, 0x7b

    or-int/lit8 v12, v12, 0x7b

    add-int/2addr v15, v12

    rem-int/lit16 v12, v15, 0x80

    sput v12, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v15, v15, 0x2

    .line 6000
    :try_start_5a
    aget-byte v12, v44, v23

    int-to-byte v12, v12

    const/16 v33, 0x1a

    aget-byte v15, v44, v33

    int-to-byte v15, v15

    invoke-static {v12, v15, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aget-byte v15, v44, v21
    :try_end_5a
    .catchall {:try_start_5a .. :try_end_5a} :catchall_19

    int-to-byte v15, v15

    move/from16 v50, v14

    :try_start_5b
    aget-byte v14, v44, v29

    int-to-byte v14, v14

    move-object/from16 v51, v4

    const/16 v4, 0x213

    int-to-short v4, v4

    invoke-static {v15, v14, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v12, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v10, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_5b
    .catchall {:try_start_5b .. :try_end_5b} :catchall_18

    goto :goto_2c

    :catchall_18
    move-exception v0

    goto :goto_2b

    :catchall_19
    move-exception v0

    move/from16 v50, v14

    :goto_2b
    :try_start_5c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_30

    throw v1

    :cond_30
    throw v0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5c} :catch_e
    .catchall {:try_start_5c .. :try_end_5c} :catchall_21

    :catch_e
    move-exception v0

    goto/16 :goto_2f

    :cond_31
    move-object/from16 v51, v4

    move/from16 v50, v14

    :goto_2c
    const/16 v4, 0x400

    :try_start_5d
    new-array v12, v4, [B

    aget-byte v14, v44, v29

    int-to-byte v14, v14

    aget-byte v15, v44, v25

    int-to-byte v15, v15

    xor-int/lit16 v4, v15, 0x205

    move/from16 v44, v4

    and-int/lit16 v4, v15, 0x205

    or-int v4, v44, v4

    int-to-short v4, v4

    invoke-static {v14, v15, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x3

    new-array v15, v14, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v36, v15, v22

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x1

    aput-object v14, v15, v30

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v14, v15, v32

    invoke-virtual {v7, v4, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    :goto_2d
    if-lez v0, :cond_32

    const/16 v22, 0x0

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x400

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    move-result v44

    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v12, v14, v15}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v2, v1, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_32

    const/16 v22, 0x0

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v53, v1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v12, v15, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v11, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    neg-int v1, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    long-to-int v14, v14

    mul-int/lit16 v15, v1, -0xd1

    move-object/from16 v54, v2

    mul-int/lit16 v2, v0, -0xd1

    add-int/2addr v15, v2

    not-int v2, v1

    move/from16 v44, v2

    not-int v2, v0

    xor-int v55, v44, v2

    and-int v56, v44, v2

    move/from16 v57, v2

    or-int v2, v55, v56

    not-int v2, v2

    mul-int/lit16 v2, v2, 0xd2

    add-int/2addr v15, v2

    not-int v2, v0

    move/from16 v55, v2

    not-int v2, v14

    xor-int v56, v55, v2

    and-int v2, v55, v2

    or-int v2, v56, v2

    not-int v2, v2

    move/from16 v55, v2

    not-int v2, v1

    or-int/2addr v2, v14

    not-int v2, v2

    xor-int v56, v55, v2

    and-int v2, v55, v2

    or-int v2, v56, v2

    mul-int/lit16 v2, v2, 0xd2

    neg-int v2, v2

    neg-int v2, v2

    and-int v55, v15, v2

    or-int/2addr v2, v15

    add-int v55, v55, v2

    not-int v2, v14

    xor-int v15, v44, v2

    and-int v2, v44, v2

    or-int/2addr v2, v15

    or-int/2addr v0, v2

    not-int v0, v0

    xor-int v2, v57, v1

    and-int v1, v57, v1

    or-int/2addr v1, v2

    or-int/2addr v1, v14

    not-int v1, v1

    xor-int v2, v0, v1

    and-int/2addr v0, v1

    or-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0xd2

    and-int v1, v55, v0

    or-int v0, v55, v0

    add-int/2addr v0, v1

    move-object/from16 v1, v53

    move-object/from16 v2, v54

    goto/16 :goto_2d

    :cond_32
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v1, v0, v29

    int-to-byte v1, v1

    aget-byte v2, v0, v19

    int-to-byte v2, v2

    const/16 v4, 0x201

    int-to-short v4, v4

    invoke-static {v1, v2, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v7, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v11, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/16 v2, 0x48

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    xor-int/lit16 v12, v4, 0x1f0

    and-int/lit16 v14, v4, 0x1f0

    or-int/2addr v12, v14

    int-to-short v12, v12

    invoke-static {v2, v4, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aget-byte v4, v0, v48

    int-to-byte v4, v4

    aget-byte v12, v0, v29

    int-to-byte v12, v12

    const/16 v14, 0x1e8

    int-to-short v14, v14

    invoke-static {v4, v12, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x0

    new-array v14, v12, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v12, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    aget-byte v1, v0, v29

    int-to-byte v1, v1

    aget-byte v2, v0, v18

    int-to-byte v2, v2

    xor-int/lit16 v4, v2, 0x309

    and-int/lit16 v12, v2, 0x309

    or-int/2addr v4, v12

    int-to-short v4, v4

    invoke-static {v1, v2, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v7, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v11, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    aget-byte v1, v0, v18

    int-to-byte v1, v1

    aget-byte v2, v0, v47

    int-to-byte v2, v2

    const/16 v4, 0x1e5

    int-to-short v4, v4

    invoke-static {v1, v2, v4}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/16 v2, 0x38

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    aget-byte v4, v0, v23

    int-to-byte v4, v4

    const/16 v7, 0x1d1

    int-to-short v7, v7

    invoke-static {v2, v4, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x3

    new-array v4, v7, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v7, v4, v22

    const-class v7, Ljava/lang/String;

    const/16 v30, 0x1

    aput-object v7, v4, v30

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v7, v4, v32

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_5d
    .catchall {:try_start_5d .. :try_end_5d} :catchall_21

    :try_start_5e
    aget-byte v2, v0, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v4, 0xc

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    aget-byte v7, v0, v19

    int-to-byte v7, v7

    const/16 v11, 0x1cb

    int-to-short v11, v11

    invoke-static {v4, v7, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v2, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_5e
    .catchall {:try_start_5e .. :try_end_5e} :catchall_1e

    .line 0
    sget v4, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v4, v4, 0x49

    rem-int/lit16 v7, v4, 0x80

    sput v7, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v4, v4, 0x2

    .line 6000
    :try_start_5f
    aget-byte v4, v0, v23

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    invoke-static {v4, v7, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v7, 0xc

    aget-byte v7, v0, v7

    int-to-byte v7, v7

    aget-byte v12, v0, v19

    int-to-byte v12, v12

    invoke-static {v7, v12, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    const/4 v14, 0x0

    invoke-virtual {v4, v7, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v9, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_5f
    .catchall {:try_start_5f .. :try_end_5f} :catchall_1d

    const/16 v22, 0x0

    :try_start_60
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v2, v4, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v14, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_60
    .catchall {:try_start_60 .. :try_end_60} :catchall_21

    const/16 v32, 0x2

    .line 0
    rem-int v2, v32, v32

    .line 6000
    :try_start_61
    aget-byte v2, v0, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v24, 0x2e

    aget-byte v4, v0, v24

    int-to-byte v4, v4

    aget-byte v7, v0, v47

    int-to-byte v7, v7

    const/16 v11, 0x1bd

    int-to-short v11, v11

    invoke-static {v4, v7, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v2, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_61
    .catchall {:try_start_61 .. :try_end_61} :catchall_1c

    :try_start_62
    aget-byte v2, v0, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v24, 0x2e

    aget-byte v4, v0, v24

    int-to-byte v4, v4

    aget-byte v7, v0, v47

    int-to-byte v7, v7

    invoke-static {v4, v7, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v2, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v9, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_62
    .catchall {:try_start_62 .. :try_end_62} :catchall_1b

    :try_start_63
    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;
    :try_end_63
    .catchall {:try_start_63 .. :try_end_63} :catchall_24

    if-nez v2, :cond_35

    .line 0
    sget v2, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 v2, v2, 0x69

    rem-int/lit16 v4, v2, 0x80

    sput v4, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_34

    .line 6000
    :try_start_64
    const-class v2, Lcom/appsflyer/internal/AFa1hSDK;
    :try_end_64
    .catchall {:try_start_64 .. :try_end_64} :catchall_24

    :try_start_65
    const-class v4, Ljava/lang/Class;

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    aget-byte v0, v0, v19

    int-to-byte v0, v0

    xor-int/lit16 v9, v0, 0x1a8

    and-int/lit16 v10, v0, 0x1a8

    or-int/2addr v9, v10

    int-to-short v9, v9

    invoke-static {v7, v0, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v4, v0, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_65
    .catchall {:try_start_65 .. :try_end_65} :catchall_1a

    :try_start_66
    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;

    goto :goto_2e

    :catchall_1a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_33

    throw v1

    :cond_33
    throw v0

    :cond_34
    const/16 v34, 0x0

    .line 0
    throw v34

    :cond_35
    :goto_2e
    move/from16 v54, v6

    move/from16 v52, v8

    move/from16 v44, v13

    move-object v8, v5

    goto/16 :goto_35

    :catchall_1b
    move-exception v0

    .line 6000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_36

    throw v1

    :cond_36
    throw v0

    :catchall_1c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_37

    throw v1

    :cond_37
    throw v0
    :try_end_66
    .catchall {:try_start_66 .. :try_end_66} :catchall_24

    :catchall_1d
    move-exception v0

    :try_start_67
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_38

    throw v1

    :cond_38
    throw v0

    :catchall_1e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_39

    throw v1

    :cond_39
    throw v0

    :catchall_1f
    move-exception v0

    move/from16 v50, v14

    goto :goto_30

    :catch_f
    move-exception v0

    move/from16 v50, v14

    :goto_2f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v4, v2, v29

    int-to-byte v4, v4

    const/16 v5, 0x7e

    aget-byte v5, v2, v5

    int-to-byte v5, v5

    const/16 v6, 0x209

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-byte v4, v2, v25

    int-to-byte v4, v4

    const/16 v17, 0x3

    aget-byte v5, v2, v17

    int-to-byte v5, v5

    const/16 v6, 0x356

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_67
    .catchall {:try_start_67 .. :try_end_67} :catchall_21

    const/4 v5, 0x2

    :try_start_68
    new-array v4, v5, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v0, v4, v30

    const/16 v22, 0x0

    aput-object v1, v4, v22

    aget-byte v0, v2, v31

    int-to-byte v0, v0

    const/16 v33, 0x1a

    aget-byte v1, v2, v33

    int-to-byte v1, v1

    invoke-static {v0, v1, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x2

    new-array v1, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v2, v1, v22

    const-class v2, Ljava/lang/Throwable;

    const/16 v30, 0x1

    aput-object v2, v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_68
    .catchall {:try_start_68 .. :try_end_68} :catchall_20

    :catchall_20
    move-exception v0

    :try_start_69
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3a

    throw v1

    :cond_3a
    throw v0
    :try_end_69
    .catchall {:try_start_69 .. :try_end_69} :catchall_21

    :catchall_21
    move-exception v0

    :goto_30
    :try_start_6a
    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v1, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v24, 0x2e

    aget-byte v4, v1, v24

    int-to-byte v4, v4

    aget-byte v5, v1, v47

    int-to-byte v5, v5

    const/16 v6, 0x1bd

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v2, v4, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_6a
    .catchall {:try_start_6a .. :try_end_6a} :catchall_23

    :try_start_6b
    aget-byte v2, v1, v23

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v1, v33

    int-to-byte v4, v4

    invoke-static {v2, v4, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v24, 0x2e

    aget-byte v4, v1, v24

    int-to-byte v4, v4

    aget-byte v1, v1, v47

    int-to-byte v1, v1

    invoke-static {v4, v1, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-virtual {v2, v1, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v9, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_6b
    .catchall {:try_start_6b .. :try_end_6b} :catchall_22

    :try_start_6c
    throw v0

    :catchall_22
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3b

    throw v1

    :cond_3b
    throw v0

    :catchall_23
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3c

    throw v1

    :cond_3c
    throw v0
    :try_end_6c
    .catchall {:try_start_6c .. :try_end_6c} :catchall_24

    :catchall_24
    move-exception v0

    goto :goto_31

    :catchall_25
    move-exception v0

    move/from16 v50, v14

    :goto_31
    move-object v1, v0

    move/from16 v44, v13

    goto/16 :goto_26

    :cond_3d
    move-object/from16 v53, v1

    move-object/from16 v51, v4

    move/from16 v48, v7

    move/from16 v50, v14

    move-object/from16 v49, v15

    const/16 v47, 0x12

    const/16 v0, 0xe4

    .line 7000
    :try_start_6d
    aget-byte v0, v44, v0

    int-to-byte v0, v0

    const/16 v33, 0x1a

    aget-byte v1, v44, v33

    int-to-byte v1, v1

    const/16 v2, 0x1ab

    int-to-short v2, v2

    invoke-static {v0, v1, v2}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aget-byte v1, v44, v31

    int-to-byte v1, v1

    const/16 v33, 0x1a

    aget-byte v2, v44, v33

    int-to-byte v2, v2

    invoke-static {v1, v2, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v4, 0x1

    new-array v2, v4, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v1, v2, v22

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array/range {v53 .. v53}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    aget-byte v4, v44, v23

    int-to-byte v4, v4

    aget-byte v7, v44, v19

    int-to-byte v7, v7

    xor-int/lit16 v9, v7, 0x180

    and-int/lit16 v10, v7, 0x180

    or-int/2addr v9, v10

    int-to-short v9, v9

    invoke-static {v4, v7, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x0

    new-array v7, v10, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v10, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v4, 0x48

    aget-byte v4, v44, v4

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v7, v44, v33

    int-to-byte v7, v7

    const/16 v9, 0x185

    int-to-short v9, v9

    invoke-static {v4, v7, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v7, 0x38

    aget-byte v7, v44, v7

    int-to-byte v7, v7

    aget-byte v9, v44, v19

    int-to-byte v9, v9

    or-int/lit16 v10, v9, 0x160

    int-to-short v10, v10

    invoke-static {v7, v9, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    new-array v9, v10, [Ljava/lang/Class;

    invoke-virtual {v4, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    aget-byte v7, v44, v48
    :try_end_6d
    .catchall {:try_start_6d .. :try_end_6d} :catchall_39

    int-to-byte v7, v7

    const/16 v24, 0x2e

    :try_start_6e
    aget-byte v9, v44, v24
    :try_end_6e
    .catchall {:try_start_6e .. :try_end_6e} :catchall_38

    int-to-byte v9, v9

    const/16 v10, 0x216

    int-to-short v10, v10

    :try_start_6f
    invoke-static {v7, v9, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x1

    new-array v9, v10, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v36, v9, v22

    invoke-virtual {v1, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_6f
    .catchall {:try_start_6f .. :try_end_6f} :catchall_39

    :try_start_70
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v7, 0x308

    aget-byte v7, v44, v7

    int-to-byte v7, v7

    const/16 v33, 0x1a

    aget-byte v9, v44, v33

    int-to-byte v9, v9

    invoke-static {v7, v9, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/4 v10, 0x1

    new-array v9, v10, [Ljava/lang/Class;

    aget-byte v10, v44, v31

    int-to-byte v10, v10

    const/16 v33, 0x1a

    aget-byte v11, v44, v33

    int-to-byte v11, v11

    invoke-static {v10, v11, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const/16 v22, 0x0

    aput-object v10, v9, v22

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_70
    .catchall {:try_start_70 .. :try_end_70} :catchall_37

    :try_start_71
    const-class v7, Lcom/appsflyer/internal/AFa1hSDK;
    :try_end_71
    .catchall {:try_start_71 .. :try_end_71} :catchall_39

    :try_start_72
    const-class v9, Ljava/lang/Class;

    const/16 v33, 0x1a

    aget-byte v10, v44, v33

    int-to-byte v10, v10

    aget-byte v11, v44, v19

    int-to-byte v11, v11

    xor-int/lit16 v12, v11, 0x1a8

    and-int/lit16 v14, v11, 0x1a8

    or-int/2addr v12, v14

    int-to-short v12, v12

    invoke-static {v10, v11, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x0

    invoke-virtual {v9, v10, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    invoke-virtual {v9, v7, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_72
    .catchall {:try_start_72 .. :try_end_72} :catchall_36

    const/16 v9, 0x24b

    :try_start_73
    aget-byte v9, v44, v9

    neg-int v9, v9

    int-to-byte v9, v9

    const/16 v33, 0x1a

    aget-byte v10, v44, v33

    int-to-byte v10, v10

    const/16 v11, 0x16a

    int-to-short v11, v11

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const/4 v10, 0x0

    new-array v11, v10, [Ljava/lang/Class;

    invoke-virtual {v9, v11}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v11

    new-array v12, v10, [Ljava/lang/Object;

    invoke-virtual {v11, v12}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    aget-byte v11, v44, v29

    int-to-byte v11, v11

    aget-byte v12, v44, v25

    int-to-byte v12, v12

    xor-int/lit16 v14, v12, 0x205

    and-int/lit16 v15, v12, 0x205

    or-int/2addr v14, v15

    int-to-short v14, v14

    invoke-static {v11, v12, v14}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v11
    :try_end_73
    .catchall {:try_start_73 .. :try_end_73} :catchall_39

    const/4 v14, 0x3

    :try_start_74
    new-array v12, v14, [Ljava/lang/Class;
    :try_end_74
    .catchall {:try_start_74 .. :try_end_74} :catchall_35

    const/16 v22, 0x0

    :try_start_75
    aput-object v36, v12, v22

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x1

    aput-object v14, v12, v30

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v32, 0x2

    aput-object v14, v12, v32

    invoke-virtual {v9, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    aget-byte v12, v44, v21

    int-to-byte v12, v12

    aget-byte v14, v44, v48

    int-to-byte v14, v14

    const/16 v15, 0x14e

    int-to-short v15, v15

    invoke-static {v12, v14, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/Class;

    invoke-virtual {v9, v12, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    aget-byte v12, v44, v19

    int-to-byte v12, v12

    const/16 v33, 0x1a

    aget-byte v14, v44, v33

    int-to-byte v14, v14

    const/16 v15, 0x144

    int-to-short v15, v15

    invoke-static {v12, v14, v15}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aget-byte v14, v44, v29

    int-to-byte v14, v14

    aget-byte v15, v44, v18
    :try_end_75
    .catchall {:try_start_75 .. :try_end_75} :catchall_39

    int-to-byte v15, v15

    move/from16 v44, v13

    or-int/lit16 v13, v15, 0x309

    int-to-short v13, v13

    :try_start_76
    invoke-static {v14, v15, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/Class;

    invoke-virtual {v12, v13, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    const/16 v13, 0x400

    new-array v13, v13, [B

    const/4 v14, 0x0

    :goto_32
    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v1, v2, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15
    :try_end_76
    .catchall {:try_start_76 .. :try_end_76} :catchall_34

    if-lez v15, :cond_3f

    .line 0
    sget v52, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    move-object/from16 v53, v1

    add-int/lit8 v1, v52, 0x11

    move/from16 v52, v8

    rem-int/lit16 v8, v1, 0x80

    sput v8, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_3e

    move-object v8, v5

    move v1, v6

    int-to-long v5, v14

    move/from16 v54, v1

    move-wide/from16 v55, v5

    const/4 v1, 0x1

    :try_start_77
    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v1, v55, v5

    if-gez v1, :cond_40

    goto :goto_33

    :cond_3e
    move-object v8, v5

    move/from16 v54, v6

    int-to-long v5, v14

    move-wide/from16 v55, v5

    const/4 v1, 0x0

    .line 7000
    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5
    :try_end_77
    .catchall {:try_start_77 .. :try_end_77} :catchall_26

    cmp-long v1, v55, v5

    if-gez v1, :cond_40

    .line 0
    :goto_33
    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v1, v1, 0x5b

    rem-int/lit16 v5, v1, 0x80

    sput v5, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v1, v1, 0x2

    const/16 v22, 0x0

    .line 7000
    :try_start_78
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v13, v1, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_78
    .catchall {:try_start_78 .. :try_end_78} :catchall_26

    neg-int v1, v15

    neg-int v1, v1

    or-int v5, v14, v1

    const/16 v30, 0x1

    shl-int/lit8 v5, v5, 0x1

    xor-int/2addr v1, v14

    sub-int v14, v5, v1

    move-object v5, v8

    move/from16 v8, v52

    move-object/from16 v1, v53

    move/from16 v6, v54

    goto/16 :goto_32

    :catchall_26
    move-exception v0

    move-object v1, v0

    goto/16 :goto_26

    :cond_3f
    move/from16 v54, v6

    move/from16 v52, v8

    move-object v8, v5

    :cond_40
    const/4 v14, 0x0

    :try_start_79
    new-array v0, v14, [Ljava/lang/Object;

    invoke-virtual {v9, v10, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_79
    .catchall {:try_start_79 .. :try_end_79} :catchall_34

    :try_start_7a
    new-array v1, v14, [Ljava/lang/Object;

    invoke-virtual {v12, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-array v1, v14, [Ljava/lang/Object;

    invoke-virtual {v12, v10, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7a} :catch_10
    .catchall {:try_start_7a .. :try_end_7a} :catchall_26

    :catch_10
    :try_start_7b
    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v2, 0x307

    aget-byte v2, v1, v2

    neg-int v2, v2

    int-to-byte v2, v2

    aget-byte v4, v1, v47

    int-to-byte v4, v4

    const/16 v5, 0x134

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v5, 0x2

    new-array v4, v5, [Ljava/lang/Class;

    aget-byte v5, v1, v31

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v6, v1, v33

    int-to-byte v6, v6

    const/16 v9, 0x111

    int-to-short v9, v9

    invoke-static {v5, v6, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/16 v22, 0x0

    aput-object v5, v4, v22

    aget-byte v5, v1, v18

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v6, v1, v33

    int-to-byte v6, v6

    xor-int/lit16 v10, v6, 0xf2

    and-int/lit16 v11, v6, 0xf2

    or-int/2addr v10, v11

    int-to-short v10, v10

    invoke-static {v5, v6, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/16 v30, 0x1

    aput-object v5, v4, v30

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_7b
    .catchall {:try_start_7b .. :try_end_7b} :catchall_34

    :try_start_7c
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v4, v1, v31

    int-to-byte v4, v4

    const/16 v33, 0x1a

    aget-byte v5, v1, v33

    int-to-byte v5, v5

    invoke-static {v4, v5, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aget-byte v5, v1, v48

    int-to-byte v5, v5

    aget-byte v6, v1, v25

    int-to-byte v6, v6

    or-int/lit16 v9, v6, 0xeb

    int-to-short v9, v9

    invoke-static {v5, v6, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x1

    new-array v6, v10, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v36, v6, v22

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7c
    .catchall {:try_start_7c .. :try_end_7c} :catchall_33

    :try_start_7d
    filled-new-array {v0, v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7d
    .catchall {:try_start_7d .. :try_end_7d} :catchall_34

    const/16 v2, 0x15c

    :try_start_7e
    aget-byte v2, v1, v2

    int-to-byte v2, v2

    aget-byte v4, v1, v47

    int-to-byte v4, v4

    const/16 v5, 0xe8

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v4, 0x112

    aget-byte v4, v1, v4

    int-to-byte v4, v4

    int-to-byte v5, v4

    const/16 v6, 0xc9

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const/16 v6, 0x72

    aget-byte v6, v1, v6

    int-to-byte v6, v6

    const/16 v9, 0x2f

    aget-byte v9, v1, v9

    int-to-byte v9, v9

    sget v10, Lcom/appsflyer/internal/AFa1hSDK;->$$b:I

    and-int/lit16 v10, v10, 0x3cb

    int-to-short v10, v10

    invoke-static {v6, v9, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/16 v9, 0xde

    aget-byte v9, v1, v9

    int-to-byte v9, v9

    const/16 v10, 0x2f

    aget-byte v10, v1, v10

    int-to-byte v10, v10

    xor-int/lit16 v11, v10, 0xa2

    and-int/lit16 v12, v10, 0xa2

    or-int/2addr v11, v12

    int-to-short v11, v11

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    new-instance v10, Ljava/util/ArrayList;

    check-cast v9, Ljava/util/List;

    invoke-direct {v10, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_7e} :catch_14
    .catchall {:try_start_7e .. :try_end_7e} :catchall_30

    :try_start_7f
    const-class v11, Ljava/lang/Class;

    const/16 v22, 0x0

    aget-byte v12, v1, v22

    int-to-byte v12, v12

    aget-byte v1, v1, v19

    int-to-byte v1, v1

    or-int/lit16 v13, v1, 0x83

    int-to-short v13, v13

    invoke-static {v12, v1, v13}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-virtual {v11, v1, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v9, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;
    :try_end_7f
    .catchall {:try_start_7f .. :try_end_7f} :catchall_2f

    :try_start_80
    invoke-static {v4}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v9

    invoke-static {v1, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_80} :catch_14
    .catchall {:try_start_80 .. :try_end_80} :catchall_30

    const/4 v11, 0x0

    :goto_34
    if-ge v11, v9, :cond_41

    .line 0
    sget v12, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    xor-int/lit8 v13, v12, 0x3

    const/16 v17, 0x3

    and-int/lit8 v12, v12, 0x3

    const/16 v30, 0x1

    shl-int/lit8 v12, v12, 0x1

    add-int/2addr v13, v12

    rem-int/lit16 v12, v13, 0x80

    sput v12, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v13, v13, 0x2

    .line 7000
    :try_start_81
    invoke-static {v4, v11}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v1, v11, v12}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_81} :catch_14
    .catchall {:try_start_81 .. :try_end_81} :catchall_26

    add-int/lit8 v11, v11, 0x1

    goto :goto_34

    :cond_41
    :try_start_82
    invoke-virtual {v6, v2, v10}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v2, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_82} :catch_14
    .catchall {:try_start_82 .. :try_end_82} :catchall_30

    const/16 v32, 0x2

    .line 0
    rem-int v2, v32, v32

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 v1, v1, 0x3f

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/lit8 v1, v1, 0x2

    .line 7000
    :try_start_83
    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;
    :try_end_83
    .catchall {:try_start_83 .. :try_end_83} :catchall_30

    if-nez v1, :cond_42

    :try_start_84
    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;
    :try_end_84
    .catchall {:try_start_84 .. :try_end_84} :catchall_26

    :cond_42
    move-object v1, v0

    :goto_35
    if-eqz v27, :cond_45

    .line 0
    sget v0, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    xor-int/lit8 v2, v0, 0x43

    and-int/lit8 v0, v0, 0x43

    const/16 v30, 0x1

    shl-int/lit8 v0, v0, 0x1

    add-int/2addr v2, v0

    rem-int/lit16 v0, v2, 0x80

    sput v0, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v2, v2, 0x2

    .line 4000
    :try_start_85
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v0, v18

    int-to-byte v2, v2

    aget-byte v4, v0, v47

    int-to-byte v4, v4

    const/16 v5, 0x1e5

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v4, 0x31

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    aget-byte v5, v0, v23

    int-to-byte v5, v5

    sget v6, Lcom/appsflyer/internal/AFa1hSDK;->$$b:I

    and-int/lit16 v6, v6, 0x380

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v5, v6, v22

    aget-byte v5, v0, v18

    int-to-byte v5, v5

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    or-int/lit16 v9, v7, 0xf2

    int-to-short v9, v9

    invoke-static {v5, v7, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/4 v10, 0x1

    aput-object v5, v6, v10

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const-class v5, Lcom/appsflyer/internal/AFa1hSDK;
    :try_end_85
    .catchall {:try_start_85 .. :try_end_85} :catchall_26

    :try_start_86
    const-class v6, Ljava/lang/Class;

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    aget-byte v9, v0, v19

    int-to-byte v9, v9

    or-int/lit16 v10, v9, 0x1a8

    int-to-short v10, v10

    invoke-static {v7, v9, v10}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    const/4 v14, 0x0

    invoke-virtual {v6, v7, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v5, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_86
    .catchall {:try_start_86 .. :try_end_86} :catchall_27

    :try_start_87
    filled-new-array {v8, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_87
    .catchall {:try_start_87 .. :try_end_87} :catchall_26

    if-eqz v4, :cond_43

    .line 0
    sget v5, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    or-int/lit8 v6, v5, 0x3f

    const/16 v30, 0x1

    shl-int/lit8 v6, v6, 0x1

    xor-int/lit8 v5, v5, 0x3f

    sub-int/2addr v6, v5

    rem-int/lit16 v5, v6, 0x80

    sput v5, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    const/16 v32, 0x2

    rem-int/lit8 v6, v6, 0x2

    .line 4000
    :try_start_88
    aget-byte v5, v0, v29

    int-to-byte v5, v5

    aget-byte v0, v0, v18

    int-to-byte v0, v0

    xor-int/lit16 v6, v0, 0x309

    and-int/lit16 v7, v0, 0x309

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v5, v0, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x0

    new-array v5, v10, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_43
    move-object v0, v4

    goto :goto_36

    :catchall_27
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_44

    throw v1

    :cond_44
    throw v0
    :try_end_88
    .catchall {:try_start_88 .. :try_end_88} :catchall_26

    :cond_45
    :try_start_89
    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v0, v18

    int-to-byte v2, v2

    const/16 v33, 0x1a

    aget-byte v4, v0, v33

    int-to-byte v4, v4

    xor-int/lit16 v5, v4, 0xf2

    and-int/lit16 v6, v4, 0xf2

    or-int/2addr v5, v6

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v4, 0x31

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    aget-byte v0, v0, v23

    int-to-byte v0, v0

    sget v5, Lcom/appsflyer/internal/AFa1hSDK;->$$b:I

    and-int/lit16 v5, v5, 0x380

    int-to-short v5, v5

    invoke-static {v4, v0, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x1

    new-array v4, v10, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v5, v4, v22

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_89
    .catchall {:try_start_89 .. :try_end_89} :catchall_30

    :try_start_8a
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_8a .. :try_end_8a} :catch_11
    .catchall {:try_start_8a .. :try_end_8a} :catchall_26

    goto :goto_36

    :catch_11
    move-exception v0

    :try_start_8b
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Ljava/lang/Exception;

    throw v0
    :try_end_8b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8b .. :try_end_8b} :catch_12
    .catchall {:try_start_8b .. :try_end_8b} :catchall_26

    :catch_12
    const/4 v0, 0x0

    :goto_36
    if-eqz v0, :cond_4a

    .line 0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 4000
    :try_start_8c
    move-object v4, v0

    check-cast v4, Ljava/lang/Class;

    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v2, 0x1ff

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    aget-byte v5, v0, v18

    int-to-byte v5, v5

    const/16 v6, 0x78

    int-to-short v6, v6

    invoke-static {v2, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x2

    new-array v6, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    const/16 v22, 0x0

    aput-object v2, v6, v22

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v2, v6, v10

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    xor-int/lit8 v6, v27, 0x1

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    const/16 v1, 0x348c

    new-array v2, v1, [B

    const/16 v1, 0x1aa

    aget-byte v1, v0, v1

    int-to-byte v1, v1

    const/16 v6, 0x2b6

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    xor-int/lit8 v7, v6, 0x10

    and-int/lit8 v8, v6, 0x10

    or-int/2addr v7, v8

    int-to-short v7, v7

    invoke-static {v1, v6, v7}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_8c
    .catchall {:try_start_8c .. :try_end_8c} :catchall_30

    :try_start_8d
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v6, 0x308

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    move/from16 v8, v54

    invoke-static {v6, v7, v8}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v10, 0x1

    new-array v7, v10, [Ljava/lang/Class;

    aget-byte v9, v0, v31

    int-to-byte v9, v9

    const/16 v33, 0x1a

    aget-byte v10, v0, v33

    int-to-byte v10, v10

    move/from16 v11, v52

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const/16 v22, 0x0

    aput-object v9, v7, v22

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_8d
    .catchall {:try_start_8d .. :try_end_8d} :catchall_2c

    .line 0
    sget v6, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v6, v6, 0x6d

    rem-int/lit16 v7, v6, 0x80

    sput v7, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v6, v6, 0x2

    .line 4000
    :try_start_8e
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    aget-byte v6, v0, v16

    int-to-byte v6, v6

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    const/16 v9, 0x29e

    int-to-short v9, v9

    invoke-static {v6, v7, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v10, 0x1

    new-array v7, v10, [Ljava/lang/Class;

    aget-byte v10, v0, v31

    int-to-byte v10, v10

    const/16 v33, 0x1a

    aget-byte v12, v0, v33

    int-to-byte v12, v12

    invoke-static {v10, v12, v11}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    const/16 v22, 0x0

    aput-object v10, v7, v22

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_8e
    .catchall {:try_start_8e .. :try_end_8e} :catchall_2b

    :try_start_8f
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v6

    aget-byte v7, v0, v16

    int-to-byte v7, v7

    const/16 v33, 0x1a

    aget-byte v10, v0, v33

    int-to-byte v10, v10

    invoke-static {v7, v10, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/16 v10, 0x31

    aget-byte v10, v0, v10
    :try_end_8f
    .catchall {:try_start_8f .. :try_end_8f} :catchall_2a

    int-to-byte v10, v10

    const/16 v24, 0x2e

    :try_start_90
    aget-byte v11, v0, v24

    int-to-byte v11, v11

    const/16 v12, 0x288

    int-to-short v12, v12

    invoke-static {v10, v11, v12}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/Class;

    const/16 v22, 0x0

    aput-object v36, v12, v22

    invoke-virtual {v7, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_90
    .catchall {:try_start_90 .. :try_end_90} :catchall_29

    :try_start_91
    aget-byte v6, v0, v16

    int-to-byte v6, v6

    const/16 v33, 0x1a

    aget-byte v7, v0, v33

    int-to-byte v7, v7

    invoke-static {v6, v7, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aget-byte v7, v0, v29

    int-to-byte v7, v7

    aget-byte v0, v0, v18

    int-to-byte v0, v0

    xor-int/lit16 v9, v0, 0x309

    and-int/lit16 v10, v0, 0x309

    or-int/2addr v9, v10

    int-to-short v9, v9

    invoke-static {v7, v0, v9}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v6, v0, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_91
    .catchall {:try_start_91 .. :try_end_91} :catchall_28

    :try_start_92
    invoke-static/range {v43 .. v43}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v0, 0x3460

    move v6, v8

    move-object/from16 v7, v28

    move/from16 v13, v44

    move-object/from16 v11, v45

    move-object/from16 v12, v46

    move-object/from16 v15, v49

    move/from16 v14, v50

    const/16 v17, 0x3

    const/16 v20, 0x6

    const/16 v22, 0x0

    goto/16 :goto_21

    :catchall_28
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_46

    throw v1

    :cond_46
    throw v0

    :catchall_29
    move-exception v0

    goto :goto_37

    :catchall_2a
    move-exception v0

    const/16 v24, 0x2e

    :goto_37
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_47

    throw v1

    :cond_47
    throw v0

    :catchall_2b
    move-exception v0

    const/16 v24, 0x2e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_48

    throw v1

    :cond_48
    throw v0

    :catchall_2c
    move-exception v0

    const/16 v24, 0x2e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_49

    throw v1

    :cond_49
    throw v0

    :cond_4a
    const/4 v2, 0x2

    const/16 v24, 0x2e

    new-array v0, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    const/16 v22, 0x0

    aput-object v2, v0, v22

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    aput-object v2, v0, v10

    move-object/from16 v4, v51

    invoke-virtual {v4, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    xor-int/lit8 v2, v27, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;
    :try_end_92
    .catchall {:try_start_92 .. :try_end_92} :catchall_2e

    .line 0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-int v0, v0

    const v1, -0x4a8564a0

    xor-int v2, v1, v0

    and-int v4, v1, v0

    or-int/2addr v2, v4

    not-int v2, v2

    const v4, 0xd841eff

    xor-int v5, v4, v2

    and-int/2addr v2, v4

    or-int/2addr v2, v5

    mul-int/lit16 v2, v2, 0x106

    not-int v2, v2

    const v4, 0x7f055d38

    sub-int/2addr v4, v2

    const v2, -0x2556302e

    and-int v5, v4, v2

    or-int/2addr v2, v4

    add-int/2addr v5, v2

    not-int v0, v0

    xor-int v2, v1, v0

    and-int/2addr v0, v1

    or-int/2addr v0, v2

    not-int v0, v0

    const v1, 0xd841eff

    or-int/2addr v0, v1

    mul-int/lit16 v0, v0, 0x106

    neg-int v0, v0

    neg-int v0, v0

    and-int v1, v5, v0

    or-int/2addr v0, v5

    add-int/2addr v1, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-int v0, v4

    const v2, 0x4741b1ab

    xor-int v4, v2, v0

    and-int/2addr v2, v0

    or-int/2addr v2, v4

    not-int v2, v2

    const v4, 0x627e01ee

    xor-int v5, v4, v2

    and-int/2addr v2, v4

    or-int/2addr v2, v5

    mul-int/lit16 v2, v2, 0x18e

    not-int v2, v2

    const v4, 0x3c374125

    sub-int/2addr v4, v2

    not-int v0, v0

    const v2, 0x4741b1ab

    xor-int v5, v2, v0

    and-int/2addr v0, v2

    or-int/2addr v0, v5

    not-int v0, v0

    const v2, 0x627e01ee

    or-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0x18e

    not-int v0, v0

    sub-int/2addr v4, v0

    const/16 v30, 0x1

    add-int/lit8 v4, v4, -0x1

    if-le v1, v4, :cond_4b

    :try_start_93
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    const/16 v0, 0x51

    const/16 v22, 0x0

    div-int/lit8 v0, v0, 0x0

    goto :goto_38

    :catchall_2d
    move-exception v0

    const/16 v17, 0x3

    goto/16 :goto_4c

    .line 4000
    :cond_4b
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_93
    .catchall {:try_start_93 .. :try_end_93} :catchall_2d

    :goto_38
    move/from16 v1, v25

    move/from16 v4, v50

    const/4 v2, 0x2

    const/4 v6, 0x1

    const/16 v17, 0x3

    const/16 v22, 0x0

    const/16 v30, 0x1

    const/16 v33, 0x1a

    goto/16 :goto_50

    :catchall_2e
    move-exception v0

    goto :goto_39

    :catchall_2f
    move-exception v0

    const/16 v24, 0x2e

    .line 7000
    :try_start_94
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4c

    throw v1

    :cond_4c
    throw v0
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_94} :catch_13
    .catchall {:try_start_94 .. :try_end_94} :catchall_2e

    :catch_13
    move-exception v0

    goto :goto_3a

    :catchall_30
    move-exception v0

    const/16 v24, 0x2e

    :goto_39
    move-object v1, v0

    const/16 v17, 0x3

    goto/16 :goto_49

    :catch_14
    move-exception v0

    const/16 v24, 0x2e

    :goto_3a
    :try_start_95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v4, v2, v29

    int-to-byte v4, v4

    const/16 v5, 0x7e

    aget-byte v5, v2, v5

    int-to-byte v5, v5

    sget v6, Lcom/appsflyer/internal/AFa1hSDK;->$$b:I

    and-int/lit16 v6, v6, 0x38d

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-byte v4, v2, v25
    :try_end_95
    .catchall {:try_start_95 .. :try_end_95} :catchall_32

    int-to-byte v4, v4

    const/16 v17, 0x3

    :try_start_96
    aget-byte v5, v2, v17

    int-to-byte v5, v5

    const/16 v6, 0x356

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_96
    .catchall {:try_start_96 .. :try_end_96} :catchall_4b

    const/4 v5, 0x2

    :try_start_97
    new-array v4, v5, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v0, v4, v30

    const/16 v22, 0x0

    aput-object v1, v4, v22

    aget-byte v0, v2, v31

    int-to-byte v0, v0

    const/16 v33, 0x1a

    aget-byte v1, v2, v33

    int-to-byte v1, v1

    invoke-static {v0, v1, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x2

    new-array v1, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v2, v1, v22

    const-class v2, Ljava/lang/Throwable;

    const/16 v30, 0x1

    aput-object v2, v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_97
    .catchall {:try_start_97 .. :try_end_97} :catchall_31

    :catchall_31
    move-exception v0

    :try_start_98
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4d

    throw v1

    :cond_4d
    throw v0

    :catchall_32
    move-exception v0

    goto :goto_3b

    :catchall_33
    move-exception v0

    const/16 v17, 0x3

    const/16 v24, 0x2e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4e

    throw v1

    :cond_4e
    throw v0

    :catchall_34
    move-exception v0

    goto :goto_3f

    :catchall_35
    move-exception v0

    move/from16 v44, v13

    move/from16 v17, v14

    goto :goto_40

    :catchall_36
    move-exception v0

    move/from16 v44, v13

    const/16 v17, 0x3

    const/16 v24, 0x2e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4f

    throw v1

    :cond_4f
    throw v0

    :catchall_37
    move-exception v0

    move/from16 v44, v13

    const/16 v17, 0x3

    const/16 v24, 0x2e

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_50

    throw v1

    :cond_50
    throw v0

    :catchall_38
    move-exception v0

    move/from16 v44, v13

    :goto_3b
    const/16 v17, 0x3

    goto/16 :goto_48

    :catchall_39
    move-exception v0

    move/from16 v44, v13

    goto :goto_3f

    :catchall_3a
    move-exception v0

    goto :goto_3e

    :catchall_3b
    move-exception v0

    goto :goto_3c

    :catchall_3c
    move-exception v0

    move-object/from16 v46, v12

    :goto_3c
    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v17, 0x3

    goto :goto_3d

    :catchall_3d
    move-exception v0

    move/from16 v17, v8

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    :goto_3d
    const/16 v24, 0x2e

    .line 4000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_51

    throw v1

    :cond_51
    throw v0

    :catchall_3e
    move-exception v0

    move-object/from16 v46, v12

    :goto_3e
    move/from16 v44, v13

    move/from16 v50, v14

    :goto_3f
    const/16 v17, 0x3

    :goto_40
    const/16 v24, 0x2e

    goto/16 :goto_48

    :catchall_3f
    move-exception v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v17, 0x3

    goto/16 :goto_47

    :catchall_40
    move-exception v0

    move/from16 v17, v2

    goto :goto_41

    :catchall_41
    move-exception v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v17, 0x3

    goto :goto_42

    :catchall_42
    move-exception v0

    move/from16 v17, v1

    :goto_41
    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    :goto_42
    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_52

    throw v1

    :cond_52
    throw v0

    :catchall_43
    move-exception v0

    goto/16 :goto_46

    :catchall_44
    move-exception v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_53

    throw v1

    :cond_53
    throw v0

    :catchall_45
    move-exception v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    goto :goto_43

    :catchall_46
    move-exception v0

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    :goto_43
    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_54

    throw v1

    :cond_54
    throw v0

    :catchall_47
    move-exception v0

    goto :goto_44

    :catchall_48
    move-exception v0

    move-object/from16 v42, v9

    :goto_44
    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_55

    throw v1

    :cond_55
    throw v0

    :catchall_49
    move-exception v0

    goto :goto_45

    :catchall_4a
    move-exception v0

    move-object/from16 v41, v8

    :goto_45
    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_56

    throw v1

    :cond_56
    throw v0
    :try_end_98
    .catchall {:try_start_98 .. :try_end_98} :catchall_4b

    :catchall_4b
    move-exception v0

    goto :goto_48

    :catchall_4c
    move-exception v0

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    :goto_46
    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    :goto_47
    const/16 v24, 0x2e

    const/16 v26, 0x5

    :goto_48
    move-object v1, v0

    :goto_49
    :try_start_99
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_99
    .catchall {:try_start_99 .. :try_end_99} :catchall_4d

    goto :goto_4a

    :catchall_4d
    move-exception v0

    :try_start_9a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4a
    throw v1

    :catchall_4e
    move-exception v0

    move/from16 v26, v4

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    goto :goto_4c

    :catchall_4f
    move-exception v0

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_57

    throw v1

    :cond_57
    throw v0

    :catchall_50
    move-exception v0

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_58

    throw v1

    :cond_58
    throw v0
    :try_end_9a
    .catchall {:try_start_9a .. :try_end_9a} :catchall_51

    :catchall_51
    move-exception v0

    goto :goto_4c

    :catchall_52
    move-exception v0

    :goto_4b
    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    goto :goto_4c

    :catchall_53
    move-exception v0

    move-object/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move-object/from16 v46, v12

    move/from16 v44, v13

    move/from16 v50, v14

    const/16 v24, 0x2e

    const/16 v26, 0x5

    const/16 v31, 0xe

    .line 0
    :goto_4c
    :try_start_9b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    long-to-int v1, v1

    mul-int/lit8 v14, v50, -0x45

    neg-int v2, v14

    neg-int v2, v2

    const/16 v3, 0x47

    and-int v4, v3, v2

    or-int/2addr v2, v3

    add-int/2addr v4, v2

    const/4 v2, -0x2

    xor-int v3, v2, v50

    and-int v2, v2, v50

    or-int/2addr v2, v3

    not-int v2, v2

    xor-int v3, v50, v1

    and-int v5, v50, v1

    or-int/2addr v3, v5

    not-int v3, v3

    xor-int v5, v2, v3

    and-int/2addr v2, v3

    or-int/2addr v2, v5

    mul-int/lit16 v2, v2, -0x8c

    neg-int v2, v2

    neg-int v2, v2

    and-int v3, v4, v2

    or-int/2addr v2, v4

    add-int/2addr v3, v2

    xor-int/lit8 v2, v50, 0x1

    and-int/lit8 v4, v50, 0x1

    or-int/2addr v2, v4

    xor-int v4, v2, v1

    and-int/2addr v2, v1

    or-int/2addr v2, v4

    not-int v2, v2

    mul-int/lit8 v2, v2, 0x46

    neg-int v2, v2

    neg-int v2, v2

    not-int v2, v2

    sub-int/2addr v3, v2

    const/16 v30, 0x1

    add-int/lit8 v3, v3, -0x1

    const/4 v2, -0x2

    xor-int v4, v2, v50

    and-int v2, v2, v50

    or-int/2addr v2, v4

    not-int v2, v2

    move/from16 v4, v50

    not-int v5, v4

    xor-int/lit8 v6, v5, 0x1

    and-int/lit8 v5, v5, 0x1

    or-int/2addr v5, v6

    not-int v5, v5

    or-int/2addr v2, v5

    xor-int/lit8 v5, v1, 0x1

    and-int/lit8 v1, v1, 0x1

    or-int/2addr v1, v5

    not-int v1, v1

    xor-int v5, v2, v1

    and-int/2addr v1, v2

    or-int/2addr v1, v5

    mul-int/lit8 v1, v1, 0x46

    neg-int v1, v1

    neg-int v1, v1

    and-int v2, v3, v1

    or-int/2addr v1, v3

    add-int/2addr v2, v1

    move/from16 v1, v25

    :goto_4d
    if-ge v2, v1, :cond_5a

    aget-boolean v3, v46, v2
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_9b} :catch_15

    if-eqz v3, :cond_59

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/16 v34, 0x0

    :try_start_9c
    sput-object v34, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    sput-object v34, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_9c} :catch_15

    const/4 v2, 0x2

    const/16 v22, 0x0

    const/16 v30, 0x1

    const/16 v33, 0x1a

    goto/16 :goto_4f

    :cond_59
    add-int/lit8 v2, v2, 0x1

    const/16 v32, 0x2

    rem-int v3, v32, v32

    goto :goto_4d

    :cond_5a
    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    and-int/lit8 v2, v1, 0x39

    or-int/lit8 v1, v1, 0x39

    add-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    const/16 v32, 0x2

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_5b

    :try_start_9d
    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v2, 0x74

    aget-byte v2, v1, v2

    int-to-byte v2, v2

    const/16 v3, 0x5c

    aget-byte v3, v1, v3

    int-to-byte v3, v3

    const/16 v4, 0x3f9

    aget-byte v1, v1, v4

    goto :goto_4e

    :cond_5b
    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v2, v1, v16

    int-to-byte v2, v2

    const/16 v3, 0x7e

    aget-byte v3, v1, v3

    int-to-byte v3, v3

    const/16 v4, 0x97

    aget-byte v1, v1, v4

    :goto_4e
    int-to-short v1, v1

    invoke-static {v2, v3, v1}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_9d} :catch_15

    const/4 v2, 0x2

    :try_start_9e
    new-array v3, v2, [Ljava/lang/Object;

    const/16 v30, 0x1

    aput-object v0, v3, v30

    const/16 v22, 0x0

    aput-object v1, v3, v22

    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    aget-byte v1, v0, v31

    int-to-byte v1, v1

    const/16 v33, 0x1a

    aget-byte v0, v0, v33

    int-to-byte v0, v0

    const/16 v2, 0x356

    int-to-short v2, v2

    invoke-static {v1, v0, v2}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x2

    new-array v1, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v22, 0x0

    aput-object v2, v1, v22

    const-class v2, Ljava/lang/Throwable;

    const/16 v30, 0x1

    aput-object v2, v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_9e
    .catchall {:try_start_9e .. :try_end_9e} :catchall_54

    :catchall_54
    move-exception v0

    :try_start_9f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_5c

    throw v1

    :cond_5c
    throw v0

    :cond_5d
    move-object/from16 v36, v1

    move/from16 v35, v3

    move-object/from16 v38, v4

    move/from16 v30, v5

    move/from16 v39, v6

    move-object/from16 v40, v7

    move-object/from16 v41, v8

    move-object/from16 v42, v9

    move/from16 v33, v10

    move-object/from16 v46, v12

    move/from16 v44, v13

    move v4, v14

    move/from16 v1, v25

    const/16 v24, 0x2e

    const/16 v26, 0x5

    :goto_4f
    move/from16 v6, v39

    :goto_50
    add-int/lit8 v14, v4, 0x1

    move/from16 v25, v1

    move/from16 v5, v30

    move/from16 v10, v33

    move/from16 v3, v35

    move-object/from16 v1, v36

    move-object/from16 v4, v38

    move-object/from16 v7, v40

    move-object/from16 v8, v41

    move-object/from16 v9, v42

    move/from16 v13, v44

    move-object/from16 v12, v46

    const/4 v11, 0x0

    const/16 v20, 0x6

    goto/16 :goto_11

    :cond_5e
    move-object/from16 v46, v12

    move v4, v14

    aget-boolean v0, v46, v4
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_9f} :catch_15

    const/16 v34, 0x0

    :try_start_a0
    throw v34
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_a0} :catch_15
    .catchall {:try_start_a0 .. :try_end_a0} :catchall_55

    :catchall_55
    move-exception v0

    throw v0

    :cond_5f
    :goto_51
    return-void

    :catchall_56
    move-exception v0

    :try_start_a1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_60

    throw v1

    :cond_60
    throw v0

    :catchall_57
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_61

    throw v1

    :cond_61
    throw v0

    :catchall_58
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_62

    throw v1

    :cond_62
    throw v0
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_a1 .. :try_end_a1} :catch_15

    :catch_15
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_59
    move-exception v0

    .line 2000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_63

    throw v1

    :cond_63
    throw v0

    :array_0
    .array-data 1
        0x26t
        -0x63t
        -0x67t
        -0x6ft
        0x4ct
        -0x9t
        -0x5t
        0x43t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data

    :array_2
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 65353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static AFAdRevenueData(II)V
    .locals 1

    const/4 p0, 0x2

    .line 65354
    rem-int p1, p0, p0

    sget p1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 p1, p1, 0x4d

    rem-int/lit16 v0, p1, 0x80

    sput v0, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr p1, p0

    return-void
.end method

.method public static getMonetizationNetwork(I)I
    .locals 7

    const/4 v0, 0x2

    .line 65350
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 v1, v1, 0x55

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr v1, v0

    if-eqz v1, :cond_1

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    xor-int/lit8 v3, v2, 0x3f

    and-int/lit8 v2, v2, 0x3f

    const/4 v4, 0x1

    shl-int/2addr v2, v4

    add-int/2addr v3, v2

    rem-int/lit16 v2, v3, 0x80

    sput v2, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v3, v0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v2, 0x1ff

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v3, 0x6b

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    const/16 v5, 0x247

    int-to-short v5, v5

    invoke-static {v2, v3, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/ClassLoader;

    invoke-static {v2, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x48

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    const/4 v5, 0x4

    aget-byte v5, v0, v5

    int-to-byte v5, v5

    const/4 v6, 0x7

    aget-byte v0, v0, v6

    int-to-short v0, v0

    invoke-static {v3, v5, v0}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v0

    new-array v3, v4, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    throw v0

    :cond_0
    throw p0

    :cond_1
    const/4 p0, 0x0

    throw p0
.end method

.method public static getRevenue(Ljava/lang/Object;)I
    .locals 7

    const/4 v0, 0x2

    .line 65351
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    add-int/lit8 v2, v1, 0x7

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v2, v0

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    or-int/lit8 v3, v1, 0x27

    const/4 v4, 0x1

    shl-int/2addr v3, v4

    xor-int/lit8 v1, v1, 0x27

    sub-int/2addr v3, v1

    rem-int/lit16 v1, v3, 0x80

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v3, v0

    if-eqz v3, :cond_0

    const/4 v1, 0x5

    div-int/2addr v1, v0

    :cond_0
    :try_start_0
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    sget-object v1, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v3, 0x1ff

    aget-byte v3, v1, v3

    int-to-byte v3, v3

    const/16 v5, 0x6b

    aget-byte v5, v1, v5

    int-to-byte v5, v5

    const/16 v6, 0x247

    int-to-short v6, v6

    invoke-static {v3, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/ClassLoader;

    invoke-static {v3, v4, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    const/16 v5, 0xc

    aget-byte v5, v1, v5

    int-to-byte v5, v5

    const/16 v6, 0x55

    aget-byte v1, v1, v6

    int-to-byte v1, v1

    const/16 v6, 0x227

    int-to-short v6, v6

    invoke-static {v5, v1, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v3, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 v1, v1, 0x67

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr v1, v0

    if-eqz v1, :cond_1

    return p0

    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    throw p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_2

    throw v0

    :cond_2
    throw p0
.end method

.method public static getRevenue(ICI)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x2

    .line 65352
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    and-int/lit8 v2, v1, 0x3f

    or-int/lit8 v1, v1, 0x3f

    add-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr v2, v0

    if-eqz v2, :cond_1

    sget-object v2, Lcom/appsflyer/internal/AFa1hSDK;->i:Ljava/lang/Object;

    add-int/lit8 v3, v1, 0x43

    rem-int/lit16 v4, v3, 0x80

    sput v4, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v3, v0

    add-int/lit8 v1, v1, 0x2b

    rem-int/lit16 v3, v1, 0x80

    sput v3, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v1, v0

    const/4 v1, 0x3

    :try_start_0
    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v0

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v3, p2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v3, p1

    sget-object p0, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v4, 0x1ff

    aget-byte v4, p0, v4

    int-to-byte v4, v4

    const/16 v5, 0x6b

    aget-byte v5, p0, v5

    int-to-byte v5, v5

    const/16 v6, 0x247

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/appsflyer/internal/AFa1hSDK;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/ClassLoader;

    invoke-static {v4, p2, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const/16 v5, 0xe

    aget-byte v5, p0, v5

    int-to-byte v6, v5

    const/4 v7, 0x4

    aget-byte p0, p0, v7

    int-to-byte p0, p0

    int-to-short v5, v5

    invoke-static {v6, p0, v5}, Lcom/appsflyer/internal/AFa1hSDK;->$$c(SSI)Ljava/lang/String;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, p1

    sget-object p1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object p1, v1, p2

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v1, v0

    invoke-virtual {v4, p0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget p1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    add-int/lit8 p1, p1, 0x1b

    rem-int/lit16 p2, p1, 0x80

    sput p2, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr p1, v0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    throw p1

    :cond_0
    throw p0

    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    throw p0
.end method

.method static init$0()V
    .locals 5

    const/4 v0, 0x2

    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    or-int/lit8 v2, v1, 0x71

    shl-int/lit8 v2, v2, 0x1

    xor-int/lit8 v1, v1, 0x71

    sub-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    rem-int/2addr v2, v0

    const/16 v1, 0x4aa

    new-array v2, v1, [B

    const-string v3, "\u000f\u00d7sN\u0010\u00f9\u0011\u0000\u00fd\u00fe\u00cd<\u000e\u00f2\u0012\u00fb\u0004\u00fd\u0013\u00be9\u0011\u00f2\u0019\u00ed\u0004\r\u00fc\u00cc\u00191\u00f2\u0019\u00ed\u0004\r\u00fc\u00f6\u0011\u00ff\u0000\r\u00f2\u00ed$\u00f4\u0005\t\u000e\u0008\u000f\u0001\u00c55\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00c0=\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c6\u0015\u0008\u001e\u00d33\u00f5\u00f4\n\u000b\u0003\u000f\u0001\u00c46\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u0010\u00f9\u0011\u0000\u00fd\u00fe\u00cd6\u0012\u0003\u00c1\u0016%\u0014\u00f8\u0010\u00f6\u000e\u0008\u00de\u0017\r\u00f6\u00ff\u0006\u0015\u0000\u0003\u00f6\u000c\t\u00d02\u0003\u00ff\u0000\u00fd\u0001\u0016\u00f8\t\u0002\u0010\u00f9\u0011\u0000\u00fd\u00fe\u00cd6\u0012\u0003\u00c1\u00162\u0003\u00da(\u0006\u00f6\u0002\u000e\n\u0001\u0012\u00d8(\u00fe\u000e\u00f8\u00fb\u000e\u00d82\u0003\u00ff\u0000\u00fd\u0001\u0016\u00f8\t\u0002\u0001\u0012\u00d5&\u0006\u00fc\u0011\u00d4(\u000c\u0001\u0012\u00d2/\u00f8\u0004\u00e1!\u0005\u0008\u0000\u00e2(\u000c\u0001\u0012\u00d2!\u0005\u0008\u0000\u00e2(\u000c8\u0000\u0016\u00f0\u00d18\u0000\u0016\u00f0\u00d1\u00fa\u0018\u00ee\u00d0>\t\u00c2\u001b&\u0006\u00fc\u00fa\u0018\u00ee\u00d0>\t\u00c2I\u00fc\u0006\u00f7\u0008\u000c\u00fa\u0018\u00ee\u00d0A\u00f8\u0010\u00fc\u00ca()\u00fd\u0004\u00f4\u000b\u0001\u0012\u00df%\u0000\u0004\u00f8\u0010\u0005\u0008\u000f\u00f8\u0004\u00fd\u0007\u0001\u0005\u0008\u0000\u0010\u00f9\u0011\u0000\u00fd\u00fe\u00cdD\u0007\u00be\u00176\u00f7\u0006\u00fb\u00c35\u00f2\u0010\u0004\u00f9\t\u0002\u00f4\n\u0017\u00ed\u0008\t\u0001\u0010\u00ec\u001e\u00fa\u000e\u00f4\u00ee\t\u00ed\u000b\u00fa\u0018\u00ee\u00d0>\t\u00c2\u001e\t\u00f96\u00ee\u0005\u000e\u0007\u00f8\t\u0002\u0015\u0000\u0003\u00f6\u000c\t\u00e3\u0018\u0007\u00fb\u00eb\u001f\u0006\u0003\u0000\r\u00fa\u0018\u00ee\u00d0>\t\u00c2\u001b&\u0006\u00fc\u00ed)\u0002\u00ff\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u000c\u0006\u0007\u00f5\u00ee\u0006\u00f0\u000b5\u0015\u0003\u00f5\u0012\u0002\u00bf7\u000f\u0001\u00c55\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00c0=\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c6\u00063\u00d8\u0004\u0001\u00042\u00ce\u00073\u00d4\u00030\u00d0\u00056\u00ff\u00cf\u0001\u0012\u00e1\u0016\u0011\u00ff\t\u0000\u00f4\u0005\u00fa\u0018\u00ee\u00d0C\u00fa\u0012\u00bd*\u0000\u00fd\u0001\u0012\u00df\u0014\u0016\u00f7\u00fa\u0018\u00ee\u00d0>\t\u00c2\u00176\u00f4\u0003\u0002\u0010\u00f6\u0002\u00e8(\u0005\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u00fa\u0018\u00ee\u00d0>\t\u00c2\u001e(\u0005\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u00fa\u0018\u00ee\u00d0>\t\u00c2\u0019 \u0016\u00f0\u00eb(\u0005\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u00f6\u00ff\u0006\u00e52\u00fa\u0003\u0010\u00fa\u0018\u00ee\u00d0>\t\u00c2\u0017:\u00fe\u00f4\u00df4\u0003\u00f2\u001b\u00d3(\u0005\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u000f\u0001\u00c46\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00bf>\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c5\u0016\u0008(\u00c9D\u00e4\u00f4\n\u000f\u0001\u00c46\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00bf>\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c5\u0016\u0008\u001e\u00d33\u00f5\u00f4\n\u000b\u0003\u0008\u00fe&\u00f1\u0016\u0014\u00f2\u000c\n\u00f3\u00e2 \u0016\u00f0\u00fb\u0001\n\u00f6\u00ff\u0006\u00f5\u0012\u00e1\u0016\u00ff\u0006\u00ee\"\u0001\u0010\u00ee\u0007\u00ef\u000b\u00fe\u00fa\u000e\u00f4\u0001\u0012\u00d5\u0001\u00fa\u0018\u00ee\u00d0>\t\u00c2\u001b&\u0006\u00fc\u00e2$\u0011\u00f3\u0012\u00fa\n\u0007\u00fe\u0006\t\u00f8\u00f8\u0000\u000e\r\u00f6\u0005\u00c6H\t\u00fd\u0004\u00f4\u000b\u00c4\u0019$\u0016\u00d1&\u0006\u00fc\u0006\u00f5\u0006\u00e3$\u0016\u0001\u0012\u00d0$\u0014\u00ff\u0000\u000c\u0002\u00f4\u00ee\u0014\u0016\u00f7\u0004\n\u00fc\u0012\u00f4\u0001\u0012\u00d2,\u00f8\u0015\u0003\u00dc&\u00f5\u0006\u0004\u0010\u00fa\u0018\u00ee\u00d0J\u0002\u00f8\u0006\u00c5O\u00f2\n\u00c1/\u0012\n\u00dc(\u0005\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u0001\u0012\u00dd\u001a\u0016\u00ff\u00d4,\t\u0001\n\u00fa\u0018\u00ee\u00d0J\u0002\u00f8\u0006\u00c5O\u00f2\n\u00c1/\u0012\n\u00d8,\t\u0001\n\u0001\u0012\u00e2\u0019\u0014\u00ee\u00fa\u0018\u00ee\u00d0>\t\u00c2\u0017:\u00fe\u00f4\u00df4\u0003\u00f2\u001b\u00d9)\u0002\u00ff\u0008\u0002\u00e2$\u0001\u00f6\u00ff\u000f\u00fe\u00d6:\u00fe\u00f4\u00df4\u0003\u00f2\u001b\u00fa\u0018\u00ee\u00d0>\t\u00c2\u0018,\u0006\u0007\u00f5\u00ff\u0004\r\u00fc\u0000\u000e\r\u00f6\u0005\u00c6H\t\u00fd\u0004\u00f4\u000b\u00c4\u001e(\u00e2\u001b\u000b\u0005\u0006\n\u00ce$\u0016\u00ce,\u00f8\u0015\u0003\u00dc&\u00f5\u0006\u0004\u0010\u00fa\u0018\u00ee\u00d0C\u00fe\t\u00c2\u0017:\u00fe\u00f4\u00e06\u00f4\u0003\u0002\u0010\u00fa\u0018\u00ee\u00d0A\u00f8\u0010\u00fc\u00ca\u0018,\u00f8\u0015\u0003\u00dc&\u00f5\u0006\u0004\u0010\u00fe\u00f2\u0012\u0000\u000e\r\u00f6\u0005\u00c6H\t\u00fd\u0004\u00f4\u000b\u00c4\u0017\"\u0015\u00f5\u00e2$\u0016\u00ce,\u00f8\u0015\u0003\u00dc&\u00f5\u0006\u0004\u0010\u00f4\u0016\u00f7\u00e7 \r\u0004\u00f6\u0016\u00f8\u0010\u00f2\u00ea \u00fc\u0013\u00f2\u0014\n\u00ce(\u000c\u00f6\u0001\u0014\u00fe\u0006\u00fa\u00ff\u0011\u00f6\u0016\u00f8\u0010\u00f2\u00ea \u00fc\u0013\u00f2\u0014\n\u00da\u0014\u0016\u00f7\u00e0*\u00fc\u000b\u00fb\u000c\t\u0002\u0001\u0012\u00d2/\u0001\u0006\u0002\u0002\u00fa\u000c\t\u00e3(\u00fa\u00f8\u00ee\u000b\u00eb\u000b\u0006\u00f5\u0006\u00e2,\u00f8\u0015\u0003\u000f\u0001\u00c55\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00c0=\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c6\u0015\u0008\u001e\u00d3:\u00ee\u00f4\n\u00dcL5\u0015\u0003\u00f5\u0012\u0002\u00bf7\u000f\u0001\u00c55\u0012\u0003\u0006\u00f6\t\u0010\u00ef\u0010\u00c0=\u0008\t\u00f4\u0010\u00ff\u00f6\u000e\u00c69\u0003\u0000\u0004\u00d3\u0006\u0004\u0003\u0005\u00fd\u0003\u0007\u00fe\u00060\u0002\u0004\u00ce\u00ee\n\u00ec\u000bI\u0004\u00b4I\u00fe\u000e\u0003\u00f9\u0002\u0005\u000b\u000b\u00b0O\u00fc\u0004\u0011\u00b8\u0001\u0012\u00dc\u001b\u0002\u0008\u00fb\u0016\u00f8\t\u0002\u00e3\u001a\u0012\u0006\u00fb\u0006\u00fc\u0001\u0012\u00d25\u0000\u0003\u00f6\u000c\u00f8\u0019\u00d3-\u00ff\u00c8\u0001\u0002\t\u000f/\u00f8\u0004"

    const-string v4, "ISO-8859-1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v2, Lcom/appsflyer/internal/AFa1hSDK;->$$a:[B

    const/16 v1, 0xf6

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$$b:I

    sget v1, Lcom/appsflyer/internal/AFa1hSDK;->$10:I

    and-int/lit8 v2, v1, 0x2d

    or-int/lit8 v1, v1, 0x2d

    add-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFa1hSDK;->$11:I

    rem-int/2addr v2, v0

    if-nez v2, :cond_0

    const/16 v0, 0x15

    div-int/2addr v0, v4

    :cond_0
    return-void
.end method
