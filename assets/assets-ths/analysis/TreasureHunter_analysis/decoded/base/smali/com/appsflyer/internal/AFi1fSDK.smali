.class public Lcom/appsflyer/internal/AFi1fSDK;
.super Ljava/lang/Object;


# static fields
.field private static final $$a:[B = null

.field private static final $$b:I = 0x0

.field private static $10:I = 0x0

.field private static $11:I = 0x1

.field private static $12:I = 0x0

.field private static $13:I = 0x1

.field private static afDebugLog:J

.field private static afErrorLog:I

.field private static afInfoLog:J

.field private static afLogForce:[B

.field private static afRDLog:I

.field private static afVerboseLog:I

.field private static d:Ljava/lang/Object;

.field private static e:Ljava/lang/Object;

.field private static force:J

.field private static i:[B

.field public static final registerClient:Ljava/util/Map;

.field private static unregisterClient:[B

.field private static v:I

.field public static final w:Ljava/util/Map;


# direct methods
.method private static $$c(IIS)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x2

    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$12:I

    add-int/lit8 v1, v1, 0x23

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$13:I

    rem-int/2addr v1, v0

    const/4 v2, -0x1

    if-nez v1, :cond_0

    mul-int/lit8 p0, p0, 0x57

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    add-int/lit8 p1, p1, 0x6

    add-int/lit8 p2, p2, 0x3d

    new-array v3, p0, [B

    add-int/lit8 p0, p0, 0x29

    if-nez v1, :cond_2

    goto :goto_0

    :cond_0
    rsub-int/lit8 v1, p0, 0x31

    sget-object v3, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    add-int/lit8 p1, p1, 0x21

    add-int/lit8 p2, p2, 0x4

    new-array v1, v1, [B

    rsub-int/lit8 p0, p0, 0x30

    move-object v5, v3

    if-nez v3, :cond_1

    move-object v3, v1

    move-object v1, v5

    :goto_0
    move p1, p0

    move-object v4, v3

    move v3, v2

    move-object v2, v1

    move v1, p2

    goto :goto_2

    :cond_1
    move-object v3, v1

    move-object v1, v5

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    int-to-byte v4, p1

    aput-byte v4, v3, v2

    if-ne v2, p0, :cond_4

    new-instance p0, Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, v3, p1}, Ljava/lang/String;-><init>([BI)V

    sget p1, Lcom/appsflyer/internal/AFi1fSDK;->$13:I

    add-int/lit8 p1, p1, 0x73

    rem-int/lit16 p2, p1, 0x80

    sput p2, Lcom/appsflyer/internal/AFi1fSDK;->$12:I

    rem-int/2addr p1, v0

    if-nez p1, :cond_3

    return-object p0

    :cond_3
    const/4 p0, 0x0

    throw p0

    :cond_4
    add-int/lit8 p2, p2, 0x1

    aget-byte v4, v1, p2

    move v5, p1

    move p1, p0

    move p0, v5

    move-object v5, v1

    move v1, p2

    move p2, v4

    move-object v4, v3

    move v3, v2

    move-object v2, v5

    :goto_2
    neg-int p2, p2

    add-int/2addr p0, p2

    move p2, p1

    move p1, p0

    move p0, p2

    move p2, v1

    move-object v1, v2

    move v2, v3

    move-object v3, v4

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 60

    const-class v1, [B

    invoke-static {}, Lcom/appsflyer/internal/AFi1fSDK;->init$0()V

    const/16 v0, 0x1a

    .line 2000
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v3, 0x1c4

    aget-byte v4, v2, v3

    int-to-byte v4, v4

    const/16 v5, 0x110

    aget-byte v5, v2, v5

    int-to-byte v5, v5

    const/16 v6, 0x10

    aget-byte v6, v2, v6

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v5, 0x196

    aget-byte v6, v2, v5

    int-to-byte v6, v6

    const/16 v7, 0xcd

    aget-byte v7, v2, v7

    int-to-byte v7, v7

    const/16 v8, 0x26

    aget-byte v8, v2, v8

    int-to-short v8, v8

    invoke-static {v6, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-virtual {v4, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_51

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    long-to-int v4, v8

    not-int v8, v4

    const v9, 0x3fc6c761

    or-int/2addr v8, v9

    not-int v8, v8

    const v11, 0x290014

    or-int/2addr v8, v11

    mul-int/lit8 v8, v8, 0x62

    const v11, 0x2c45cf96

    add-int/2addr v11, v8

    not-int v8, v4

    const v12, 0x28ebc135

    xor-int v13, v12, v8

    and-int/2addr v8, v12

    or-int/2addr v8, v13

    not-int v8, v8

    or-int/2addr v8, v9

    const v9, -0x28ebc136

    xor-int v12, v9, v4

    and-int/2addr v9, v4

    or-int/2addr v9, v12

    not-int v9, v9

    xor-int v12, v8, v9

    and-int/2addr v8, v9

    or-int/2addr v8, v12

    mul-int/lit8 v8, v8, -0x31

    or-int v9, v11, v8

    shl-int/2addr v9, v7

    xor-int/2addr v8, v11

    sub-int/2addr v9, v8

    const v8, 0x3fc6c761

    xor-int v11, v8, v4

    and-int/2addr v4, v8

    or-int/2addr v4, v11

    not-int v4, v4

    const v8, 0x28c2c121

    xor-int v11, v4, v8

    and-int/2addr v4, v8

    or-int/2addr v4, v11

    mul-int/lit8 v4, v4, 0x31

    neg-int v4, v4

    neg-int v4, v4

    not-int v4, v4

    sub-int/2addr v9, v4

    sub-int/2addr v9, v7

    const v4, -0x6963b83c

    not-int v8, v0

    or-int/2addr v4, v8

    not-int v8, v4

    const v11, -0x40a98d77

    xor-int v12, v11, v8

    and-int/2addr v8, v11

    or-int/2addr v8, v12

    mul-int/lit16 v12, v8, 0x207

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    long-to-int v13, v13

    const v14, 0x26649

    mul-int/2addr v8, v14

    mul-int/lit16 v14, v9, -0x12d

    add-int/2addr v8, v14

    not-int v14, v12

    not-int v15, v13

    xor-int v16, v14, v15

    and-int/2addr v15, v14

    or-int v15, v16, v15

    xor-int v16, v15, v9

    and-int/2addr v15, v9

    or-int v15, v16, v15

    not-int v15, v15

    or-int v16, v12, v9

    move/from16 v17, v3

    or-int v3, v16, v13

    not-int v3, v3

    xor-int v16, v15, v3

    and-int/2addr v3, v15

    or-int v3, v16, v3

    mul-int/lit16 v3, v3, -0x12e

    neg-int v3, v3

    neg-int v3, v3

    not-int v3, v3

    sub-int/2addr v8, v3

    sub-int/2addr v8, v7

    xor-int v3, v14, v9

    and-int/2addr v14, v9

    or-int/2addr v3, v14

    xor-int v14, v3, v13

    and-int/2addr v3, v13

    or-int/2addr v3, v14

    not-int v3, v3

    mul-int/lit16 v3, v3, -0x25c

    neg-int v3, v3

    neg-int v3, v3

    and-int v14, v8, v3

    or-int/2addr v3, v8

    add-int/2addr v14, v3

    not-int v3, v9

    xor-int v8, v3, v12

    and-int/2addr v3, v12

    or-int/2addr v3, v8

    not-int v3, v3

    or-int v8, v9, v13

    not-int v8, v8

    xor-int v9, v3, v8

    and-int/2addr v3, v8

    or-int/2addr v3, v9

    mul-int/lit16 v3, v3, 0x12e

    xor-int v8, v14, v3

    and-int/2addr v3, v14

    shl-int/2addr v3, v7

    add-int/2addr v8, v3

    xor-int v3, v4, v11

    and-int/2addr v4, v11

    or-int/2addr v3, v4

    not-int v3, v3

    const v4, -0x880545

    xor-int v9, v4, v0

    and-int/2addr v4, v0

    or-int/2addr v4, v9

    not-int v4, v4

    xor-int v9, v3, v4

    and-int/2addr v3, v4

    or-int/2addr v3, v9

    mul-int/lit16 v4, v3, -0x207

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    long-to-int v9, v12

    const v12, -0x14e83

    mul-int/2addr v3, v12

    mul-int/lit16 v12, v8, -0xa3

    not-int v12, v12

    sub-int/2addr v3, v12

    sub-int/2addr v3, v7

    not-int v12, v9

    xor-int v13, v12, v8

    and-int/2addr v12, v8

    or-int/2addr v12, v13

    not-int v12, v12

    xor-int v13, v4, v12

    and-int/2addr v12, v4

    or-int/2addr v12, v13

    mul-int/lit16 v12, v12, -0x148

    or-int v13, v3, v12

    shl-int/2addr v13, v7

    xor-int/2addr v3, v12

    sub-int/2addr v13, v3

    xor-int v3, v4, v9

    and-int v12, v4, v9

    or-int/2addr v3, v12

    mul-int/lit16 v3, v3, 0xa4

    add-int/2addr v13, v3

    not-int v3, v4

    not-int v12, v8

    xor-int v14, v3, v12

    and-int/2addr v3, v12

    or-int/2addr v3, v14

    not-int v3, v3

    xor-int v14, v12, v9

    and-int/2addr v12, v9

    or-int/2addr v12, v14

    not-int v12, v12

    xor-int v14, v3, v12

    and-int/2addr v3, v12

    or-int/2addr v3, v14

    not-int v9, v9

    xor-int v12, v9, v4

    and-int/2addr v4, v9

    or-int/2addr v4, v12

    xor-int v9, v4, v8

    and-int/2addr v4, v8

    or-int/2addr v4, v9

    not-int v4, v4

    xor-int v8, v3, v4

    and-int/2addr v3, v4

    or-int/2addr v3, v8

    mul-int/lit16 v3, v3, 0xa4

    not-int v3, v3

    sub-int/2addr v13, v3

    sub-int/2addr v13, v7

    xor-int v3, v11, v0

    and-int/2addr v0, v11

    or-int/2addr v0, v3

    not-int v0, v0

    const v3, 0x6963b83b

    xor-int v4, v3, v0

    and-int/2addr v0, v3

    or-int/2addr v0, v4

    mul-int/lit16 v0, v0, 0x207

    add-int/2addr v13, v0

    if-nez v13, :cond_0

    return-void

    :cond_0
    const-wide v3, -0x1a2db5c47cac7b16L    # -3.03578070973379E182

    sput-wide v3, Lcom/appsflyer/internal/AFi1fSDK;->afDebugLog:J

    const v0, -0x7cac7b16

    sput v0, Lcom/appsflyer/internal/AFi1fSDK;->afRDLog:I

    const/4 v3, 0x3

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->afVerboseLog:I

    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->afLogForce:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->registerClient:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->w:Ljava/util/Map;

    const/16 v0, 0x1b

    :try_start_1
    aget-byte v0, v2, v0

    int-to-byte v0, v0

    const/16 v4, 0x52

    aget-byte v8, v2, v4

    int-to-byte v8, v8

    const/16 v9, 0x120

    aget-byte v9, v2, v9

    int-to-short v9, v9

    invoke-static {v0, v8, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v8

    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    const/16 v9, 0xf0

    if-nez v0, :cond_1

    aget-byte v0, v2, v9

    int-to-byte v0, v0

    aget-byte v11, v2, v4

    int-to-byte v11, v11

    const/16 v12, 0x456

    aget-byte v12, v2, v12

    int-to-short v12, v12

    invoke-static {v0, v11, v12}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_15

    goto :goto_0

    :cond_1
    move-object v0, v6

    :goto_0
    const/16 v11, 0x120

    const/16 v12, 0x3b9

    const/16 v13, 0x28

    const/16 v14, 0x1ab

    .line 3000
    :try_start_2
    aget-byte v11, v2, v11

    int-to-byte v11, v11

    const/16 v15, 0x110

    aget-byte v15, v2, v15
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    int-to-byte v15, v15

    move/from16 v16, v4

    :try_start_3
    aget-byte v4, v2, v13

    int-to-short v4, v4

    invoke-static {v11, v15, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v11, 0x235

    aget-byte v11, v2, v11

    int-to-byte v11, v11

    aget-byte v2, v2, v16

    int-to-byte v2, v2

    const/16 v15, 0x5c

    int-to-short v15, v15

    invoke-static {v11, v2, v15}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    new-array v11, v10, [Ljava/lang/Class;

    invoke-virtual {v4, v2, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    move-object v4, v6

    check-cast v4, [Ljava/lang/Object;

    invoke-virtual {v2, v6, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-eqz v2, :cond_2

    :catch_0
    move/from16 v20, v9

    goto :goto_1

    :catch_1
    move/from16 v16, v4

    :catch_2
    move-object v2, v6

    :cond_2
    :try_start_4
    sget-object v4, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v11, v4, v17

    int-to-byte v11, v11

    const/16 v15, 0x110

    aget-byte v15, v4, v15
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    int-to-byte v15, v15

    xor-int/lit8 v18, v15, 0x2d

    and-int/lit8 v19, v15, 0x2d

    move/from16 v20, v9

    or-int v9, v18, v19

    int-to-short v9, v9

    :try_start_5
    invoke-static {v11, v15, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aget-byte v11, v4, v12

    int-to-byte v11, v11

    aget-byte v4, v4, v14

    int-to-byte v4, v4

    const/16 v15, 0x82

    int-to-short v15, v15

    invoke-static {v11, v4, v15}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    new-array v11, v10, [Ljava/lang/Class;

    invoke-virtual {v9, v4, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    move-object v9, v6

    check-cast v9, [Ljava/lang/Object;

    invoke-virtual {v4, v6, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    :catch_3
    :goto_1
    const/16 v4, 0x2f1

    if-eqz v2, :cond_3

    .line 0
    :try_start_6
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    sget-object v11, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v15, v11, v4

    int-to-byte v15, v15

    aget-byte v11, v11, v14
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    int-to-byte v11, v11

    move/from16 v18, v4

    const/16 v4, 0x96

    int-to-short v4, v4

    :try_start_7
    invoke-static {v15, v11, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    move-object v11, v6

    check-cast v11, [Ljava/lang/Class;

    invoke-virtual {v9, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    move-object v9, v6

    check-cast v9, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_3

    :catch_4
    :goto_2
    move-object v4, v6

    goto :goto_3

    :catch_5
    :cond_3
    move/from16 v18, v4

    goto :goto_2

    :goto_3
    if-eqz v2, :cond_4

    :try_start_8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    sget-object v11, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v15, 0xab

    aget-byte v15, v11, v15

    int-to-byte v15, v15

    aget-byte v11, v11, v14
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    int-to-byte v11, v11

    move/from16 v19, v12

    const/16 v12, 0xa0

    int-to-short v12, v12

    :try_start_9
    invoke-static {v15, v11, v12}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v11

    move-object v12, v6

    check-cast v12, [Ljava/lang/Class;

    invoke-virtual {v9, v11, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    move-object v11, v6

    check-cast v11, [Ljava/lang/Object;

    invoke-virtual {v9, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_5

    :catch_6
    :goto_4
    move-object v9, v6

    goto :goto_5

    :catch_7
    :cond_4
    move/from16 v19, v12

    goto :goto_4

    :goto_5
    if-eqz v2, :cond_5

    :try_start_a
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    sget-object v12, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v15, v12, v18

    int-to-byte v15, v15

    aget-byte v12, v12, v14
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    int-to-byte v12, v12

    move/from16 v21, v13

    const/16 v13, 0xae

    int-to-short v13, v13

    :try_start_b
    invoke-static {v15, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v12

    move-object v13, v6

    check-cast v13, [Ljava/lang/Class;

    invoke-virtual {v11, v12, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    move-object v12, v6

    check-cast v12, [Ljava/lang/Object;

    invoke-virtual {v11, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    goto :goto_7

    :catch_8
    :goto_6
    move-object v2, v6

    goto :goto_7

    :catch_9
    :cond_5
    move/from16 v21, v13

    goto :goto_6

    :goto_7
    if-eqz v4, :cond_6

    :goto_8
    const/16 v22, 0x5b

    goto :goto_9

    :cond_6
    if-nez v0, :cond_7

    move-object v4, v6

    goto :goto_8

    :cond_7
    :try_start_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v12, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v13, v12, v18

    int-to-byte v13, v13

    const/16 v15, 0x165

    aget-byte v15, v12, v15

    int-to-byte v15, v15

    const/16 v22, 0x5b

    const/16 v11, 0xb8

    int-to-short v11, v11

    invoke-static {v13, v15, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_15

    :try_start_d
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v4, v12, v22

    int-to-byte v4, v4

    const/16 v11, 0x49

    int-to-byte v11, v11

    const/16 v12, 0xc2

    int-to-short v12, v12

    invoke-static {v4, v11, v12}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    new-array v11, v7, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v10

    invoke-virtual {v4, v11}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_50

    :goto_9
    const/4 v11, 0x2

    if-eqz v2, :cond_8

    move/from16 v24, v5

    move/from16 v23, v14

    goto :goto_a

    :cond_8
    :try_start_e
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v2, 0x37a

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v12, 0x49

    int-to-byte v12, v12

    xor-int/lit16 v13, v12, 0x84

    and-int/lit16 v15, v12, 0x84

    or-int/2addr v13, v15

    int-to-short v13, v13

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_15

    :try_start_f
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v13, 0xb0

    aget-byte v13, v0, v13

    int-to-byte v13, v13

    const/16 v15, 0xda

    int-to-short v15, v15

    invoke-static {v13, v12, v15}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    aget-byte v15, v0, v18

    int-to-byte v15, v15

    move/from16 v23, v14

    aget-byte v14, v0, v23

    int-to-byte v14, v14

    move/from16 v24, v5

    const/16 v5, 0xe9

    int-to-short v5, v5

    invoke-static {v15, v14, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    new-array v14, v7, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v14, v10

    invoke-virtual {v13, v5, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4f

    sget v5, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    or-int/lit8 v13, v5, 0x1b

    shl-int/2addr v13, v7

    xor-int/lit8 v5, v5, 0x1b

    sub-int/2addr v13, v5

    rem-int/lit16 v5, v13, 0x80

    sput v5, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v13, v11

    :try_start_10
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    aget-byte v0, v0, v22

    int-to-byte v0, v0

    const/16 v5, 0xc2

    int-to-short v5, v5

    invoke-static {v0, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v5, v7, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    aput-object v12, v5, v10

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4e

    :goto_a
    if-nez v9, :cond_a

    if-eqz v4, :cond_a

    :try_start_11
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v5, 0x2ce

    aget-byte v5, v0, v5

    int-to-byte v5, v5

    aget-byte v9, v0, v16

    int-to-byte v9, v9

    xor-int/lit16 v12, v9, 0xb1

    and-int/lit16 v13, v9, 0xb1

    or-int/2addr v12, v13

    int-to-short v12, v12

    invoke-static {v5, v9, v12}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_15

    :try_start_12
    new-array v9, v11, [Ljava/lang/Object;

    aput-object v5, v9, v7

    aput-object v4, v9, v10

    aget-byte v5, v0, v22

    int-to-byte v5, v5

    const/16 v12, 0x49

    int-to-byte v12, v12

    const/16 v13, 0xc2

    int-to-short v13, v13

    invoke-static {v5, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-array v14, v11, [Ljava/lang/Class;

    aget-byte v0, v0, v22

    int-to-byte v0, v0

    invoke-static {v0, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aput-object v0, v14, v10

    const-class v0, Ljava/lang/String;

    aput-object v0, v14, v7

    invoke-virtual {v5, v14}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    goto :goto_b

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
    :goto_b
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v5, v0, v22

    int-to-byte v5, v5

    const/16 v12, 0x49

    int-to-byte v12, v12

    const/16 v13, 0xc2

    int-to-short v13, v13

    invoke-static {v5, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/4 v14, 0x7

    invoke-static {v5, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    aput-object v6, v5, v10

    aput-object v9, v5, v7

    aput-object v4, v5, v11

    aput-object v2, v5, v3

    const/4 v14, 0x4

    aput-object v9, v5, v14

    const/4 v9, 0x5

    aput-object v4, v5, v9

    const/4 v4, 0x6

    aput-object v2, v5, v4

    const/4 v2, 0x7

    new-array v2, v2, [Z

    fill-array-data v2, :array_1

    const/4 v15, 0x7

    new-array v15, v15, [Z

    fill-array-data v15, :array_2

    move/from16 v25, v10

    const/4 v10, 0x7

    move/from16 v26, v14

    new-array v14, v10, [Z

    aput-boolean v25, v14, v25

    aput-boolean v25, v14, v7

    aput-boolean v7, v14, v11

    aput-boolean v7, v14, v3

    aput-boolean v25, v14, v26

    aput-boolean v7, v14, v9

    aput-boolean v7, v14, v4
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_15

    const/16 v27, 0x3c2

    const/16 v10, 0x15

    move/from16 v28, v4

    :try_start_14
    aget-byte v4, v0, v27

    int-to-byte v4, v4

    const/16 v27, 0x110

    aget-byte v3, v0, v27
    :try_end_14
    .catch Ljava/lang/ClassNotFoundException; {:try_start_14 .. :try_end_14} :catch_a
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_15

    int-to-byte v3, v3

    xor-int/lit16 v9, v3, 0xbc

    move/from16 v30, v11

    and-int/lit16 v11, v3, 0xbc

    or-int/2addr v9, v11

    int-to-short v9, v9

    :try_start_15
    invoke-static {v4, v3, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v4, 0x325

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    const/16 v9, 0xc1

    aget-byte v0, v0, v9

    int-to-byte v0, v0

    const/16 v9, 0x113

    int-to-short v9, v9

    invoke-static {v4, v0, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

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

    move v3, v7

    goto :goto_c

    :cond_b
    move/from16 v3, v25

    :goto_c
    const/16 v4, 0x1d

    if-ne v0, v4, :cond_c

    goto :goto_d

    :cond_c
    const/16 v4, 0x1a

    if-lt v0, v4, :cond_d

    move v4, v7

    goto :goto_e

    :cond_d
    :goto_d
    move/from16 v4, v25

    :goto_e
    :try_start_16
    aput-boolean v4, v14, v25
    :try_end_16
    .catch Ljava/lang/ClassNotFoundException; {:try_start_16 .. :try_end_16} :catch_c
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_15

    if-lt v0, v10, :cond_e

    sget v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    add-int/lit8 v4, v4, 0x7b

    rem-int/lit16 v9, v4, 0x80

    sput v9, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/lit8 v4, v4, 0x2

    move v4, v7

    goto :goto_f

    :cond_e
    move/from16 v4, v25

    :goto_f
    :try_start_17
    aput-boolean v4, v14, v7

    if-lt v0, v10, :cond_f

    move v0, v7

    goto :goto_10

    :cond_f
    move/from16 v0, v25

    :goto_10
    aput-boolean v0, v14, v26
    :try_end_17
    .catch Ljava/lang/ClassNotFoundException; {:try_start_17 .. :try_end_17} :catch_c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_15

    rem-int v11, v30, v30

    goto :goto_11

    :catch_a
    move/from16 v30, v11

    :catch_b
    move/from16 v3, v25

    :catch_c
    :goto_11
    rem-int v11, v30, v30

    move/from16 v4, v25

    move v9, v4

    :goto_12
    if-nez v4, :cond_5b

    const/16 v0, 0x9

    if-ge v9, v0, :cond_5b

    :try_start_18
    aget-boolean v0, v14, v9
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_15

    if-eqz v0, :cond_5a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/16 v31, 0x1fa

    :try_start_19
    aget-boolean v32, v2, v9

    aget-object v0, v5, v9

    aget-boolean v33, v15, v9
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_4c

    if-eqz v32, :cond_14

    if-eqz v0, :cond_11

    .line 4000
    :try_start_1a
    sget-object v34, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_3

    move/from16 v35, v10

    :try_start_1b
    aget-byte v10, v34, v22

    int-to-byte v10, v10

    invoke-static {v10, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2

    const/16 v36, -0x2

    :try_start_1c
    aget-byte v11, v34, v25

    int-to-byte v11, v11

    aget-byte v7, v34, v16

    int-to-byte v7, v7

    const/16 v6, 0x119

    int-to-short v6, v6

    invoke-static {v11, v7, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v10, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_1

    if-eqz v6, :cond_12

    goto/16 :goto_15

    :catchall_1
    move-exception v0

    goto :goto_14

    :catchall_2
    move-exception v0

    goto :goto_13

    :catchall_3
    move-exception v0

    move/from16 v35, v10

    :goto_13
    const/16 v36, -0x2

    :goto_14
    :try_start_1d
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v6

    if-eqz v6, :cond_10

    throw v6

    :cond_10
    throw v0

    :cond_11
    move/from16 v35, v10

    const/16 v36, -0x2

    :cond_12
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v10, v7, v35

    neg-int v10, v10

    int-to-byte v10, v10

    aget-byte v11, v7, v20
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_5

    int-to-byte v11, v11

    move-object/from16 v38, v1

    const/16 v1, 0x120

    int-to-short v1, v1

    :try_start_1e
    invoke-static {v10, v11, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20f

    aget-byte v1, v7, v1

    int-to-byte v1, v1

    const/16 v6, 0xf

    aget-byte v6, v7, v6

    int-to-byte v6, v6

    const/16 v10, 0x124

    int-to-short v10, v10

    invoke-static {v1, v6, v10}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_f

    :try_start_1f
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v1, v7, v31

    int-to-byte v1, v1

    shl-int/lit8 v6, v12, 0x2

    int-to-short v6, v6

    invoke-static {v1, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v7, v25

    invoke-virtual {v1, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_4

    :catchall_4
    move-exception v0

    :try_start_20
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_13

    throw v1

    :cond_13
    throw v0

    :catchall_5
    move-exception v0

    move-object/from16 v38, v1

    goto/16 :goto_1f

    :cond_14
    move/from16 v35, v10

    const/16 v36, -0x2

    :goto_15
    move-object/from16 v38, v1

    if-eqz v32, :cond_2a

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_f

    .line 0
    sget v6, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    or-int/lit8 v7, v6, 0x25

    const/16 v37, 0x1

    shl-int/lit8 v7, v7, 0x1

    xor-int/lit8 v6, v6, 0x25

    sub-int/2addr v7, v6

    rem-int/lit16 v6, v7, 0x80

    sput v6, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/lit8 v7, v7, 0x2

    if-nez v7, :cond_15

    rem-int v6, v26, v26

    .line 4000
    :cond_15
    :try_start_21
    sget-object v6, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v7, 0xb0

    aget-byte v7, v6, v7

    int-to-byte v7, v7

    const/16 v10, 0xda

    int-to-short v10, v10

    invoke-static {v7, v12, v10}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/16 v10, 0x141

    aget-byte v10, v6, v10

    int-to-byte v10, v10

    aget-byte v6, v6, v16

    int-to-byte v6, v6

    const/16 v11, 0x136

    int-to-short v11, v11

    invoke-static {v10, v6, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    invoke-virtual {v7, v6, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v10, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_e

    const-wide/32 v10, -0x52c407dc

    xor-long/2addr v6, v10

    :try_start_22
    invoke-virtual {v1, v6, v7}, Ljava/util/Random;->setSeed(J)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_16
    if-nez v6, :cond_28

    .line 0
    sget v39, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    and-int/lit8 v40, v39, 0x6f

    or-int/lit8 v39, v39, 0x6f

    move-object/from16 v41, v2

    add-int v2, v40, v39

    move/from16 v39, v3

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_16

    const/16 v2, 0x4b

    :try_start_23
    div-int/lit8 v2, v2, 0x0
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_6

    if-nez v7, :cond_17

    goto :goto_17

    :catchall_6
    move-exception v0

    goto/16 :goto_20

    :cond_16
    if-nez v7, :cond_17

    :goto_17
    move/from16 v2, v28

    goto :goto_18

    :cond_17
    if-nez v10, :cond_18

    const/4 v2, 0x5

    goto :goto_18

    :cond_18
    if-nez v11, :cond_19

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move/from16 v2, v26

    goto :goto_18

    :cond_19
    const/4 v2, 0x3

    .line 4000
    :goto_18
    :try_start_24
    new-instance v3, Ljava/lang/StringBuilder;
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_6

    move/from16 v42, v4

    move-object/from16 v40, v5

    :try_start_25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-int v4, v4

    mul-int/lit16 v5, v2, 0x198

    const/16 v43, -0x32d

    xor-int v44, v43, v5

    and-int v5, v43, v5

    const/16 v37, 0x1

    shl-int/lit8 v5, v5, 0x1

    add-int v44, v44, v5

    not-int v5, v2

    xor-int/lit8 v43, v5, 0x1

    and-int/lit8 v45, v5, 0x1

    move/from16 v46, v5

    or-int v5, v43, v45

    not-int v5, v5

    xor-int/lit8 v43, v4, 0x1

    and-int/lit8 v45, v4, 0x1

    move/from16 v47, v5

    or-int v5, v43, v45

    not-int v5, v5

    xor-int v43, v47, v5

    and-int v45, v47, v5

    move/from16 v47, v5

    or-int v5, v43, v45

    mul-int/lit16 v5, v5, -0x32e

    and-int v43, v44, v5

    or-int v5, v44, v5

    add-int v43, v43, v5

    not-int v5, v4

    xor-int v44, v46, v5

    and-int v5, v46, v5

    or-int v5, v44, v5

    not-int v5, v5

    xor-int v44, v36, v2

    and-int v45, v36, v2

    move/from16 v46, v4

    or-int v4, v44, v45

    move/from16 v44, v5

    not-int v5, v4

    xor-int v45, v44, v5

    and-int v5, v44, v5

    or-int v5, v45, v5

    xor-int v44, v5, v47

    and-int v5, v5, v47

    or-int v5, v44, v5

    mul-int/lit16 v5, v5, 0x197

    add-int v43, v43, v5

    not-int v4, v4

    xor-int v5, v36, v46

    and-int v44, v36, v46

    or-int v5, v5, v44

    not-int v5, v5

    or-int/2addr v4, v5

    xor-int v5, v2, v46

    and-int v44, v2, v46

    or-int v5, v5, v44

    not-int v5, v5

    xor-int v44, v4, v5

    and-int/2addr v4, v5

    or-int v4, v44, v4

    mul-int/lit16 v4, v4, 0x197

    neg-int v4, v4

    neg-int v4, v4

    not-int v4, v4

    sub-int v43, v43, v4

    const/16 v37, 0x1

    add-int/lit8 v4, v43, -0x1

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v4, 0x2e

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move/from16 v4, v25

    :goto_19
    if-ge v4, v2, :cond_1c

    if-eqz v33, :cond_1b

    const/16 v5, 0x1a

    invoke-virtual {v1, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    invoke-virtual {v1}, Ljava/util/Random;->nextBoolean()Z

    move-result v43

    if-eqz v43, :cond_1a

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-int v6, v6

    mul-int/lit16 v7, v5, 0x173

    add-int/lit16 v7, v7, 0x5e33

    move/from16 v45, v2

    not-int v2, v6

    const/16 v46, -0x42

    xor-int v47, v46, v2

    and-int v48, v46, v2

    move/from16 v49, v2

    or-int v2, v47, v48

    not-int v2, v2

    move/from16 v47, v2

    not-int v2, v5

    xor-int v48, v2, v6

    and-int/2addr v2, v6

    or-int v2, v48, v2

    not-int v2, v2

    xor-int v48, v47, v2

    and-int v2, v47, v2

    or-int v2, v48, v2

    mul-int/lit16 v2, v2, -0x172

    neg-int v2, v2

    neg-int v2, v2

    xor-int v47, v7, v2

    and-int/2addr v2, v7

    const/16 v37, 0x1

    shl-int/lit8 v2, v2, 0x1

    add-int v47, v47, v2

    not-int v2, v5

    xor-int v7, v2, v49

    and-int v2, v2, v49

    or-int/2addr v2, v7

    not-int v2, v2

    xor-int v7, v46, v6

    and-int v6, v46, v6

    or-int/2addr v6, v7

    not-int v6, v6

    xor-int v7, v2, v6

    and-int/2addr v2, v6

    or-int/2addr v2, v7

    xor-int/lit8 v6, v5, 0x41

    and-int/lit8 v5, v5, 0x41

    or-int/2addr v5, v6

    not-int v6, v5

    or-int/2addr v2, v6

    mul-int/lit16 v2, v2, -0x172

    neg-int v2, v2

    neg-int v2, v2

    and-int v6, v47, v2

    or-int v2, v47, v2

    add-int/2addr v6, v2

    not-int v2, v5

    mul-int/lit16 v2, v2, 0x172

    neg-int v2, v2

    neg-int v2, v2

    and-int v5, v6, v2

    or-int/2addr v2, v6

    goto :goto_1a

    :cond_1a
    move/from16 v45, v2

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    neg-int v2, v5

    neg-int v2, v2

    and-int/lit8 v5, v2, 0x60

    or-int/lit8 v2, v2, 0x60

    :goto_1a
    add-int/2addr v5, v2

    int-to-char v2, v5

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object/from16 v48, v1

    goto :goto_1b

    :cond_1b
    move/from16 v45, v2

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-int v5, v5

    mul-int/lit8 v6, v2, 0x2e

    const v7, 0x5c000

    add-int/2addr v6, v7

    not-int v7, v5

    const/16 v46, -0x2001

    xor-int v47, v46, v7

    and-int v7, v46, v7

    or-int v7, v47, v7

    not-int v7, v7

    xor-int v47, v2, v7

    and-int/2addr v7, v2

    or-int v7, v47, v7

    mul-int/lit8 v7, v7, -0x5a

    neg-int v7, v7

    neg-int v7, v7

    and-int v47, v6, v7

    or-int/2addr v6, v7

    add-int v47, v47, v6

    or-int v6, v46, v5

    not-int v6, v6

    xor-int/lit16 v7, v2, 0x2000

    move-object/from16 v48, v1

    and-int/lit16 v1, v2, 0x2000

    or-int/2addr v1, v7

    not-int v1, v1

    xor-int v7, v6, v1

    and-int/2addr v1, v6

    or-int/2addr v1, v7

    mul-int/lit8 v1, v1, -0x2d

    add-int v47, v47, v1

    not-int v1, v2

    xor-int v6, v1, v5

    and-int/2addr v1, v5

    or-int/2addr v1, v6

    not-int v1, v1

    xor-int v6, v46, v1

    and-int v1, v46, v1

    or-int/2addr v1, v6

    not-int v5, v5

    xor-int v6, v5, v2

    and-int/2addr v2, v5

    or-int/2addr v2, v6

    not-int v2, v2

    or-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x2d

    neg-int v1, v1

    neg-int v1, v1

    or-int v2, v47, v1

    const/16 v37, 0x1

    shl-int/lit8 v2, v2, 0x1

    xor-int v1, v47, v1

    sub-int/2addr v2, v1

    int-to-char v1, v2

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1b
    and-int/lit8 v1, v4, -0x47

    or-int/lit8 v2, v4, -0x47

    add-int/2addr v1, v2

    and-int/lit8 v2, v1, 0x48

    or-int/lit8 v1, v1, 0x48

    add-int v4, v2, v1

    move-object/from16 v6, v43

    move-object/from16 v7, v44

    move/from16 v2, v45

    move-object/from16 v1, v48

    goto/16 :goto_19

    :cond_1c
    move-object/from16 v48, v1

    move-object/from16 v43, v6

    move-object/from16 v44, v7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_4b

    if-nez v44, :cond_1e

    move/from16 v2, v30

    :try_start_26
    new-array v3, v2, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v1, v3, v37

    aput-object v0, v3, v25

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v1, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    aget-byte v1, v1, v22

    int-to-byte v1, v1

    invoke-static {v1, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v5, v25

    const-class v1, Ljava/lang/String;

    const/16 v37, 0x1

    aput-object v1, v5, v37

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_7

    move-object v7, v1

    move-object/from16 v6, v43

    goto/16 :goto_1e

    :catchall_7
    move-exception v0

    :try_start_27
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1d

    throw v1

    :cond_1d
    throw v0
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_4b

    :cond_1e
    if-nez v10, :cond_20

    const/4 v2, 0x2

    :try_start_28
    new-array v3, v2, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v1, v3, v37

    aput-object v0, v3, v25

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v1, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    aget-byte v1, v1, v22

    int-to-byte v1, v1

    invoke-static {v1, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v5, v25

    const-class v1, Ljava/lang/String;

    const/16 v37, 0x1

    aput-object v1, v5, v37

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_8

    move-object v10, v1

    :goto_1c
    move-object/from16 v6, v43

    :goto_1d
    move-object/from16 v7, v44

    goto/16 :goto_1e

    :catchall_8
    move-exception v0

    :try_start_29
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1f

    throw v1

    :cond_1f
    throw v0
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_4b

    :cond_20
    if-nez v11, :cond_23

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    xor-int/lit8 v3, v2, 0xb

    and-int/lit8 v4, v2, 0xb

    const/16 v37, 0x1

    shl-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    rem-int/lit16 v4, v3, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/4 v4, 0x2

    rem-int/2addr v3, v4

    if-nez v3, :cond_22

    add-int/lit8 v2, v2, 0x55

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v2, v4

    .line 4000
    :try_start_2a
    new-array v2, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v1, v2, v37

    aput-object v0, v2, v25

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v3, v1, v22

    int-to-byte v3, v3

    invoke-static {v3, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    aget-byte v1, v1, v22

    int-to-byte v1, v1

    invoke-static {v1, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    aput-object v1, v5, v25

    const-class v1, Ljava/lang/String;

    const/16 v37, 0x1

    aput-object v1, v5, v37

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_9

    move-object v11, v1

    goto :goto_1c

    :catchall_9
    move-exception v0

    :try_start_2b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_21

    throw v1

    :cond_21
    throw v0

    :cond_22
    const/16 v34, 0x0

    .line 0
    invoke-virtual/range {v34 .. v34}, Ljava/lang/Object;->hashCode()I

    throw v34
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_4b

    :cond_23
    const/4 v4, 0x2

    .line 4000
    :try_start_2c
    new-array v2, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v1, v2, v37

    aput-object v0, v2, v25

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v3, v1, v22

    int-to-byte v3, v3

    invoke-static {v3, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    aget-byte v4, v1, v22

    int-to-byte v4, v4

    invoke-static {v4, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v5, v25

    const-class v4, Ljava/lang/String;

    const/16 v37, 0x1

    aput-object v4, v5, v37

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_d

    :try_start_2d
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    const/16 v4, 0x3c2

    aget-byte v4, v1, v4

    int-to-byte v4, v4

    const/16 v5, 0x146

    int-to-short v5, v5

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    aget-byte v6, v1, v22

    int-to-byte v6, v6

    invoke-static {v6, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v7, v25

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_b

    const/16 v4, 0x3c2

    :try_start_2e
    aget-byte v4, v1, v4

    int-to-byte v4, v4

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aget-byte v5, v1, v35

    neg-int v5, v5

    int-to-byte v5, v5

    aget-byte v1, v1, v16

    int-to-byte v1, v1

    const/16 v6, 0x15d

    int-to-short v6, v6

    invoke-static {v5, v1, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_a

    move-object v6, v2

    goto/16 :goto_1d

    :goto_1e
    move/from16 v3, v39

    move-object/from16 v5, v40

    move-object/from16 v2, v41

    move/from16 v4, v42

    move-object/from16 v1, v48

    const/16 v30, 0x2

    goto/16 :goto_16

    :catchall_a
    move-exception v0

    :try_start_2f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_24

    throw v1

    :cond_24
    throw v0

    :catchall_b
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_25

    throw v1

    :cond_25
    throw v0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_d
    .catchall {:try_start_2f .. :try_end_2f} :catchall_4b

    :catch_d
    move-exception v0

    :try_start_30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v4, v3, v35

    neg-int v4, v4

    int-to-byte v4, v4

    aget-byte v5, v3, v20

    int-to-byte v5, v5

    const/16 v6, 0x161

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20f

    aget-byte v2, v3, v2

    int-to-byte v2, v2

    const/16 v4, 0xf

    aget-byte v4, v3, v4

    int-to-byte v4, v4

    const/16 v5, 0x124

    int-to-short v5, v5

    invoke-static {v2, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_4b

    const/4 v4, 0x2

    :try_start_31
    new-array v2, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v0, v2, v37

    aput-object v1, v2, v25

    aget-byte v0, v3, v31

    int-to-byte v0, v0

    shl-int/lit8 v1, v12, 0x2

    int-to-short v1, v1

    invoke-static {v0, v12, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v25

    const-class v3, Ljava/lang/Throwable;

    const/16 v37, 0x1

    aput-object v3, v1, v37

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_c

    :catchall_c
    move-exception v0

    :try_start_32
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_26

    throw v1

    :cond_26
    throw v0

    :catchall_d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_27

    throw v1

    :cond_27
    throw v0

    :cond_28
    move-object/from16 v43, v6

    move-object/from16 v44, v7

    goto :goto_21

    :catchall_e
    move-exception v0

    move-object/from16 v41, v2

    move/from16 v39, v3

    move/from16 v42, v4

    move-object/from16 v40, v5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_29

    throw v1

    :cond_29
    throw v0

    :catchall_f
    move-exception v0

    :goto_1f
    move-object/from16 v41, v2

    move/from16 v39, v3

    :goto_20
    move/from16 v42, v4

    move-object/from16 v40, v5

    goto/16 :goto_44

    :cond_2a
    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v43, 0x0

    :goto_21
    move-object/from16 v41, v2

    move/from16 v39, v3

    move/from16 v42, v4

    move-object/from16 v40, v5

    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v1, 0x21

    aget-byte v1, v0, v1

    int-to-byte v1, v1

    const/16 v2, 0x165

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v3, 0x165

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/appsflyer/internal/AFi1fSDK;
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_4b

    .line 0
    sget v3, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v3, v3, 0x2f

    rem-int/lit16 v4, v3, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v3, v3, 0x2

    .line 4000
    :try_start_33
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    const-class v4, Ljava/lang/Class;

    aget-byte v5, v0, v18

    int-to-byte v5, v5

    aget-byte v6, v0, v23

    int-to-byte v6, v6

    move-object/from16 v33, v7

    const/16 v7, 0x195

    int-to-short v7, v7

    invoke-static {v5, v6, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v7, v25

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_49

    :try_start_34
    aget-byte v3, v0, v22

    int-to-byte v3, v3

    const/16 v4, 0x19f

    int-to-short v4, v4

    invoke-static {v3, v12, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v4, 0x325

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    aget-byte v5, v0, v23

    int-to-byte v5, v5

    const/16 v6, 0x1aa

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_48

    :try_start_35
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0x20f

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    const/16 v5, 0x21

    aget-byte v5, v0, v5

    int-to-byte v5, v5

    xor-int/lit16 v6, v5, 0x1b0

    and-int/lit16 v7, v5, 0x1b0

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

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
    .catchall {:try_start_35 .. :try_end_35} :catchall_4b

    const/4 v4, 0x5

    :try_start_36
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_47

    :try_start_37
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_4b

    const/16 v2, 0x19d1

    :try_start_38
    new-array v2, v2, [B

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_45

    :try_start_39
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v4, 0x11b

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    const/16 v5, 0x1b0

    int-to-short v5, v5

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v6, 0x1

    new-array v5, v6, [Ljava/lang/Class;

    aget-byte v6, v0, v31

    int-to-byte v6, v6

    const/16 v7, 0x1ca

    int-to-short v7, v7

    invoke-static {v6, v12, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v25

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_43

    :try_start_3a
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    aget-byte v4, v0, v17

    const/4 v6, 0x1

    sub-int/2addr v4, v6

    int-to-byte v4, v4

    const/16 v5, 0x1dc

    int-to-short v5, v5

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    move-object/from16 v44, v2

    new-array v2, v6, [Ljava/lang/Class;

    aget-byte v6, v0, v31

    int-to-byte v6, v6

    invoke-static {v6, v12, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v2, v25

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_42

    :try_start_3b
    filled-new-array/range {v44 .. v44}, [Ljava/lang/Object;

    move-result-object v2

    aget-byte v4, v0, v17

    const/16 v37, 0x1

    add-int/lit8 v4, v4, -0x1

    int-to-byte v4, v4

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aget-byte v6, v0, v25
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_41

    xor-int/lit8 v6, v6, -0x1

    rsub-int/lit8 v6, v6, -0x2

    int-to-byte v6, v6

    const/16 v7, 0x51

    int-to-byte v7, v7

    move-object/from16 v45, v8

    :try_start_3c
    sget v8, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    move-object/from16 v46, v10

    xor-int/lit16 v10, v8, 0x182

    and-int/lit16 v8, v8, 0x182

    or-int/2addr v8, v10

    int-to-short v8, v8

    invoke-static {v6, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    aput-object v38, v8, v25

    invoke-virtual {v4, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_40

    :try_start_3d
    aget-byte v2, v0, v17

    xor-int/lit8 v2, v2, -0x1

    rsub-int/lit8 v2, v2, -0x2

    int-to-byte v2, v2

    invoke-static {v2, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aget-byte v4, v0, v35

    neg-int v4, v4

    int-to-byte v4, v4

    aget-byte v0, v0, v16

    int-to-byte v0, v0

    const/16 v5, 0x15d

    int-to-short v5, v5

    invoke-static {v4, v0, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {v2, v0, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_3f

    const/16 v0, 0x11

    const/16 v1, 0x19af

    move v2, v1

    move v1, v0

    move v0, v2

    move-object v5, v11

    move-object/from16 v2, v44

    move-object/from16 v4, v45

    const/4 v7, 0x0

    :goto_22
    const/4 v6, 0x1

    int-to-long v10, v6

    .line 5000
    :try_start_3e
    array-length v6, v2
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_3e

    move/from16 v8, v25

    :goto_23
    if-ge v8, v6, :cond_2b

    move-object/from16 v44, v5

    :try_start_3f
    aget-byte v5, v2, v8
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_10

    move/from16 v47, v6

    int-to-long v5, v5

    shl-long v48, v10, v28

    add-long v5, v5, v48

    const/16 v48, 0x10

    shl-long v48, v10, v48

    add-long v5, v5, v48

    sub-long v10, v5, v10

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, v44

    move/from16 v6, v47

    goto :goto_23

    :catchall_10
    move-exception v0

    move-object v1, v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    goto/16 :goto_42

    :cond_2b
    move-object/from16 v44, v5

    xor-int/lit16 v5, v1, 0x91

    and-int/lit16 v6, v1, 0x91

    const/16 v37, 0x1

    shl-int/lit8 v6, v6, 0x1

    add-int/2addr v5, v6

    or-int/lit16 v6, v1, 0xd8f

    shl-int/lit8 v6, v6, 0x1

    xor-int/lit16 v8, v1, 0xd8f

    sub-int/2addr v6, v8

    .line 4000
    :try_start_40
    aget-byte v6, v2, v6

    add-int/lit8 v6, v6, -0x59

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    array-length v5, v2
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_3e

    neg-int v6, v1

    and-int v8, v5, v6

    or-int/2addr v5, v6

    add-int/2addr v8, v5

    const/4 v5, 0x3

    :try_start_41
    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v30, 0x2

    aput-object v5, v6, v30

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v37, 0x1

    aput-object v5, v6, v37

    aput-object v2, v6, v25

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v5, 0xc9

    aget-byte v5, v2, v5

    int-to-byte v5, v5

    sget v8, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    move/from16 v47, v1

    xor-int/lit16 v1, v8, 0x18a

    move/from16 v48, v1

    and-int/lit16 v1, v8, 0x18a

    or-int v1, v48, v1

    int-to-short v1, v1

    invoke-static {v5, v12, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    move-object/from16 v48, v2

    const/4 v5, 0x3

    new-array v2, v5, [Ljava/lang/Class;

    aput-object v38, v2, v25

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v37, 0x1

    aput-object v5, v2, v37

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v5, v2, v30

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_3d

    :try_start_42
    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_3e

    if-nez v2, :cond_2d

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    xor-int/lit8 v5, v2, 0x79

    and-int/lit8 v2, v2, 0x79

    const/16 v37, 0x1

    shl-int/lit8 v2, v2, 0x1

    add-int/2addr v5, v2

    rem-int/lit16 v2, v5, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v5, v5, 0x2

    .line 4000
    :try_start_43
    sput-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->force:J

    invoke-static {}, Landroid/view/ViewConfiguration;->getKeyRepeatDelay()I

    move-result v2

    shr-int/lit8 v2, v2, 0x10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-int v5, v5

    mul-int/lit16 v6, v2, 0xc1

    const v10, -0x45e666d8

    add-int/2addr v6, v10

    not-int v10, v5

    not-int v11, v2

    const v49, -0x67d2c4d8

    xor-int v50, v11, v49

    and-int v51, v11, v49

    move-object/from16 v52, v1

    or-int v1, v50, v51

    not-int v1, v1

    xor-int v50, v10, v1

    and-int/2addr v1, v10

    or-int v1, v50, v1

    mul-int/lit16 v1, v1, -0xc0

    and-int v50, v6, v1

    or-int/2addr v1, v6

    add-int v50, v50, v1

    const v1, 0x67d2c4d7

    xor-int v6, v11, v1

    and-int/2addr v1, v11

    or-int/2addr v1, v6

    not-int v1, v1

    not-int v6, v5

    const v51, 0x67d2c4d7

    or-int v6, v51, v6

    not-int v6, v6

    xor-int v53, v1, v6

    and-int/2addr v1, v6

    or-int v1, v53, v1

    mul-int/lit16 v1, v1, -0x180

    xor-int v6, v50, v1

    and-int v1, v50, v1

    const/16 v37, 0x1

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v6, v1

    or-int v1, v11, v51

    xor-int v11, v1, v5

    and-int/2addr v1, v5

    or-int/2addr v1, v11

    not-int v1, v1

    const v11, 0x67d2c4d7

    xor-int v50, v11, v10

    and-int/2addr v10, v11

    or-int v10, v50, v10

    xor-int v11, v10, v2

    and-int/2addr v10, v2

    or-int/2addr v10, v11

    not-int v10, v10

    xor-int v11, v1, v10

    and-int/2addr v1, v10

    or-int/2addr v1, v11

    or-int v2, v2, v49

    xor-int v10, v2, v5

    and-int/2addr v2, v5

    or-int/2addr v2, v10

    not-int v2, v2

    xor-int v5, v1, v2

    and-int/2addr v1, v2

    or-int/2addr v1, v5

    mul-int/lit16 v1, v1, 0xc0

    add-int/2addr v6, v1

    sget-wide v1, Lcom/appsflyer/internal/AFi1fSDK;->force:J

    invoke-static {}, Landroid/os/Process;->getElapsedCpuTime()J

    move-result-wide v10

    const/16 v5, 0x30

    shr-long/2addr v10, v5

    const-wide v49, -0x8b5e08a42b6402dL    # -4.211602810252767E266

    add-long v10, v10, v49

    xor-long/2addr v1, v10

    long-to-int v1, v1

    sget-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->force:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v49

    const/16 v2, 0x30

    shr-long v49, v49, v2

    const-wide v53, -0x8b5e08a42b6402cL

    sub-long v53, v53, v49

    xor-long v10, v10, v53

    long-to-int v2, v10

    new-array v2, v2, [I

    sget-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->force:J

    invoke-static {}, Landroid/view/ViewConfiguration;->getZoomControlsTimeout()J

    move-result-wide v49

    const/16 v5, 0x20

    shr-long v49, v49, v5

    const-wide v53, -0x8b5e08a42b6402aL

    add-long v49, v49, v53

    xor-long v10, v10, v49

    long-to-int v5, v10

    sget-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->afDebugLog:J

    const-string v49, ""

    move/from16 v50, v1

    invoke-static/range {v49 .. v49}, Landroid/view/KeyEvent;->keyCodeFromString(Ljava/lang/String;)I

    move-result v1

    neg-int v1, v1

    neg-int v1, v1

    not-int v1, v1

    rsub-int/lit8 v1, v1, 0x1f

    int-to-byte v1, v1

    ushr-long/2addr v10, v1

    long-to-int v1, v10

    xor-int/2addr v1, v6

    aput v1, v2, v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    const-wide/16 v53, 0x0

    cmp-long v1, v10, v53

    sget-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->afDebugLog:J

    long-to-int v5, v10

    not-int v10, v6

    and-int/2addr v10, v5

    not-int v5, v5

    and-int/2addr v5, v6

    or-int/2addr v5, v10

    aput v5, v2, v1

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->afRDLog:I

    sget-object v5, Lcom/appsflyer/internal/AFi1fSDK;->afLogForce:[B

    sget v6, Lcom/appsflyer/internal/AFi1fSDK;->afVerboseLog:I
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_17

    move/from16 v10, v28

    :try_start_44
    new-array v11, v10, [Ljava/lang/Object;
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_15

    :try_start_45
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_14

    const/16 v27, 0x5

    :try_start_46
    aput-object v6, v11, v27
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_13

    :try_start_47
    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v11, v26

    const/16 v29, 0x3

    aput-object v5, v11, v29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v30, 0x2

    aput-object v1, v11, v30

    const/16 v37, 0x1

    aput-object v2, v11, v37

    aput-object v52, v11, v25

    const/16 v1, 0x25b

    aget-byte v1, v48, v1

    int-to-byte v1, v1

    aget-byte v2, v48, v16

    int-to-byte v2, v2

    const/16 v5, 0x215

    int-to-short v5, v5

    invoke-static {v1, v2, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_14

    const/4 v5, 0x6

    :try_start_48
    new-array v2, v5, [Ljava/lang/Class;

    aget-byte v6, v48, v31

    int-to-byte v6, v6

    const/16 v10, 0x1ca

    int-to-short v10, v10

    invoke-static {v6, v12, v10}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v2, v25

    const-class v6, [I

    const/16 v37, 0x1

    aput-object v6, v2, v37

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v6, v2, v30

    const/16 v29, 0x3

    aput-object v38, v2, v29

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v2, v26

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_12

    const/16 v27, 0x5

    :try_start_49
    aput-object v6, v2, v27

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_11

    move-object/from16 v28, v14

    goto/16 :goto_28

    :catchall_11
    move-exception v0

    goto :goto_25

    :catchall_12
    move-exception v0

    goto :goto_24

    :catchall_13
    move-exception v0

    const/4 v5, 0x6

    goto :goto_25

    :catchall_14
    move-exception v0

    const/4 v5, 0x6

    goto :goto_24

    :catchall_15
    move-exception v0

    move v5, v10

    :goto_24
    const/16 v27, 0x5

    :goto_25
    :try_start_4a
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_2c

    throw v1

    :cond_2c
    throw v0
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_16

    :catchall_16
    move-exception v0

    goto :goto_26

    :catchall_17
    move-exception v0

    move/from16 v5, v28

    const/16 v27, 0x5

    :goto_26
    move-object v1, v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    :goto_27
    move/from16 v8, v24

    goto/16 :goto_42

    :cond_2d
    move-object/from16 v52, v1

    move/from16 v5, v28

    const/16 v27, 0x5

    :try_start_4b
    sput-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->afInfoLog:J

    invoke-static {}, Landroid/view/ViewConfiguration;->getTouchSlop()I

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    long-to-int v6, v10

    mul-int/lit16 v10, v1, -0x177

    const v11, -0x2441387

    xor-int v28, v10, v11

    and-int/2addr v10, v11

    const/16 v37, 0x1

    shl-int/lit8 v10, v10, 0x1

    add-int v28, v28, v10

    not-int v10, v1

    const v11, -0x33e38272    # -4.102303E7f

    xor-int v49, v10, v11

    and-int/2addr v10, v11

    or-int v10, v49, v10

    not-int v10, v10

    xor-int v11, v6, v10

    and-int/2addr v10, v6

    or-int/2addr v10, v11

    const v11, 0x33e38271

    xor-int v49, v1, v11

    and-int v50, v1, v11

    or-int v5, v49, v50

    not-int v5, v5

    xor-int v49, v10, v5

    and-int/2addr v10, v5

    or-int v10, v49, v10

    mul-int/lit16 v10, v10, 0x178

    or-int v49, v28, v10

    const/16 v37, 0x1

    shl-int/lit8 v49, v49, 0x1

    xor-int v10, v28, v10

    sub-int v49, v49, v10

    not-int v10, v6

    xor-int v28, v10, v1

    and-int/2addr v10, v1

    or-int v10, v28, v10

    not-int v10, v10

    xor-int v28, v10, v5

    and-int/2addr v5, v10

    or-int v5, v28, v5

    mul-int/lit16 v5, v5, -0x178

    xor-int v10, v49, v5

    and-int v5, v49, v5

    const/16 v37, 0x1

    shl-int/lit8 v5, v5, 0x1

    add-int/2addr v10, v5

    not-int v1, v1

    or-int/2addr v1, v6

    not-int v1, v1

    or-int/2addr v1, v11

    mul-int/lit16 v1, v1, 0x178

    neg-int v1, v1

    neg-int v1, v1

    and-int v5, v10, v1

    or-int/2addr v1, v10

    add-int/2addr v5, v1

    sget-wide v10, Lcom/appsflyer/internal/AFi1fSDK;->afInfoLog:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v49

    const/16 v1, 0x30

    shr-long v49, v49, v1

    const-wide v53, 0x7bfa1e10482ebe49L    # 1.5907663402348496E289

    sub-long v53, v53, v49

    xor-long v10, v10, v53

    long-to-int v1, v10

    const-string v6, ""

    const/16 v10, 0x30

    invoke-static {v6, v10}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;C)I

    move-result v6
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_3c

    const/16 v29, 0x3

    rsub-int/lit8 v6, v6, 0x3

    move/from16 v10, v26

    :try_start_4c
    new-array v11, v10, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v11, v29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v30, 0x2

    aput-object v1, v11, v30

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v37, 0x1

    aput-object v1, v11, v37

    aput-object v52, v11, v25

    const/16 v1, 0x1b

    aget-byte v1, v48, v1

    int-to-byte v1, v1

    aget-byte v5, v48, v16

    int-to-byte v5, v5

    const/16 v6, 0x233

    int-to-short v6, v6

    invoke-static {v1, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    sget-object v5, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/ClassLoader;

    const/4 v6, 0x1

    invoke-static {v1, v6, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const/16 v5, 0xab

    aget-byte v5, v48, v5

    int-to-byte v5, v5

    const/16 v6, 0x141

    aget-byte v6, v48, v6

    int-to-byte v6, v6

    const/16 v10, 0x253

    int-to-short v10, v10

    invoke-static {v5, v6, v10}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x4

    new-array v6, v10, [Ljava/lang/Class;

    aget-byte v10, v48, v31
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_3b

    int-to-byte v10, v10

    move-object/from16 v28, v14

    const/16 v14, 0x1ca

    int-to-short v14, v14

    :try_start_4d
    invoke-static {v10, v12, v14}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    aput-object v10, v6, v25

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v37, 0x1

    aput-object v10, v6, v37

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v10, v6, v30

    sget-object v10, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const/16 v29, 0x3

    aput-object v10, v6, v29

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_3a

    :goto_28
    :try_start_4e
    aget-byte v2, v48, v31

    int-to-byte v2, v2

    const/16 v5, 0x1ca

    int-to-short v5, v5

    invoke-static {v2, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aget-byte v6, v48, v24

    int-to-byte v6, v6

    const/16 v10, 0x467

    aget-byte v10, v48, v10
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_39

    move-object v11, v15

    :try_start_4f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    long-to-int v14, v14

    mul-int/lit16 v15, v10, -0x1cf

    const/16 v49, -0x1d1

    or-int v50, v49, v15

    const/16 v37, 0x1

    shl-int/lit8 v50, v50, 0x1

    xor-int v15, v49, v15

    sub-int v50, v50, v15

    not-int v10, v10

    not-int v15, v14

    xor-int v49, v10, v15

    and-int v52, v10, v15

    move/from16 v53, v10

    or-int v10, v49, v52

    not-int v10, v10

    xor-int/lit8 v49, v15, -0x1

    or-int v15, v49, v15

    not-int v15, v15

    xor-int v49, v10, v15

    and-int/2addr v10, v15

    or-int v10, v49, v10

    mul-int/lit16 v10, v10, 0x1d0

    add-int v50, v50, v10

    xor-int v10, v14, v53

    and-int v14, v14, v53

    or-int/2addr v10, v14

    mul-int/lit16 v10, v10, -0x1d0

    neg-int v10, v10

    neg-int v10, v10

    and-int v14, v50, v10

    or-int v10, v50, v10

    add-int/2addr v14, v10

    xor-int/lit8 v10, v53, -0x1

    or-int v10, v10, v53

    not-int v10, v10

    mul-int/lit16 v10, v10, 0x1d0

    and-int v15, v14, v10

    or-int/2addr v10, v14

    add-int/2addr v15, v10

    int-to-byte v10, v15

    const/16 v14, 0x261

    int-to-short v14, v14

    invoke-static {v6, v10, v14}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x1

    new-array v14, v10, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v10, v14, v25

    invoke-virtual {v2, v6, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v6, 0x10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_38

    if-eqz v32, :cond_3d

    :try_start_50
    sget-object v6, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_28

    if-nez v6, :cond_2e

    move-object/from16 v10, v33

    goto :goto_29

    :cond_2e
    move-object/from16 v10, v46

    :goto_29
    if-nez v6, :cond_30

    .line 0
    sget v6, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    xor-int/lit8 v14, v6, 0x2d

    and-int/lit8 v6, v6, 0x2d

    const/16 v37, 0x1

    shl-int/lit8 v6, v6, 0x1

    add-int/2addr v14, v6

    rem-int/lit16 v6, v14, 0x80

    sput v6, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v14, v14, 0x2

    if-eqz v14, :cond_2f

    const/16 v6, 0x3d

    :try_start_51
    div-int/lit8 v6, v6, 0x0
    :try_end_51
    .catchall {:try_start_51 .. :try_end_51} :catchall_18

    goto :goto_2a

    :catchall_18
    move-exception v0

    move-object v1, v0

    move/from16 v52, v9

    move-object/from16 v50, v11

    goto/16 :goto_34

    :cond_2f
    :goto_2a
    move-object/from16 v6, v44

    goto :goto_2b

    :cond_30
    move-object/from16 v6, v43

    .line 6000
    :goto_2b
    :try_start_52
    aget-byte v14, v48, v31

    int-to-byte v14, v14

    invoke-static {v14, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    aget-byte v15, v48, v24
    :try_end_52
    .catchall {:try_start_52 .. :try_end_52} :catchall_28

    int-to-byte v15, v15

    const/16 v49, -0x1

    const/16 v2, 0x51

    int-to-byte v2, v2

    move-object/from16 v50, v11

    const/16 v11, 0x264

    int-to-short v11, v11

    :try_start_53
    invoke-static {v15, v2, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x3

    new-array v15, v11, [Ljava/lang/Class;

    aput-object v38, v15, v25

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v37, 0x1

    aput-object v11, v15, v37

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v11, v15, v30

    invoke-virtual {v14, v2, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v11, 0x3c2

    aget-byte v11, v48, v11

    int-to-byte v11, v11

    const/16 v14, 0x146

    int-to-short v14, v14

    invoke-static {v11, v12, v14}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11
    :try_end_53
    .catchall {:try_start_53 .. :try_end_53} :catchall_27

    const/4 v14, 0x1

    :try_start_54
    new-array v15, v14, [Ljava/lang/Class;

    aget-byte v14, v48, v22

    int-to-byte v14, v14

    invoke-static {v14, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v15, v25

    invoke-virtual {v11, v15}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v14

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_54} :catch_f
    .catchall {:try_start_54 .. :try_end_54} :catchall_21

    if-eqz v39, :cond_32

    :try_start_55
    aget-byte v15, v48, v22

    int-to-byte v15, v15

    invoke-static {v15, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v15
    :try_end_55
    .catchall {:try_start_55 .. :try_end_55} :catchall_1b

    move/from16 v52, v9

    :try_start_56
    aget-byte v9, v48, v18

    int-to-byte v9, v9

    const/16 v53, 0x467

    aget-byte v53, v48, v53
    :try_end_56
    .catchall {:try_start_56 .. :try_end_56} :catchall_1a

    xor-int/lit8 v53, v53, -0x1

    move-object/from16 v54, v7

    rsub-int/lit8 v7, v53, -0x2

    int-to-byte v7, v7

    move-object/from16 v53, v3

    const/16 v3, 0x267

    int-to-short v3, v3

    :try_start_57
    invoke-static {v9, v7, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v15, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v10, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_57
    .catchall {:try_start_57 .. :try_end_57} :catchall_19

    goto :goto_2d

    :catchall_19
    move-exception v0

    goto :goto_2c

    :catchall_1a
    move-exception v0

    move-object/from16 v53, v3

    goto :goto_2c

    :catchall_1b
    move-exception v0

    move-object/from16 v53, v3

    move/from16 v52, v9

    :goto_2c
    :try_start_58
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_31

    throw v1

    :cond_31
    throw v0
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_58} :catch_e
    .catchall {:try_start_58 .. :try_end_58} :catchall_23

    :catch_e
    move-exception v0

    goto/16 :goto_30

    :cond_32
    move-object/from16 v53, v3

    move-object/from16 v54, v7

    move/from16 v52, v9

    .line 0
    :goto_2d
    sget v3, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    and-int/lit8 v7, v3, 0x79

    or-int/lit8 v3, v3, 0x79

    add-int/2addr v7, v3

    rem-int/lit16 v3, v7, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v7, v7, 0x2

    const/16 v3, 0x400

    .line 6000
    :try_start_59
    new-array v7, v3, [B

    aget-byte v9, v48, v35

    neg-int v9, v9

    int-to-byte v9, v9

    const/16 v15, 0x56

    int-to-byte v15, v15

    or-int/lit16 v8, v8, 0x205

    int-to-short v8, v8

    invoke-static {v9, v15, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x3

    new-array v15, v9, [Ljava/lang/Class;

    aput-object v38, v15, v25

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v37, 0x1

    aput-object v9, v15, v37

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v9, v15, v30

    invoke-virtual {v11, v8, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    :goto_2e
    if-lez v0, :cond_33

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v7, v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v15, -0x1

    if-eq v9, v15, :cond_33

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v7, v15, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v8, v14, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    neg-int v3, v9

    not-int v3, v3

    sub-int/2addr v0, v3

    const/16 v37, 0x1

    add-int/lit8 v0, v0, -0x1

    const/16 v3, 0x400

    goto :goto_2e

    :cond_33
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v1, v0, v35

    neg-int v1, v1

    int-to-byte v1, v1

    aget-byte v2, v0, v23

    int-to-byte v2, v2

    sget v3, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    xor-int/lit16 v7, v3, 0x209

    and-int/lit16 v3, v3, 0x209

    or-int/2addr v3, v7

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    move/from16 v2, v25

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v11, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v14, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aget-byte v2, v0, v17

    int-to-byte v2, v2

    or-int/lit16 v3, v12, 0x234

    int-to-short v3, v3

    invoke-static {v2, v12, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    aget-byte v3, v0, v24

    int-to-byte v3, v3

    const/16 v7, 0x467

    aget-byte v7, v0, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    long-to-int v8, v8

    mul-int/lit16 v9, v7, -0x1bd

    neg-int v9, v9

    neg-int v9, v9

    const/16 v15, 0x1bd

    or-int v48, v15, v9

    const/16 v37, 0x1

    shl-int/lit8 v48, v48, 0x1

    xor-int/2addr v9, v15

    sub-int v48, v48, v9

    not-int v9, v7

    not-int v15, v9

    move/from16 v55, v15

    not-int v15, v8

    xor-int v56, v9, v15

    and-int/2addr v15, v9

    or-int v15, v56, v15

    not-int v15, v15

    or-int v15, v55, v15

    mul-int/lit16 v15, v15, 0x1be

    neg-int v15, v15

    neg-int v15, v15

    and-int v55, v48, v15

    or-int v15, v48, v15

    add-int v55, v55, v15

    not-int v7, v7

    const/4 v15, -0x1

    xor-int/2addr v15, v8

    or-int/2addr v8, v15

    not-int v8, v8

    xor-int v15, v7, v8

    and-int/2addr v7, v8

    or-int/2addr v7, v15

    mul-int/lit16 v7, v7, 0x1be

    or-int v8, v55, v7

    const/16 v37, 0x1

    shl-int/lit8 v8, v8, 0x1

    xor-int v7, v55, v7

    sub-int/2addr v8, v7

    not-int v7, v9

    mul-int/lit16 v7, v7, 0x1be

    and-int v9, v8, v7

    or-int/2addr v7, v8

    add-int/2addr v9, v7

    int-to-byte v7, v9

    const/16 v8, 0x292

    int-to-short v8, v8

    invoke-static {v3, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    aget-byte v1, v0, v35

    neg-int v1, v1

    int-to-byte v1, v1

    aget-byte v2, v0, v16

    int-to-byte v2, v2

    const/16 v3, 0x15d

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v11, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v14, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    aget-byte v1, v0, v19

    int-to-byte v1, v1

    aget-byte v2, v0, v21

    int-to-byte v2, v2

    const/16 v3, 0x295

    int-to-short v3, v3

    invoke-static {v1, v2, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/16 v2, 0x325

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    const/16 v3, 0x46c

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    const/16 v7, 0x2a9

    int-to-short v7, v7

    invoke-static {v2, v3, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x3

    new-array v3, v9, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v7, v3, v25

    const-class v7, Ljava/lang/String;

    const/16 v37, 0x1

    aput-object v7, v3, v37

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v7, v3, v30

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_59
    .catchall {:try_start_59 .. :try_end_59} :catchall_23

    :try_start_5a
    aget-byte v2, v0, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0xab

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    aget-byte v7, v0, v23

    int-to-byte v7, v7

    const/16 v8, 0x2af

    int-to-short v8, v8

    invoke-static {v3, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_5a
    .catchall {:try_start_5a .. :try_end_5a} :catchall_20

    :try_start_5b
    aget-byte v3, v0, v22

    int-to-byte v3, v3

    invoke-static {v3, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v7, 0xab

    aget-byte v7, v0, v7

    int-to-byte v7, v7

    aget-byte v9, v0, v23

    int-to-byte v9, v9

    invoke-static {v7, v9, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v3, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_5b
    .catchall {:try_start_5b .. :try_end_5b} :catchall_1f

    const/16 v25, 0x0

    :try_start_5c
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v2, v3, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_5c
    .catchall {:try_start_5c .. :try_end_5c} :catchall_23

    :try_start_5d
    aget-byte v2, v0, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x89

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    aget-byte v7, v0, v21

    int-to-byte v7, v7

    const/16 v8, 0x2bd

    int-to-short v8, v8

    invoke-static {v3, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_5d
    .catchall {:try_start_5d .. :try_end_5d} :catchall_1e

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    and-int/lit8 v3, v2, 0x45

    or-int/lit8 v2, v2, 0x45

    add-int/2addr v3, v2

    rem-int/lit16 v2, v3, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v3, v3, 0x2

    .line 6000
    :try_start_5e
    aget-byte v2, v0, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x89

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    aget-byte v7, v0, v21

    int-to-byte v7, v7

    invoke-static {v3, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_5e
    .catchall {:try_start_5e .. :try_end_5e} :catchall_1d

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v2, v2, 0x13

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v2, v2, 0x2

    .line 6000
    :try_start_5f
    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    if-nez v2, :cond_35

    const-class v2, Lcom/appsflyer/internal/AFi1fSDK;
    :try_end_5f
    .catchall {:try_start_5f .. :try_end_5f} :catchall_26

    :try_start_60
    const-class v3, Ljava/lang/Class;

    const/16 v6, 0x37a

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    aget-byte v0, v0, v23

    int-to-byte v0, v0

    const/16 v7, 0x2c2

    int-to-short v7, v7

    invoke-static {v6, v0, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {v3, v0, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_60
    .catchall {:try_start_60 .. :try_end_60} :catchall_1c

    :try_start_61
    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    goto :goto_2f

    :catchall_1c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_34

    throw v1

    :cond_34
    throw v0

    :cond_35
    :goto_2f
    move-object/from16 v57, v4

    move/from16 v55, v5

    move/from16 v48, v13

    goto/16 :goto_37

    :catchall_1d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_36

    throw v1

    :cond_36
    throw v0

    :catchall_1e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_37

    throw v1

    :cond_37
    throw v0
    :try_end_61
    .catchall {:try_start_61 .. :try_end_61} :catchall_26

    :catchall_1f
    move-exception v0

    :try_start_62
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_38

    throw v1

    :cond_38
    throw v0

    :catchall_20
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_39

    throw v1

    :cond_39
    throw v0

    :catchall_21
    move-exception v0

    move-object/from16 v53, v3

    move/from16 v52, v9

    goto/16 :goto_31

    :catch_f
    move-exception v0

    move-object/from16 v53, v3

    move/from16 v52, v9

    :goto_30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v3, v2, v35

    neg-int v3, v3

    int-to-byte v3, v3

    aget-byte v4, v2, v20

    int-to-byte v4, v4

    sget v5, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    or-int/lit16 v5, v5, 0x201

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x20f

    aget-byte v3, v2, v3

    int-to-byte v3, v3

    const/16 v4, 0xf

    aget-byte v4, v2, v4

    int-to-byte v4, v4

    const/16 v5, 0x124

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_62
    .catchall {:try_start_62 .. :try_end_62} :catchall_23

    const/4 v4, 0x2

    :try_start_63
    new-array v3, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v0, v3, v37

    const/16 v25, 0x0

    aput-object v1, v3, v25

    aget-byte v0, v2, v31

    int-to-byte v0, v0

    shl-int/lit8 v1, v12, 0x2

    int-to-short v1, v1

    invoke-static {v0, v12, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v2, v1, v25

    const-class v2, Ljava/lang/Throwable;

    const/16 v37, 0x1

    aput-object v2, v1, v37

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_63
    .catchall {:try_start_63 .. :try_end_63} :catchall_22

    :catchall_22
    move-exception v0

    :try_start_64
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3a

    throw v1

    :cond_3a
    throw v0
    :try_end_64
    .catchall {:try_start_64 .. :try_end_64} :catchall_23

    :catchall_23
    move-exception v0

    :goto_31
    :try_start_65
    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v1, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x89

    aget-byte v3, v1, v3

    int-to-byte v3, v3

    aget-byte v4, v1, v21

    int-to-byte v4, v4

    const/16 v5, 0x2bd

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v10, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_65
    .catchall {:try_start_65 .. :try_end_65} :catchall_25

    :try_start_66
    aget-byte v2, v1, v22

    int-to-byte v2, v2

    invoke-static {v2, v12, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v3, 0x89

    aget-byte v3, v1, v3

    int-to-byte v3, v3

    aget-byte v1, v1, v21

    int-to-byte v1, v1

    invoke-static {v3, v1, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v2, v1, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_66
    .catchall {:try_start_66 .. :try_end_66} :catchall_24

    :try_start_67
    throw v0

    :catchall_24
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3b

    throw v1

    :cond_3b
    throw v0

    :catchall_25
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3c

    throw v1

    :cond_3c
    throw v0
    :try_end_67
    .catchall {:try_start_67 .. :try_end_67} :catchall_26

    :catchall_26
    move-exception v0

    move-object v1, v0

    move/from16 v48, v13

    :goto_32
    move/from16 v8, v24

    move-object/from16 v3, v53

    goto/16 :goto_42

    :catchall_27
    move-exception v0

    move-object/from16 v53, v3

    move/from16 v52, v9

    goto :goto_33

    :catchall_28
    move-exception v0

    move-object/from16 v53, v3

    move/from16 v52, v9

    move-object/from16 v50, v11

    :goto_33
    move-object v1, v0

    :goto_34
    move/from16 v48, v13

    goto/16 :goto_27

    :cond_3d
    move-object/from16 v53, v3

    move-object/from16 v54, v7

    move/from16 v52, v9

    move-object/from16 v50, v11

    const/16 v49, -0x1

    const/16 v0, 0xc9

    .line 7000
    :try_start_68
    aget-byte v0, v48, v0

    int-to-byte v0, v0

    xor-int/lit16 v2, v12, 0x286

    and-int/lit16 v3, v12, 0x286

    or-int/2addr v2, v3

    int-to-short v2, v2

    invoke-static {v0, v12, v2}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aget-byte v2, v48, v31

    int-to-byte v2, v2

    invoke-static {v2, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v6, 0x1

    new-array v3, v6, [Ljava/lang/Class;

    const/16 v25, 0x0

    aput-object v2, v3, v25

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aget-byte v3, v48, v22

    int-to-byte v3, v3

    aget-byte v6, v48, v23

    int-to-byte v6, v6

    const/16 v7, 0x2ea

    int-to-short v7, v7

    invoke-static {v3, v6, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    new-array v6, v7, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    aget-byte v3, v48, v17

    int-to-byte v3, v3

    xor-int/lit16 v6, v8, 0x285

    and-int/lit16 v7, v8, 0x285

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v3, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/16 v6, 0x325

    aget-byte v6, v48, v6

    int-to-byte v6, v6

    aget-byte v7, v48, v23

    int-to-byte v7, v7

    const/16 v9, 0x30a

    int-to-short v9, v9

    invoke-static {v6, v7, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v9, v7, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    aget-byte v6, v48, v24

    int-to-byte v6, v6

    const/16 v7, 0x51

    int-to-byte v7, v7

    const/16 v9, 0x264

    int-to-short v9, v9

    invoke-static {v6, v7, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v9, v7, [Ljava/lang/Class;

    const/16 v25, 0x0

    aput-object v38, v9, v25

    invoke-virtual {v2, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_68
    .catchall {:try_start_68 .. :try_end_68} :catchall_37

    :try_start_69
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v6, 0x11b

    aget-byte v6, v48, v6

    int-to-byte v6, v6

    const/16 v7, 0x1b0

    int-to-short v7, v7

    invoke-static {v6, v12, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x1

    new-array v9, v7, [Ljava/lang/Class;

    aget-byte v7, v48, v31

    int-to-byte v7, v7

    invoke-static {v7, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/16 v25, 0x0

    aput-object v7, v9, v25

    invoke-virtual {v6, v9}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_69
    .catchall {:try_start_69 .. :try_end_69} :catchall_36

    :try_start_6a
    const-class v6, Lcom/appsflyer/internal/AFi1fSDK;
    :try_end_6a
    .catchall {:try_start_6a .. :try_end_6a} :catchall_37

    .line 0
    sget v7, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    xor-int/lit8 v9, v7, 0x3d

    and-int/lit8 v7, v7, 0x3d

    const/16 v37, 0x1

    shl-int/lit8 v7, v7, 0x1

    add-int/2addr v9, v7

    rem-int/lit16 v7, v9, 0x80

    sput v7, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v9, v9, 0x2

    .line 7000
    :try_start_6b
    const-class v7, Ljava/lang/Class;

    const/16 v9, 0x37a

    aget-byte v9, v48, v9

    int-to-byte v9, v9

    aget-byte v10, v48, v23

    int-to-byte v10, v10

    const/16 v11, 0x2c2

    int-to-short v11, v11

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_6b
    .catchall {:try_start_6b .. :try_end_6b} :catchall_35

    const/16 v7, 0x26

    :try_start_6c
    aget-byte v7, v48, v7

    int-to-byte v7, v7

    const/16 v9, 0x310

    int-to-short v9, v9

    invoke-static {v7, v12, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v10

    new-array v11, v9, [Ljava/lang/Object;

    invoke-virtual {v10, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    aget-byte v10, v48, v35

    neg-int v10, v10

    int-to-byte v10, v10

    const/16 v11, 0x56

    int-to-byte v11, v11

    or-int/lit16 v8, v8, 0x205

    int-to-short v8, v8

    invoke-static {v10, v11, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x3

    new-array v14, v10, [Ljava/lang/Class;

    const/16 v25, 0x0

    aput-object v38, v14, v25

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v37, 0x1

    aput-object v15, v14, v37

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v30, 0x2

    aput-object v15, v14, v30

    invoke-virtual {v7, v8, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    aget-byte v14, v48, v18

    int-to-byte v14, v14

    const/16 v15, 0x467

    aget-byte v15, v48, v15

    int-to-byte v15, v15

    const/16 v10, 0x32c

    int-to-short v10, v10

    invoke-static {v14, v15, v10}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/Class;

    invoke-virtual {v7, v10, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    const/16 v10, 0x141

    aget-byte v10, v48, v10

    int-to-byte v10, v10

    const/16 v14, 0x336

    int-to-short v14, v14

    invoke-static {v10, v12, v14}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    aget-byte v14, v48, v35

    neg-int v14, v14

    int-to-byte v14, v14

    aget-byte v15, v48, v16
    :try_end_6c
    .catchall {:try_start_6c .. :try_end_6c} :catchall_37

    int-to-byte v15, v15

    move/from16 v48, v13

    const/16 v13, 0x15d

    int-to-short v13, v13

    :try_start_6d
    invoke-static {v14, v15, v13}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/Class;

    invoke-virtual {v10, v13, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    const/16 v13, 0x400

    new-array v13, v13, [B

    const/4 v14, 0x0

    :goto_35
    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v2, v1, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15
    :try_end_6d
    .catchall {:try_start_6d .. :try_end_6d} :catchall_34

    if-lez v15, :cond_3e

    .line 0
    sget v55, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    move-object/from16 v56, v2

    add-int/lit8 v2, v55, 0x1f

    move/from16 v55, v5

    rem-int/lit16 v5, v2, 0x80

    sput v5, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v2, v2, 0x2

    move-object v2, v4

    int-to-long v4, v14

    move-object/from16 v57, v2

    move-wide/from16 v58, v4

    const/4 v2, 0x0

    .line 7000
    :try_start_6e
    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4
    :try_end_6e
    .catchall {:try_start_6e .. :try_end_6e} :catchall_29

    cmp-long v2, v58, v4

    if-gez v2, :cond_3f

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v2, v2, 0x37

    rem-int/lit16 v4, v2, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v2, v2, 0x2

    const/16 v25, 0x0

    .line 7000
    :try_start_6f
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v13, v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v8, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catchall {:try_start_6f .. :try_end_6f} :catchall_29

    neg-int v2, v15

    neg-int v2, v2

    or-int v4, v14, v2

    const/16 v37, 0x1

    shl-int/lit8 v4, v4, 0x1

    xor-int/2addr v2, v14

    sub-int v14, v4, v2

    move/from16 v5, v55

    move-object/from16 v2, v56

    move-object/from16 v4, v57

    goto :goto_35

    :catchall_29
    move-exception v0

    move-object v1, v0

    goto/16 :goto_32

    :cond_3e
    move-object/from16 v57, v4

    move/from16 v55, v5

    :cond_3f
    const/4 v2, 0x0

    :try_start_70
    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {v7, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B
    :try_end_70
    .catchall {:try_start_70 .. :try_end_70} :catchall_34

    :try_start_71
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v10, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v10, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_71} :catch_10
    .catchall {:try_start_71 .. :try_end_71} :catchall_29

    :catch_10
    :try_start_72
    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v2, 0x23

    aget-byte v2, v1, v2

    int-to-byte v2, v2

    aget-byte v3, v1, v21

    int-to-byte v3, v3

    const/16 v4, 0x346

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x2

    new-array v3, v4, [Ljava/lang/Class;

    aget-byte v4, v1, v31

    int-to-byte v4, v4

    xor-int/lit16 v5, v12, 0x320

    and-int/lit16 v7, v12, 0x320

    or-int/2addr v5, v7

    int-to-short v5, v5

    invoke-static {v4, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v25, 0x0

    aput-object v4, v3, v25

    aget-byte v4, v1, v19

    int-to-byte v4, v4

    xor-int/lit16 v7, v12, 0x332

    and-int/lit16 v8, v12, 0x332

    or-int/2addr v7, v8

    int-to-short v7, v7

    invoke-static {v4, v12, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v37, 0x1

    aput-object v4, v3, v37

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_72
    .catchall {:try_start_72 .. :try_end_72} :catchall_34

    :try_start_73
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    aget-byte v3, v1, v31

    int-to-byte v3, v3

    invoke-static {v3, v12, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aget-byte v4, v1, v24

    int-to-byte v4, v4

    const/16 v5, 0x38f

    int-to-short v5, v5

    invoke-static {v4, v11, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    new-array v5, v7, [Ljava/lang/Class;

    const/16 v25, 0x0

    aput-object v38, v5, v25

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_73
    .catchall {:try_start_73 .. :try_end_73} :catchall_33

    :try_start_74
    filled-new-array {v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_74 .. :try_end_74} :catchall_34

    const/16 v2, 0xd

    :try_start_75
    aget-byte v2, v1, v2

    int-to-byte v2, v2

    aget-byte v3, v1, v21

    int-to-byte v3, v3

    const/16 v4, 0x392

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v25, 0x0

    aget-byte v3, v1, v25

    int-to-byte v3, v3

    const/16 v4, 0x45d

    aget-byte v4, v1, v4

    int-to-byte v4, v4

    const/16 v5, 0x3b1

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const/16 v5, 0x3c2

    aget-byte v5, v1, v5

    int-to-byte v5, v5

    const/16 v7, 0x4d

    int-to-byte v7, v7

    const/16 v8, 0x3b8

    int-to-short v8, v8

    invoke-static {v5, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/16 v8, 0x145

    aget-byte v8, v1, v8

    int-to-byte v8, v8

    or-int/lit16 v9, v7, 0x382

    int-to-short v9, v9

    invoke-static {v8, v7, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    new-instance v8, Ljava/util/ArrayList;

    check-cast v7, Ljava/util/List;

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_75} :catch_14
    .catchall {:try_start_75 .. :try_end_75} :catchall_34

    :try_start_76
    const-class v9, Ljava/lang/Class;

    const/16 v10, 0xb0

    aget-byte v10, v1, v10

    int-to-byte v10, v10

    aget-byte v1, v1, v23

    int-to-byte v1, v1

    or-int/lit16 v11, v1, 0x3a1

    int-to-short v11, v11

    invoke-static {v10, v1, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const/4 v10, 0x0

    invoke-virtual {v9, v1, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;
    :try_end_76
    .catchall {:try_start_76 .. :try_end_76} :catchall_31

    :try_start_77
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_77} :catch_14
    .catchall {:try_start_77 .. :try_end_77} :catchall_34

    const/4 v9, 0x0

    :goto_36
    if-ge v9, v7, :cond_40

    :try_start_78
    invoke-static {v3, v9}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v1, v9, v10}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_78} :catch_14
    .catchall {:try_start_78 .. :try_end_78} :catchall_29

    add-int/lit8 v9, v9, 0x1

    goto :goto_36

    :cond_40
    :try_start_79
    invoke-virtual {v5, v2, v8}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v2, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_79} :catch_14
    .catchall {:try_start_79 .. :try_end_79} :catchall_34

    :try_start_7a
    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;
    :try_end_7a
    .catchall {:try_start_7a .. :try_end_7a} :catchall_34

    if-nez v1, :cond_41

    :try_start_7b
    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;
    :try_end_7b
    .catchall {:try_start_7b .. :try_end_7b} :catchall_29

    :cond_41
    move-object v1, v0

    :goto_37
    if-eqz v32, :cond_44

    .line 0
    sget v0, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    xor-int/lit8 v2, v0, 0x37

    and-int/lit8 v0, v0, 0x37

    const/16 v37, 0x1

    shl-int/lit8 v0, v0, 0x1

    add-int/2addr v2, v0

    rem-int/lit16 v0, v2, 0x80

    sput v0, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v2, v2, 0x2

    .line 4000
    :try_start_7c
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v0, v19

    int-to-byte v2, v2

    aget-byte v3, v0, v21

    int-to-byte v3, v3

    const/16 v4, 0x295

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v25, 0x0

    aget-byte v3, v0, v25

    const/16 v37, 0x1

    add-int/lit8 v3, v3, -0x1

    int-to-byte v3, v3

    const/16 v4, 0x46c

    aget-byte v4, v0, v4

    int-to-byte v4, v4

    sget v5, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    xor-int/lit16 v6, v5, 0x38a

    and-int/lit16 v5, v5, 0x38a

    or-int/2addr v5, v6

    int-to-short v5, v5

    invoke-static {v3, v4, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v4, v5, v25

    aget-byte v4, v0, v19

    int-to-byte v4, v4

    or-int/lit16 v6, v12, 0x332

    int-to-short v6, v6

    invoke-static {v4, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const-class v4, Lcom/appsflyer/internal/AFi1fSDK;
    :try_end_7c
    .catchall {:try_start_7c .. :try_end_7c} :catchall_29

    :try_start_7d
    const-class v5, Ljava/lang/Class;

    const/16 v6, 0x37a

    aget-byte v6, v0, v6

    int-to-byte v6, v6

    aget-byte v7, v0, v23

    int-to-byte v7, v7

    const/16 v8, 0x2c2

    int-to-short v8, v8

    invoke-static {v6, v7, v8}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_7d
    .catchall {:try_start_7d .. :try_end_7d} :catchall_2a

    move-object/from16 v5, v57

    :try_start_7e
    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_7e
    .catchall {:try_start_7e .. :try_end_7e} :catchall_29

    if-eqz v3, :cond_42

    .line 0
    sget v4, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    and-int/lit8 v5, v4, 0x75

    or-int/lit8 v4, v4, 0x75

    add-int/2addr v5, v4

    rem-int/lit16 v4, v5, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v5, v5, 0x2

    .line 4000
    :try_start_7f
    aget-byte v4, v0, v35

    neg-int v4, v4

    int-to-byte v4, v4

    aget-byte v0, v0, v16

    int-to-byte v0, v0

    const/16 v5, 0x15d

    int-to-short v5, v5

    invoke-static {v4, v0, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_42
    move-object v0, v3

    goto/16 :goto_38

    :catchall_2a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_43

    throw v1

    :cond_43
    throw v0
    :try_end_7f
    .catchall {:try_start_7f .. :try_end_7f} :catchall_29

    :cond_44
    move-object/from16 v5, v57

    :try_start_80
    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v0, v19

    int-to-byte v2, v2

    xor-int/lit16 v3, v12, 0x332

    and-int/lit16 v4, v12, 0x332

    or-int/2addr v3, v4

    int-to-short v3, v3

    invoke-static {v2, v12, v3}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/16 v25, 0x0

    aget-byte v3, v0, v25

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-int v4, v6

    mul-int/lit16 v6, v3, -0x10f

    const/16 v7, -0x111

    and-int v8, v7, v6

    or-int/2addr v6, v7

    add-int/2addr v8, v6

    not-int v6, v3

    not-int v7, v4

    xor-int v9, v6, v7

    and-int/2addr v6, v7

    or-int/2addr v6, v9

    not-int v6, v6

    xor-int v7, v49, v3

    or-int/2addr v7, v3

    xor-int v9, v7, v4

    and-int/2addr v7, v4

    or-int/2addr v7, v9

    not-int v7, v7

    xor-int v9, v6, v7

    and-int/2addr v6, v7

    or-int/2addr v6, v9

    mul-int/lit16 v6, v6, -0x110

    add-int/2addr v8, v6

    not-int v6, v3

    not-int v7, v4

    xor-int v9, v6, v7

    and-int/2addr v6, v7

    or-int/2addr v6, v9

    mul-int/lit16 v6, v6, -0x110

    or-int v7, v8, v6

    const/16 v37, 0x1

    shl-int/lit8 v7, v7, 0x1

    xor-int/2addr v6, v8

    sub-int/2addr v7, v6

    xor-int v6, v49, v4

    or-int/2addr v4, v6

    not-int v4, v4

    xor-int v6, v3, v4

    and-int/2addr v3, v4

    or-int/2addr v3, v6

    mul-int/lit16 v3, v3, 0x110

    and-int v4, v7, v3

    or-int/2addr v3, v7

    add-int/2addr v4, v3

    int-to-byte v3, v4

    const/16 v4, 0x46c

    aget-byte v0, v0, v4

    int-to-byte v0, v0

    sget v4, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    or-int/lit16 v4, v4, 0x38a

    int-to-short v4, v4

    invoke-static {v3, v0, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x1

    new-array v3, v6, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v4, v3, v25

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_80
    .catchall {:try_start_80 .. :try_end_80} :catchall_34

    :try_start_81
    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_81
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_81 .. :try_end_81} :catch_11
    .catchall {:try_start_81 .. :try_end_81} :catchall_29

    goto :goto_38

    :catch_11
    move-exception v0

    :try_start_82
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Ljava/lang/Exception;

    throw v0
    :try_end_82
    .catch Ljava/lang/ClassNotFoundException; {:try_start_82 .. :try_end_82} :catch_12
    .catchall {:try_start_82 .. :try_end_82} :catchall_29

    :catch_12
    const/4 v0, 0x0

    :goto_38
    if-eqz v0, :cond_49

    .line 0
    sget v2, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    or-int/lit8 v3, v2, 0x45

    const/16 v37, 0x1

    shl-int/lit8 v3, v3, 0x1

    xor-int/lit8 v2, v2, 0x45

    sub-int/2addr v3, v2

    rem-int/lit16 v2, v3, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v3, v3, 0x2

    .line 4000
    :try_start_83
    move-object v7, v0

    check-cast v7, Ljava/lang/Class;

    sget-object v0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v2, 0x1b

    aget-byte v2, v0, v2

    int-to-byte v2, v2

    aget-byte v3, v0, v16

    int-to-byte v3, v3

    const/16 v4, 0x402

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v2, v3, v25

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v2, v3, v6

    invoke-virtual {v7, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    xor-int/lit8 v3, v32, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    const/16 v1, 0xda1

    new-array v2, v1, [B

    const/16 v1, 0x21

    aget-byte v1, v0, v1

    int-to-byte v1, v1

    const/16 v3, 0x165

    aget-byte v3, v0, v3

    int-to-byte v3, v3

    const/16 v5, 0x422

    int-to-short v5, v5

    invoke-static {v1, v3, v5}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1
    :try_end_83
    .catchall {:try_start_83 .. :try_end_83} :catchall_34

    move-object/from16 v3, v53

    :try_start_84
    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_84
    .catchall {:try_start_84 .. :try_end_84} :catchall_30

    :try_start_85
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v5, 0x11b

    aget-byte v5, v0, v5

    int-to-byte v5, v5

    const/16 v6, 0x1b0

    int-to-short v6, v6

    invoke-static {v5, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const/4 v6, 0x1

    new-array v8, v6, [Ljava/lang/Class;

    aget-byte v6, v0, v31

    int-to-byte v6, v6

    move/from16 v9, v55

    invoke-static {v6, v12, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/16 v25, 0x0

    aput-object v6, v8, v25

    invoke-virtual {v5, v8}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_85
    .catchall {:try_start_85 .. :try_end_85} :catchall_2f

    :try_start_86
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    aget-byte v5, v0, v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    long-to-int v6, v10

    mul-int/lit16 v8, v5, 0x209

    not-int v8, v8

    rsub-int v8, v8, 0x206

    not-int v10, v5

    not-int v11, v6

    xor-int v13, v10, v11

    and-int/2addr v10, v11

    or-int/2addr v10, v13

    not-int v10, v10

    xor-int v13, v5, v6

    and-int v14, v5, v6

    or-int/2addr v13, v14

    not-int v13, v13

    xor-int v14, v10, v13

    and-int/2addr v10, v13

    or-int/2addr v10, v14

    mul-int/lit16 v10, v10, 0x208

    neg-int v10, v10

    neg-int v10, v10

    or-int v13, v8, v10

    const/16 v37, 0x1

    shl-int/lit8 v13, v13, 0x1

    xor-int/2addr v8, v10

    sub-int/2addr v13, v8

    not-int v5, v5

    not-int v8, v6

    xor-int v10, v5, v8

    and-int/2addr v8, v5

    or-int/2addr v8, v10

    not-int v8, v8

    mul-int/lit16 v8, v8, -0x410

    or-int v10, v13, v8

    const/16 v37, 0x1

    shl-int/lit8 v10, v10, 0x1

    xor-int/2addr v8, v13

    sub-int/2addr v10, v8

    not-int v8, v11

    xor-int/lit8 v11, v5, -0x1

    or-int/2addr v5, v11

    not-int v5, v5

    xor-int v11, v8, v5

    and-int/2addr v5, v8

    or-int/2addr v5, v11

    xor-int v8, v49, v6

    or-int/2addr v6, v8

    not-int v6, v6

    xor-int v8, v5, v6

    and-int/2addr v5, v6

    or-int/2addr v5, v8

    mul-int/lit16 v5, v5, 0x208

    or-int v6, v10, v5

    const/4 v14, 0x1

    shl-int/2addr v6, v14

    xor-int/2addr v5, v10

    sub-int/2addr v6, v5

    int-to-byte v5, v6

    const/16 v6, 0x1dc

    int-to-short v6, v6

    invoke-static {v5, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-array v8, v14, [Ljava/lang/Class;

    aget-byte v10, v0, v31

    int-to-byte v10, v10

    invoke-static {v10, v12, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const/16 v25, 0x0

    aput-object v9, v8, v25

    invoke-virtual {v5, v8}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_86
    .catchall {:try_start_86 .. :try_end_86} :catchall_2e

    :try_start_87
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v5

    aget-byte v8, v0, v17

    const/16 v37, 0x1

    add-int/lit8 v8, v8, -0x1

    int-to-byte v8, v8

    invoke-static {v8, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const/16 v25, 0x0

    aget-byte v9, v0, v25

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    long-to-int v10, v10

    mul-int/lit16 v11, v9, 0x1a5

    neg-int v11, v11

    neg-int v11, v11

    const/16 v13, 0x1a3

    and-int v14, v13, v11

    or-int/2addr v11, v13

    add-int/2addr v14, v11

    xor-int v11, v9, v10

    and-int v13, v9, v10

    or-int/2addr v11, v13

    not-int v11, v11

    mul-int/lit16 v11, v11, 0x1a4

    add-int/2addr v14, v11

    mul-int/lit16 v11, v9, -0x1a4

    not-int v11, v11

    sub-int/2addr v14, v11

    const/16 v37, 0x1

    add-int/lit8 v14, v14, -0x1

    not-int v11, v9

    not-int v11, v11

    not-int v10, v10

    xor-int v13, v10, v9

    and-int/2addr v9, v10

    or-int/2addr v9, v13

    not-int v9, v9

    or-int/2addr v9, v11

    mul-int/lit16 v9, v9, 0x1a4

    neg-int v9, v9

    neg-int v9, v9

    not-int v9, v9

    sub-int/2addr v14, v9

    const/16 v37, 0x1

    add-int/lit8 v14, v14, -0x1

    int-to-byte v9, v14

    const/16 v10, 0x51

    int-to-byte v10, v10

    sget v11, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    xor-int/lit16 v13, v11, 0x182

    and-int/lit16 v11, v11, 0x182

    or-int/2addr v11, v13

    int-to-short v11, v11

    invoke-static {v9, v10, v11}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Class;

    const/16 v25, 0x0

    aput-object v38, v11, v25

    invoke-virtual {v8, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    invoke-virtual {v8, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_87
    .catchall {:try_start_87 .. :try_end_87} :catchall_2d

    .line 0
    sget v5, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    add-int/lit8 v5, v5, 0x35

    rem-int/lit16 v8, v5, 0x80

    sput v8, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v5, v5, 0x2

    .line 4000
    :try_start_88
    aget-byte v5, v0, v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8
    :try_end_88
    .catchall {:try_start_88 .. :try_end_88} :catchall_2c

    long-to-int v8, v8

    mul-int/lit16 v9, v5, 0x197

    neg-int v9, v9

    neg-int v9, v9

    const/16 v10, 0x195

    and-int v11, v10, v9

    or-int/2addr v9, v10

    add-int/2addr v11, v9

    not-int v9, v5

    xor-int v10, v9, v8

    and-int/2addr v9, v8

    or-int/2addr v9, v10

    not-int v9, v9

    not-int v10, v8

    xor-int/lit8 v13, v10, -0x1

    or-int/2addr v13, v10

    xor-int v14, v13, v5

    and-int/2addr v13, v5

    or-int/2addr v13, v14

    not-int v13, v13

    or-int/2addr v9, v13

    mul-int/lit16 v9, v9, -0x196

    add-int/2addr v11, v9

    not-int v9, v5

    xor-int v13, v9, v10

    and-int/2addr v9, v10

    or-int/2addr v9, v13

    xor-int/lit8 v13, v9, -0x1

    or-int/2addr v9, v13

    not-int v9, v9

    mul-int/lit16 v9, v9, -0x196

    neg-int v9, v9

    neg-int v9, v9

    or-int v13, v11, v9

    const/16 v37, 0x1

    shl-int/lit8 v13, v13, 0x1

    xor-int/2addr v9, v11

    sub-int/2addr v13, v9

    not-int v8, v8

    or-int/2addr v5, v10

    not-int v5, v5

    or-int/2addr v5, v8

    move/from16 v8, v24

    mul-int/2addr v5, v8

    or-int v9, v13, v5

    shl-int/lit8 v9, v9, 0x1

    xor-int/2addr v5, v13

    sub-int/2addr v9, v5

    int-to-byte v5, v9

    :try_start_89
    invoke-static {v5, v12, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aget-byte v6, v0, v35

    neg-int v6, v6

    int-to-byte v6, v6

    aget-byte v0, v0, v16

    int-to-byte v0, v0

    const/16 v9, 0x15d

    int-to-short v9, v9

    invoke-static {v6, v0, v9}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x0

    invoke-virtual {v5, v0, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_89
    .catchall {:try_start_89 .. :try_end_89} :catchall_2b

    :try_start_8a
    invoke-static/range {v47 .. v47}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v0, 0xd7e

    move/from16 v24, v8

    move-object/from16 v14, v28

    move-object/from16 v5, v44

    move/from16 v13, v48

    move-object/from16 v15, v50

    move/from16 v9, v52

    const/16 v25, 0x0

    const/16 v26, 0x4

    const/16 v28, 0x6

    goto/16 :goto_22

    :catchall_2b
    move-exception v0

    goto :goto_39

    :catchall_2c
    move-exception v0

    move/from16 v8, v24

    :goto_39
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_45

    throw v1

    :cond_45
    throw v0

    :catchall_2d
    move-exception v0

    move/from16 v8, v24

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_46

    throw v1

    :cond_46
    throw v0

    :catchall_2e
    move-exception v0

    move/from16 v8, v24

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_47

    throw v1

    :cond_47
    throw v0

    :catchall_2f
    move-exception v0

    move/from16 v8, v24

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_48

    throw v1

    :cond_48
    throw v0

    :catchall_30
    move-exception v0

    goto/16 :goto_3e

    :cond_49
    move/from16 v8, v24

    move-object/from16 v3, v53

    const/4 v4, 0x2

    new-array v0, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v2, v0, v25

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v2, v0, v6

    move-object/from16 v7, v54

    invoke-virtual {v7, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    xor-int/lit8 v2, v32, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;
    :try_end_8a
    .catchall {:try_start_8a .. :try_end_8a} :catchall_44

    :try_start_8b
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8b
    .catchall {:try_start_8b .. :try_end_8b} :catchall_4a

    .line 0
    sget v0, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    add-int/lit8 v0, v0, 0x61

    rem-int/lit16 v1, v0, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v0, v0, 0x2

    move/from16 v2, v52

    const/4 v1, 0x7

    const/4 v4, 0x1

    const/16 v25, 0x0

    const/16 v34, 0x0

    const/16 v37, 0x1

    goto/16 :goto_48

    :catchall_31
    move-exception v0

    move/from16 v8, v24

    move-object/from16 v3, v53

    .line 7000
    :try_start_8c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4a

    throw v1

    :cond_4a
    throw v0
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_8c} :catch_13
    .catchall {:try_start_8c .. :try_end_8c} :catchall_44

    :catch_13
    move-exception v0

    goto :goto_3a

    :catch_14
    move-exception v0

    move/from16 v8, v24

    move-object/from16 v3, v53

    :goto_3a
    :try_start_8d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v4, v2, v35

    neg-int v4, v4

    int-to-byte v4, v4

    aget-byte v5, v2, v20

    int-to-byte v5, v5

    xor-int/lit16 v7, v5, 0x3d2

    and-int/lit16 v9, v5, 0x3d2

    or-int/2addr v7, v9

    int-to-short v7, v7

    invoke-static {v4, v5, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0x20f

    aget-byte v4, v2, v4

    int-to-byte v4, v4

    const/16 v5, 0xf

    aget-byte v5, v2, v5

    int-to-byte v5, v5

    const/16 v6, 0x124

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_8d
    .catchall {:try_start_8d .. :try_end_8d} :catchall_44

    const/4 v4, 0x2

    :try_start_8e
    new-array v5, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v0, v5, v37

    const/16 v25, 0x0

    aput-object v1, v5, v25

    aget-byte v0, v2, v31

    int-to-byte v0, v0

    shl-int/lit8 v1, v12, 0x2

    int-to-short v1, v1

    invoke-static {v0, v12, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v2, v1, v25

    const-class v2, Ljava/lang/Throwable;

    const/16 v37, 0x1

    aput-object v2, v1, v37

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_8e
    .catchall {:try_start_8e .. :try_end_8e} :catchall_32

    :catchall_32
    move-exception v0

    :try_start_8f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4b

    throw v1

    :cond_4b
    throw v0

    :catchall_33
    move-exception v0

    move/from16 v8, v24

    move-object/from16 v3, v53

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4c

    throw v1

    :cond_4c
    throw v0

    :catchall_34
    move-exception v0

    goto :goto_3b

    :catchall_35
    move-exception v0

    move/from16 v48, v13

    move/from16 v8, v24

    move-object/from16 v3, v53

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4d

    throw v1

    :cond_4d
    throw v0

    :catchall_36
    move-exception v0

    move/from16 v48, v13

    move/from16 v8, v24

    move-object/from16 v3, v53

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4e

    throw v1

    :cond_4e
    throw v0

    :catchall_37
    move-exception v0

    move/from16 v48, v13

    :goto_3b
    move/from16 v8, v24

    move-object/from16 v3, v53

    goto/16 :goto_41

    :catchall_38
    move-exception v0

    move/from16 v52, v9

    move-object/from16 v50, v11

    move/from16 v48, v13

    goto :goto_3e

    :catchall_39
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    goto :goto_3d

    :catchall_3a
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    goto :goto_3c

    :catchall_3b
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    :goto_3c
    move-object/from16 v50, v15

    move/from16 v8, v24

    .line 4000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_4f

    throw v1

    :cond_4f
    throw v0

    :catchall_3c
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    :goto_3d
    move-object/from16 v50, v15

    :goto_3e
    move/from16 v8, v24

    goto/16 :goto_41

    :catchall_3d
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_50

    throw v1

    :cond_50
    throw v0

    :catchall_3e
    move-exception v0

    goto/16 :goto_40

    :catchall_3f
    move-exception v0

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_51

    throw v1

    :cond_51
    throw v0

    :catchall_40
    move-exception v0

    goto :goto_3f

    :catchall_41
    move-exception v0

    move-object/from16 v45, v8

    :goto_3f
    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_52

    throw v1

    :cond_52
    throw v0

    :catchall_42
    move-exception v0

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_53

    throw v1

    :cond_53
    throw v0

    :catchall_43
    move-exception v0

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_54

    throw v1

    :cond_54
    throw v0
    :try_end_8f
    .catchall {:try_start_8f .. :try_end_8f} :catchall_44

    :catchall_44
    move-exception v0

    goto :goto_41

    :catchall_45
    move-exception v0

    move-object/from16 v45, v8

    :goto_40
    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    :goto_41
    move-object v1, v0

    :goto_42
    :try_start_90
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_90
    .catchall {:try_start_90 .. :try_end_90} :catchall_46

    goto :goto_43

    :catchall_46
    move-exception v0

    :try_start_91
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_43
    throw v1

    :catchall_47
    move-exception v0

    move/from16 v27, v4

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    goto/16 :goto_45

    :catchall_48
    move-exception v0

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_55

    throw v1

    :cond_55
    throw v0

    :catchall_49
    move-exception v0

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_56

    throw v1

    :cond_56
    throw v0
    :try_end_91
    .catchall {:try_start_91 .. :try_end_91} :catchall_4a

    :catchall_4a
    move-exception v0

    goto :goto_45

    :catchall_4b
    move-exception v0

    :goto_44
    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    goto :goto_45

    :catchall_4c
    move-exception v0

    move-object/from16 v38, v1

    move-object/from16 v41, v2

    move/from16 v39, v3

    move/from16 v42, v4

    move-object/from16 v40, v5

    move-object/from16 v45, v8

    move/from16 v52, v9

    move/from16 v35, v10

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/16 v27, 0x5

    const/16 v36, -0x2

    .line 0
    :goto_45
    :try_start_92
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_92} :catch_15

    long-to-int v1, v1

    move/from16 v2, v52

    mul-int/lit16 v9, v2, -0x2a3

    const/16 v3, 0x2a5

    or-int v4, v3, v9

    const/16 v37, 0x1

    shl-int/lit8 v4, v4, 0x1

    xor-int/2addr v3, v9

    sub-int/2addr v4, v3

    xor-int/lit8 v3, v1, 0x1

    and-int/lit8 v5, v1, 0x1

    or-int/2addr v3, v5

    not-int v5, v2

    xor-int v6, v3, v5

    and-int/2addr v3, v5

    or-int/2addr v3, v6

    mul-int/lit16 v3, v3, -0x2a4

    add-int/2addr v4, v3

    xor-int/lit8 v3, v5, 0x1

    const/16 v37, 0x1

    and-int/lit8 v5, v5, 0x1

    or-int/2addr v3, v5

    not-int v3, v3

    not-int v5, v1

    xor-int/lit8 v6, v5, 0x1

    and-int/lit8 v5, v5, 0x1

    or-int/2addr v5, v6

    not-int v5, v5

    or-int/2addr v3, v5

    mul-int/lit16 v3, v3, 0x2a4

    or-int v5, v4, v3

    shl-int/lit8 v5, v5, 0x1

    xor-int/2addr v3, v4

    sub-int/2addr v5, v3

    not-int v3, v2

    xor-int v4, v36, v3

    and-int v6, v36, v3

    or-int/2addr v4, v6

    not-int v4, v4

    not-int v6, v1

    xor-int v7, v3, v6

    and-int/2addr v3, v6

    or-int/2addr v3, v7

    not-int v3, v3

    xor-int v6, v4, v3

    and-int/2addr v3, v4

    or-int/2addr v3, v6

    xor-int/lit8 v4, v2, 0x1

    and-int/lit8 v6, v2, 0x1

    or-int/2addr v4, v6

    xor-int v6, v4, v1

    and-int/2addr v1, v4

    or-int/2addr v1, v6

    not-int v1, v1

    xor-int v4, v3, v1

    and-int/2addr v1, v3

    or-int/2addr v1, v4

    mul-int/lit16 v1, v1, 0x2a4

    xor-int v3, v5, v1

    and-int/2addr v1, v5

    const/16 v37, 0x1

    shl-int/lit8 v1, v1, 0x1

    add-int/2addr v3, v1

    const/4 v1, 0x7

    :goto_46
    if-ge v3, v1, :cond_58

    sget v4, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    or-int/lit8 v5, v4, 0x1f

    shl-int/lit8 v5, v5, 0x1

    xor-int/lit8 v4, v4, 0x1f

    sub-int/2addr v5, v4

    rem-int/lit16 v4, v5, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    const/16 v30, 0x2

    rem-int/lit8 v5, v5, 0x2

    :try_start_93
    aget-boolean v4, v28, v3

    if-eqz v4, :cond_57

    const/16 v34, 0x0

    sput-object v34, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    sput-object v34, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_93} :catch_15

    const/16 v25, 0x0

    const/16 v37, 0x1

    goto/16 :goto_47

    :cond_57
    const/16 v34, 0x0

    or-int/lit8 v4, v3, 0x2b

    const/16 v37, 0x1

    shl-int/lit8 v4, v4, 0x1

    xor-int/lit8 v3, v3, 0x2b

    sub-int/2addr v4, v3

    xor-int/lit8 v3, v4, -0x2a

    and-int/lit8 v4, v4, -0x2a

    shl-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    const/16 v37, 0x1

    goto :goto_46

    :cond_58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    :try_start_94
    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    aget-byte v2, v1, v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    long-to-int v3, v3

    mul-int/lit16 v4, v2, -0x29b

    const/16 v5, 0x537

    add-int/2addr v5, v4

    not-int v4, v2

    const/4 v6, -0x1

    xor-int v7, v6, v3

    or-int/2addr v7, v3

    not-int v7, v7

    xor-int v8, v4, v7

    and-int/2addr v4, v7

    or-int/2addr v4, v8

    mul-int/lit16 v4, v4, -0x29c

    xor-int v7, v5, v4

    and-int/2addr v4, v5

    const/16 v37, 0x1

    shl-int/lit8 v4, v4, 0x1

    add-int/2addr v7, v4

    not-int v2, v2

    xor-int v4, v2, v3

    and-int/2addr v2, v3

    or-int/2addr v2, v4

    not-int v2, v2

    xor-int v3, v6, v2

    or-int/2addr v2, v3

    mul-int/lit16 v2, v2, 0x538

    not-int v2, v2

    sub-int/2addr v7, v2

    add-int/lit16 v7, v7, -0x29d

    int-to-byte v2, v7

    aget-byte v3, v1, v20

    int-to-byte v3, v3

    const/16 v4, 0x452

    int-to-short v4, v4

    invoke-static {v2, v3, v4}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v2
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_94} :catch_15

    const/4 v4, 0x2

    :try_start_95
    new-array v3, v4, [Ljava/lang/Object;

    const/16 v37, 0x1

    aput-object v0, v3, v37

    const/16 v25, 0x0

    aput-object v2, v3, v25

    aget-byte v0, v1, v31

    int-to-byte v0, v0

    shl-int/lit8 v1, v12, 0x2

    int-to-short v1, v1

    invoke-static {v0, v12, v1}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/16 v25, 0x0

    aput-object v2, v1, v25

    const-class v2, Ljava/lang/Throwable;

    const/16 v37, 0x1

    aput-object v2, v1, v37

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    throw v0
    :try_end_95
    .catchall {:try_start_95 .. :try_end_95} :catchall_4d

    :catchall_4d
    move-exception v0

    :try_start_96
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_59

    throw v1

    :cond_59
    throw v0
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_96} :catch_15

    :cond_5a
    move-object/from16 v38, v1

    move-object/from16 v41, v2

    move/from16 v39, v3

    move/from16 v42, v4

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move/from16 v37, v7

    move-object/from16 v45, v8

    move v2, v9

    move/from16 v35, v10

    move/from16 v48, v13

    move-object/from16 v28, v14

    move-object/from16 v50, v15

    move/from16 v8, v24

    const/4 v1, 0x7

    const/16 v27, 0x5

    :goto_47
    move/from16 v4, v42

    :goto_48
    add-int/lit8 v9, v2, 0x1

    move/from16 v24, v8

    move-object/from16 v14, v28

    move-object/from16 v6, v34

    move/from16 v10, v35

    move/from16 v7, v37

    move-object/from16 v1, v38

    move/from16 v3, v39

    move-object/from16 v5, v40

    move-object/from16 v2, v41

    move-object/from16 v8, v45

    move/from16 v13, v48

    move-object/from16 v15, v50

    const/16 v26, 0x4

    const/16 v28, 0x6

    const/16 v30, 0x2

    goto/16 :goto_12

    :cond_5b
    sget v0, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    add-int/lit8 v0, v0, 0x7d

    rem-int/lit16 v1, v0, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    const/16 v30, 0x2

    rem-int/lit8 v0, v0, 0x2

    return-void

    :catchall_4e
    move-exception v0

    :try_start_97
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_5c

    throw v1

    :cond_5c
    throw v0

    :catchall_4f
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_5d

    throw v1

    :cond_5d
    throw v0

    :catchall_50
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_5e

    throw v1

    :cond_5e
    throw v0
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_97} :catch_15

    :catch_15
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_51
    move-exception v0

    .line 2000
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_5f

    throw v1

    :cond_5f
    throw v0

    :array_0
    .array-data 1
        0x26t
        0x60t
        0x6at
        -0x76t
        0x54t
        -0x58t
        -0x1at
        -0x77t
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

.method public static getCurrencyIso4217Code(I)I
    .locals 8

    const/4 v0, 0x2

    .line 65350
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v2, v1, 0x61

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v2, v0

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    const/16 v4, 0xb

    div-int/2addr v4, v3

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    :goto_0
    xor-int/lit8 v4, v1, 0x55

    and-int/lit8 v1, v1, 0x55

    const/4 v5, 0x1

    shl-int/2addr v1, v5

    add-int/2addr v4, v1

    rem-int/lit16 v1, v4, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v4, v0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v4, 0x1b

    aget-byte v4, v1, v4

    int-to-byte v4, v4

    const/16 v6, 0x52

    aget-byte v6, v1, v6

    int-to-byte v6, v6

    const/16 v7, 0x233

    int-to-short v7, v7

    invoke-static {v4, v6, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    check-cast v6, Ljava/lang/ClassLoader;

    invoke-static {v4, v5, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const/16 v6, 0x2ce

    aget-byte v6, v1, v6

    int-to-byte v6, v6

    const/16 v7, 0x1ab

    aget-byte v1, v1, v7

    int-to-byte v1, v1

    const/16 v7, 0x48f

    int-to-short v7, v7

    invoke-static {v6, v1, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-virtual {v4, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v1, v1, 0x29

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v1, v0

    return p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    throw v0

    :cond_1
    throw p0
.end method

.method public static getCurrencyIso4217Code(Ljava/lang/Object;)I
    .locals 8

    const/4 v0, 0x2

    .line 65351
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    and-int/lit8 v2, v1, 0x3f

    or-int/lit8 v1, v1, 0x3f

    add-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v2, v0

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    const/16 v4, 0x2e

    div-int/2addr v4, v3

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    :goto_0
    add-int/lit8 v1, v1, 0x33

    rem-int/lit16 v4, v1, 0x80

    sput v4, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/2addr v1, v0

    if-nez v1, :cond_1

    const/4 v1, 0x3

    rem-int/lit8 v1, v1, 0x5

    :cond_1
    :try_start_0
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    sget-object v1, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v4, 0x1b

    aget-byte v4, v1, v4

    int-to-byte v4, v4

    const/16 v5, 0x52

    aget-byte v5, v1, v5

    int-to-byte v5, v5

    const/16 v6, 0x233

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/ClassLoader;

    const/4 v6, 0x1

    invoke-static {v4, v6, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const/16 v5, 0x1c4

    aget-byte v5, v1, v5

    int-to-byte v5, v5

    const/16 v7, 0x1ab

    aget-byte v1, v1, v7

    int-to-byte v1, v1

    sget v7, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    or-int/lit16 v7, v7, 0x40a

    int-to-short v7, v7

    invoke-static {v5, v1, v7}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v1

    new-array v5, v6, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    aput-object v6, v5, v3

    invoke-virtual {v4, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    add-int/lit8 v1, v1, 0x9

    rem-int/lit16 v2, v1, 0x80

    sput v2, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v1, v0

    return p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_2

    throw v0

    :cond_2
    throw p0
.end method

.method public static getMediationNetwork(CII)Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x2

    .line 65352
    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    and-int/lit8 v2, v1, 0x59

    or-int/lit8 v3, v1, 0x59

    add-int/2addr v2, v3

    rem-int/lit16 v3, v2, 0x80

    sput v3, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/2addr v2, v0

    sget-object v2, Lcom/appsflyer/internal/AFi1fSDK;->d:Ljava/lang/Object;

    and-int/lit8 v3, v1, 0x69

    or-int/lit8 v1, v1, 0x69

    add-int/2addr v3, v1

    rem-int/lit16 v1, v3, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/2addr v3, v0

    and-int/lit8 v3, v1, 0x4f

    or-int/lit8 v1, v1, 0x4f

    add-int/2addr v3, v1

    rem-int/lit16 v1, v3, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v3, v0

    const/4 v1, 0x3

    :try_start_0
    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v3, p2

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v3, p1

    sget-object p0, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v4, 0x1b

    aget-byte v4, p0, v4

    int-to-byte v4, v4

    const/16 v5, 0x52

    aget-byte v5, p0, v5

    int-to-byte v5, v5

    const/16 v6, 0x233

    int-to-short v6, v6

    invoke-static {v4, v5, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/appsflyer/internal/AFi1fSDK;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/ClassLoader;

    invoke-static {v4, p2, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const/16 v5, 0x1fa

    aget-byte v5, p0, v5

    int-to-byte v5, v5

    const/16 v6, 0x1ab

    aget-byte p0, p0, v6

    int-to-byte p0, p0

    const/16 v6, 0x468

    int-to-short v6, v6

    invoke-static {v5, p0, v6}, Lcom/appsflyer/internal/AFi1fSDK;->$$c(IIS)Ljava/lang/String;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, p1

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v1, p2

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p1, v1, v0

    invoke-virtual {v4, p0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    throw p1

    :cond_0
    throw p0
.end method

.method private static getRevenue(II)V
    .locals 1

    const/4 p0, 0x2

    .line 65354
    rem-int p1, p0, p0

    sget p1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    add-int/lit8 p1, p1, 0x31

    rem-int/lit16 v0, p1, 0x80

    sput v0, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    rem-int/2addr p1, p0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    throw p0
.end method

.method static init$0()V
    .locals 5

    const/4 v0, 0x2

    rem-int v1, v0, v0

    sget v1, Lcom/appsflyer/internal/AFi1fSDK;->$11:I

    and-int/lit8 v2, v1, 0xb

    or-int/lit8 v1, v1, 0xb

    add-int/2addr v2, v1

    rem-int/lit16 v1, v2, 0x80

    sput v1, Lcom/appsflyer/internal/AFi1fSDK;->$10:I

    rem-int/2addr v2, v0

    const-string v0, "ISO-8859-1"

    const-string v1, ")\u009f5\u00bb\u00f3\n\u00f2\u0003\u0006\u00056\u00c7\u00f5\u0011\u00f1\u0008\u00ff\u0006\u00f0E\u00eb\u00d4\u0003\u00fd\u00fd\u00f6\u00f7\u0010\u00f4\u0002>\u00ce\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3C\u00c6\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5=\u00ee\u00fb\u00dd8\u00cf\u000f\u000f\u00f9\u00f8\u0000\u00f4\u0002?\u00cd\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3\u00f3\n\u00f2\u0003\u0006\u00056\u00cd\u00f1\u0000B\u00ed\u00de\u00ef\u000b\u00f3\r\u00f5\u00fb%\u00ec\u00f6\r\u0004\u00fd\u00ee\u0003\u0000\r\u00f7\u00fa3\u00d1\u0000\u0004\u0003\u0006\u0002\u00ed\u000b\u00fa\u0001\u00f3\n\u00f2\u0003\u0006\u00056\u00cd\u00f1\u0000B\u00ed\u00d1\u0000)\u00db\u00fd\r\u0001\u00f5\u00f9\u0002\u00f1+\u00db\u0005\u00f5\u000b\u0008\u00f5+\u00d1\u0000\u0004\u0003\u0006\u0002\u00ed\u000b\u00fa\u0001\u0002\u00f1.\u00dd\u00fd\u0007\u00f2/\u00db\u00f7\u0002\u00f11\u00d4\u000b\u00ff\"\u00e2\u00fe\u00fb\u0003!\u00db\u00f7\u0002\u00f11\u00e2\u00fe\u00fb\u0003!\u00db\u00f7\u00cb\u0003\u00ed\u00132\u00cb\u0003\u00ed\u00132\t\u00eb\u00153\u00c5\u00faA\u00e8\u00dd\u00fd\u0007\t\u00eb\u00153\u00c5\u00faA\u00ba\u0007\u00fd\u000c\u00fb\u00f7\t\u00eb\u00153\u00c2\u000b\u00f3\u00079\u00db\u00da\u0006\u00ff\u000f\u00f8\u0002\u00f1$\u00de\u0003\u00ff\u000b\u00f3\u00fe\u00fb\u00f4\u000b\u00ff\u0006\u00fc\u0002\u00fe\u00fb\u0003\u00f3\n\u00f2\u0003\u0006\u00056\u00bf\u00fcE\u00ec\u00cd\u000c\u00fd\u0008@\u00ce\u0011\u00f3\u00ff\n\u00fa\u0001\u000f\u00f9\u00ec\u0016\u00fb\u00fa\u0002\u00f3\u0017\u00e5\t\u00f5\u000f\u0015\u00fa\u0016\u00f8\t\u00eb\u00153\u00c5\u00faA\u00e5\u00fa\n\u00cd\u0015\u00fe\u00f5\u00fc\u000b\u00fa\u0001\u00ee\u0003\u0000\r\u00f7\u00fa \u00eb\u00fc\u0008\u0018\u00e4\u00fd\u0000\u0003\u00f6\t\u00eb\u00153\u00c5\u00faA\u00e8\u00dd\u00fd\u0007\u0016\u00da\u0001\u0004\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\u00f7\u00fd\u00fc\u000e\u0015\u00fd\u0013\u00f8\u00ce\u00ee\u0000\u000e\u00f1\u0001D\u00cc\u00f4\u0002>\u00ce\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3C\u00c6\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5=\u00fd\u00fa\u0004\u0000\u00ff\u0003\u0002\u00f9\u00d6+\u00d01\u00d4\u00fb-\u0002\u00d46\u0002\u00f1\"\u00ed\u00f2\u0004\u00fa\u0003\u000f\u00fe\t\u00eb\u00153\u00c0\t\u00f1F\u00d9\u0003\u0006\u0002\u00f1$\u00ef\u00ed\u000c\t\u00eb\u00153\u00c5\u00faA\u00ec\u00cd\u000f\u0000\u0001\u00f3\r\u0001\u001b\u00db\u00fe\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\t\u00eb\u00153\u00c5\u00faA\u00e5\u00db\u00fe\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\t\u00eb\u00153\u00c5\u00faA\u00ea\u00e3\u00ed\u0013\u0018\u00db\u00fe\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\r\u0004\u00fd\u001e\u00d1\t\u0000\u00f3\t\u00eb\u00153\u00c5\u00faA\u00ec\u00c9\u0005\u000f$\u00cf\u0000\u0011\u00e80\u00db\u00fe\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\u00f4\u0002?\u00cd\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3D\u00c5\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5>\u00ed\u00fb\u00db:\u00bf\u001f\u000f\u00f9\u00f4\u0002?\u00cd\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3D\u00c5\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5>\u00ed\u00fb\u00dd8\u00cf\u000f\u000f\u00f9\u00f8\u0000\u00fb\u0005\u00dd\u0012\u00ed\u00ef\u0011\u00f7\u00f9\u0010!\u00e3\u00ed\u0013\u0008\u0002\u00f9\r\u0004\u00fd\u000e\u00f1\"\u00ed\u0004\u00fd\u0015\u00e1\u0002\u00f3\u0015\u00fc\u0014\u00f8\u0005\t\u00f5\u000f\u0002\u00f1.\u0002\t\u00eb\u00153\u00c5\u00faA\u00e8\u00dd\u00fd\u0007!\u00df\u00f2\u0010\u00f1\t\u00f9\u00fc\u0005\u00fd\u00fa\u000b\u000b\u0003\u00f5\u00f6\r\u00fe=\u00bb\u00fa\u0006\u00ff\u000f\u00f8?\u00ea\u00df\u00ed2\u00dd\u00fd\u0007\u00fd\u000e\u00fd \u00df\u00ed\u0002\u00f13\u00df\u00ef\u0004\u0003\u00f7\u0001\u000f\u0015\u00ef\u00ed\u000c\u00ff\u00f9\u0007\u00f1\u000f\u0002\u00f11\u00d7\u000b\u00ee\u0000\'\u00dd\u000e\u00fd\u00ff\u00f3\t\u00eb\u00153\u00b9\u0001\u000b\u00fd>\u00b4\u0011\u00f9B\u00d4\u00f1\u00f9\'\u00db\u00fe\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\u0002\u00f1&\u00e9\u00ed\u0004/\u00d7\u00fa\u0002\u00f9\t\u00eb\u00153\u00b9\u0001\u000b\u00fd>\u00b4\u0011\u00f9B\u00d4\u00f1\u00f9+\u00d7\u00fa\u0002\u00f9\u0002\u00f1!\u00ea\u00ef\u0015\t\u00eb\u00153\u00c5\u00faA\u00ec\u00c9\u0005\u000f$\u00cf\u0000\u0011\u00e8*\u00da\u0001\u0004\u00fb\u0001!\u00df\u0002\r\u0004\u00f4\u0005-\u00c9\u0005\u000f$\u00cf\u0000\u0011\u00e8\t\u00eb\u00153\u00c5\u00faA\u00eb\u00d7\u00fd\u00fc\u000e\u0004\u00ff\u00f6\u0007\u0003\u00f5\u00f6\r\u00fe=\u00bb\u00fa\u0006\u00ff\u000f\u00f8?\u00e5\u00db!\u00e8\u00f8\u00fe\u00fd\u00f95\u00df\u00ed5\u00d7\u000b\u00ee\u0000\'\u00dd\u000e\u00fd\u00ff\u00f3\t\u00eb\u00153\u00c0\u0005\u00faA\u00ec\u00c9\u0005\u000f#\u00cd\u000f\u0000\u0001\u00f3\t\u00eb\u00153\u00c2\u000b\u00f3\u00079\u00eb\u00d7\u000b\u00ee\u0000\'\u00dd\u000e\u00fd\u00ff\u00f3\u0005\u0011\u00f1\u0003\u00f5\u00f6\r\u00fe=\u00bb\u00fa\u0006\u00ff\u000f\u00f8?\u00ec\u00e1\u00ee\u000e!\u00df\u00ed5\u00d7\u000b\u00ee\u0000\'\u00dd\u000e\u00fd\u00ff\u00f3\u000f\u00ed\u000c\u001c\u00e3\u00f6\u00ff\r\u00ed\u000b\u00f3\u0011\u0019\u00e3\u0007\u00f0\u0011\u00ef\u00f95\u00db\u00f7\r\u0002\u00ef\u0005\u00fd\t\u0004\u00f2\r\u00ed\u000b\u00f3\u0011\u0019\u00e3\u0007\u00f0\u0011\u00ef\u00f9)\u00ef\u00ed\u000c#\u00d9\u0007\u00f8\u0008\u00f7\u00fa\u0001\u0002\u00f11\u00d4\u0002\u00fd\u0001\u0001\t\u00f7\u00fa \u00db\t\u000b\u0015\u00f8\u0018\u00f8\u00fd\u000e\u00fd!\u00d7\u000b\u00ee\u0000\u00f4\u0002>\u00ce\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3C\u00c6\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5=\u00ee\u00fb\u00dd8\u00cb\u0013\u000f\u00f9\'\u00ad\u00ce\u00ee\u0000\u000e\u00f1\u0001D\u00cc\u00f4\u0002>\u00ce\u00f1\u0000\u00fd\r\u00fa\u00f3\u0014\u00f3C\u00c6\u00fb\u00fa\u000f\u00f3\u0004\r\u00f5=\u00cb3\u00cf\u0000/\u00fa\u0005\u00d2\u0001)\u00ff\u0008\u00fe\u00fb\u00d24\u00ce7\u0015\u00f9\u0017\u00f8\u00ba\u00ffO\u00ba\u0005\u00f5\u0000\n\u0001\u00fe\u00f8\u00f8S\u00b4\u0007\u00ff\u00f2K\u0002\u00f1\'\u00e8\u0001\u00fb\u0008\u00ed\u000b\u00fa\u0001 \u00e9\u00f1\u00fd\u0008\u00fd\u0007\u0002\u00f11\u00ce\u0003\u0000\r\u00f7\u000b\u00ea0\u00d6\u0004;\u0002\u0001\u00fa\u00f4\u00d4\u000b\u00ff\u0002\u00f1\"\u00ed\u00ef\u0011\u00f7\u00f9\u0010"

    const/4 v3, 0x0

    const/16 v4, 0x49d

    if-eqz v2, :cond_0

    new-array v2, v4, [B

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v0, 0x45

    :goto_0
    sput v0, Lcom/appsflyer/internal/AFi1fSDK;->$$b:I

    return-void

    :cond_0
    new-array v2, v4, [B

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v2, Lcom/appsflyer/internal/AFi1fSDK;->$$a:[B

    const/16 v0, 0x70

    goto :goto_0
.end method
