.class public Lcom/gameanalytics/sdk/validators/GAValidator;
.super Ljava/lang/Object;
.source "GAValidator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static validateAdEvent(Lcom/gameanalytics/sdk/GAAdAction;Lcom/gameanalytics/sdk/GAAdType;Ljava/lang/String;Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 6

    .line 330
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/GAAdAction;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    .line 332
    const-string p0, "Validation fail - ad event - adAction: Ad action was unsupported value."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 333
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->AdEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdAction:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 335
    :cond_0
    invoke-virtual {p1}, Lcom/gameanalytics/sdk/GAAdType;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1

    .line 337
    const/4 p0, 0x0

    sget-object p0, Lcom/google/zxing/qrcode/decoder/UU/eYlN;->JDSmTvbHiv:Ljava/lang/String;

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 338
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->AdEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    .line 340
    invoke-static {p2, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateShortString(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    .line 342
    const-string p0, "Validation fail - ad event - message: Ad SDK name cannot be above 32 characters."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 343
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->AdEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdSdkName:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 345
    :cond_2
    invoke-static {p3, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_3

    .line 347
    const/4 p0, 0x0

    sget-object p0, Landroidx/legacy/coreutils/ynkh/lcSIi;->tMIsCdVthyoYD:Ljava/lang/String;

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 348
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->AdEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdPlacement:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static validateAdNetworkName(Ljava/lang/String;)Z
    .locals 1

    .line 586
    const-string v0, "^(mopub|fyber|ironsource|topon|hyperbid|max|aequus|admob)$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static validateAdNetworkVersion(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 591
    const-string v0, "^[0-9]{0,5}(\\.[0-9]{0,5}){0,3}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateAppBuild(Ljava/lang/Integer;)Z
    .locals 1

    .line 625
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 629
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " is not a valid version code. Check your Gradle file."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GameAnalytics"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static validateAppSignature(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 635
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateString(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 639
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid app signature."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "GameAnalytics"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static validateAppVersion(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 615
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateString(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 619
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid version name. Check your Gradle file."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "GameAnalytics"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static varargs validateArrayOfStrings(JJZLjava/lang/String;[Ljava/lang/String;)Z
    .locals 5

    .line 744
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 746
    const-string p5, "Array"

    :cond_0
    const/4 v0, 0x0

    if-nez p6, :cond_1

    .line 751
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " validation failed: array cannot be null. "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_1
    if-nez p4, :cond_2

    .line 756
    array-length p4, p6

    if-nez p4, :cond_2

    .line 758
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " validation failed: array cannot be empty. "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_2
    const-wide/16 v1, 0x0

    cmp-long p4, p0, v1

    if-lez p4, :cond_3

    .line 763
    array-length p4, p6

    int-to-long v3, p4

    cmp-long p4, v3, p0

    if-lez p4, :cond_3

    .line 765
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " validation failed: array cannot exceed "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " values. It has "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    array-length p1, p6

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " values."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    .line 770
    :cond_3
    array-length p0, p6

    move p1, v0

    :goto_0
    if-ge p1, p0, :cond_7

    aget-object p4, p6, p1

    if-nez p4, :cond_4

    move v3, v0

    goto :goto_1

    .line 772
    :cond_4
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v3

    :goto_1
    if-nez v3, :cond_5

    .line 776
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " validation failed: contained an empty string."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_5
    cmp-long v4, p2, v1

    if-lez v4, :cond_6

    int-to-long v3, v3

    cmp-long v3, v3, p2

    if-lez v3, :cond_6

    .line 783
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " validation failed: a string exceeded max allowed length (which is: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "). String was: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public static validateBuild(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 563
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateShortString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static validateBundleID(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 605
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateMediumString(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 609
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid application ID. Check your Gradle file."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "GameAnalytics"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static validateBusinessEvent(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/ReceiptInfo;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 6

    .line 99
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateCurrency(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Validation fail - business event - currency: Cannot be (null) and need to be A-Z, 3 characters and in the standard at openexchangerates.org. Failed currency: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 102
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidCurrency:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-gez p0, :cond_1

    .line 107
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Validation fail - business event - amount: Cannot be less then 0. Failed amount: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    move-wide p2, p1

    .line 108
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    move-wide p3, p2

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    move-wide p4, p3

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    move-wide p5, p4

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-wide v0, p5

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p6, ""

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_1
    const/4 p0, 0x1

    .line 112
    invoke-static {p3, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateShortString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_2

    .line 114
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - cartType. Cannot be above 32 length. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 115
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    move-object p6, p3

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->CartType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_2
    const/4 p0, 0x0

    .line 119
    invoke-static {p4, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    .line 121
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemType: Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 122
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    move-object p6, p4

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_3
    move-object v5, p4

    .line 126
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 128
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemType: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 129
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 133
    :cond_4
    invoke-static {p5, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_5

    .line 135
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemId. Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 136
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object p6, p5

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_5
    move-object v5, p5

    .line 139
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 141
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemId: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 142
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_6
    if-nez p6, :cond_7

    .line 147
    const-string p0, "Validation fail - business event - receipt info cannot be null"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 148
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ReceiptInfo:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string p6, ""

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    .line 152
    :cond_7
    iget-object p0, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->store:Ljava/lang/String;

    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateStore(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_8

    .line 154
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - store: Is not one of the allowed values. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->store:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 155
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidStore:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Store:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    iget-object p6, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->store:Ljava/lang/String;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    .line 159
    :cond_8
    iget-object p0, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->purchaseToken:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 161
    const-string p0, "Validation fail - business event - purchaseToken: cannot be empty"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 162
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidPurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->PurchaseToken:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    iget-object p6, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->purchaseToken:Ljava/lang/String;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    .line 166
    :cond_9
    iget-object p0, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->productId:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 168
    const-string p0, "Validation fail - business event - productId: cannot be empty"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 169
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProductId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    iget-object p6, p6, Lcom/gameanalytics/sdk/events/ReceiptInfo;->productId:Ljava/lang/String;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static validateBusinessEvent(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 6

    .line 35
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateCurrency(Ljava/lang/String;)Z

    move-result p8

    if-nez p8, :cond_0

    .line 37
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Validation fail - business event - currency: Cannot be (null) and need to be A-Z, 3 characters and in the standard at openexchangerates.org. Failed currency: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 38
    new-instance p2, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidCurrency:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p6, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object p7, p0

    invoke-direct/range {p2 .. p7}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p2

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-gez p0, :cond_1

    .line 43
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Validation fail - business event - amount: Cannot be less then 0. Failed amount: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    move-wide p2, p1

    .line 44
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    move-wide p3, p2

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    move-wide p4, p3

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    move-wide p5, p4

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-wide p6, p5

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p6, ""

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_1
    const/4 p0, 0x1

    .line 48
    invoke-static {p3, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateShortString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_2

    .line 50
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - cartType. Cannot be above 32 length. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 51
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    move-object p6, p3

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidShortString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->CartType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_2
    const/4 p0, 0x0

    .line 55
    invoke-static {p4, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemType: Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 58
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    move-object p6, p4

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_3
    move-object v5, p4

    .line 62
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 64
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemType: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 65
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 69
    :cond_4
    invoke-static {p5, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_5

    .line 71
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemId. Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 72
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object p6, p5

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_5
    move-object v5, p5

    .line 75
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 77
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - itemId: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 78
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 82
    :cond_6
    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_7

    .line 85
    invoke-static {p7}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateStore(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    .line 87
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - business event - store: Is not one of the allowed values. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 88
    new-instance p1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->BusinessEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidStore:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Store:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object p6, p7

    invoke-direct/range {p1 .. p6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p1

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static validateChannelId(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 645
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateMediumString(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public static validateClientTs(J)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    const-wide v0, 0x174876e7ffL

    cmp-long p0, p0, v0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateConnectionType(Ljava/lang/String;)Z
    .locals 1

    .line 600
    const-string v0, "^(wwan|wifi|lan|offline)$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static validateCurrency(Ljava/lang/String;)Z
    .locals 2

    .line 435
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 439
    :cond_0
    const-string v0, "^[A-Z]{3}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs validateCustomDimensions([Ljava/lang/String;)Z
    .locals 7

    const/4 v4, 0x0

    .line 655
    const-string v5, "custom dimensions"

    const-wide/16 v0, 0x14

    const-wide/16 v2, 0x20

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateArrayOfStrings(JJZLjava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static validateDesignEvent(Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 8

    .line 299
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventIdLength(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Validation fail - design event - eventId: Cannot be (null) or empty. Only 5 event parts allowed separated by :. Each part need to be 64 characters or less. String: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 302
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->DesignEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->EventId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    :cond_0
    move-object v6, p0

    .line 304
    invoke-static {v6}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventIdCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 306
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Validation fail - design event - eventId: Non valid characters. Only allowed A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 307
    new-instance v2, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->DesignEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventIdCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object v7, v6

    sget-object v6, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->EventId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v2 .. v7}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v2

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static validateDimension01(Ljava/lang/String;)Z
    .locals 2

    .line 700
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 704
    :cond_0
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->hasAvailableCustomDimensions01(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public static validateDimension02(Ljava/lang/String;)Z
    .locals 2

    .line 714
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 718
    :cond_0
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->hasAvailableCustomDimensions02(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public static validateDimension03(Ljava/lang/String;)Z
    .locals 2

    .line 728
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 732
    :cond_0
    invoke-static {p0}, Lcom/gameanalytics/sdk/state/GAState;->hasAvailableCustomDimensions03(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public static validateEngineVersion(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 572
    const-string v0, "^(unity|unreal|corona|marmalade|cocos2d|xamarin|lumberyard|gamemaker|defold|nativescript|cordova|construct|stencyl|godot) [0-9]{0,5}(\\.[0-9]{0,5}){0,2}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateErrorEvent(Lcom/gameanalytics/sdk/GAErrorSeverity;Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 6

    .line 315
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/GAErrorSeverity;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    .line 317
    const-string p0, "Validation fail - error event - severity: Severity was unsupported value."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 318
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ErrorEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidSeverity:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Severity:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 p0, 0x1

    .line 320
    invoke-static {p1, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateLongString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_1

    .line 322
    const-string p0, "Validation fail - error event - message: Message cannot be above 8192 characters."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 323
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ErrorEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidLongString:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Message:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static validateEventIdCharacters(Ljava/lang/String;)Z
    .locals 2

    .line 480
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 485
    :cond_0
    const-string v0, "^[A-Za-z0-9\\s\\-_\\.\\(\\)\\!\\?]{1,64}(:[A-Za-z0-9\\s\\-_\\.\\(\\)\\!\\?]{1,64}){0,4}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static validateEventIdLength(Ljava/lang/String;)Z
    .locals 2

    .line 466
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 471
    :cond_0
    const-string v0, "^[^:]{1,64}(?::[^:]{1,64}){0,4}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static validateEventPartCharacters(Ljava/lang/String;)Z
    .locals 1

    .line 457
    const-string v0, "^[A-Za-z0-9\\s\\-_\\.\\(\\)\\!\\?]{1,64}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static validateEventPartLength(Ljava/lang/String;Z)Z
    .locals 0

    .line 448
    invoke-static {p0, p1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static validateImpressionEvent(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 7

    .line 355
    invoke-static {p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAdNetworkName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 357
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ImpressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkName:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetwork:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    .line 360
    :cond_0
    invoke-static {p1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateAdNetworkVersion(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 362
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ImpressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->AdNetworkVersion:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_1
    if-eqz p2, :cond_5

    .line 365
    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 370
    :cond_2
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 373
    :cond_3
    :try_start_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 375
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 376
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 378
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Impression event field: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " is empty."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 379
    invoke-static {v5}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 380
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ImpressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_4
    const/4 p0, 0x0

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 386
    const-string p1, "An exception occurred while validating an impression event."

    invoke-static {p1}, Lcom/gameanalytics/sdk/logging/GALogger;->e(Ljava/lang/String;)V

    .line 387
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 388
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ImpressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 367
    :cond_5
    :goto_0
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ImpressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->ImpressionDataIsNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ImpressionData:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v6, ""

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1
.end method

.method public static validateKeys(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 423
    const-string v0, "^[A-z0-9]{32}$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 425
    const-string p0, "^[A-z0-9]{40}$"

    invoke-static {p1, p0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static validateLongString(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 540
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 545
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x2000

    if-le p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateMediumString(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 525
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 530
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x100

    if-le p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateProgressionEvent(Lcom/gameanalytics/sdk/GAProgressionStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 7

    .line 232
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/GAProgressionStatus;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    .line 234
    const-string p0, "Validation fail - progression event: Invalid progression status."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 235
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ProgressionStatus:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 239
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v0, ":"

    if-nez p0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 241
    const-string p0, "Validation fail - progression event: 03 found but 01+02 are invalid. Progression must be set as either 01, 01+02 or 01+02+03."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 242
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    .line 244
    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 246
    const-string p0, "Validation fail - progression event: 02 found but not 01. Progression must be set as either 01, 01+02 or 01+02+03"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 247
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    .line 249
    :cond_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 251
    const-string p0, "Validation fail - progression event: progression01 not valid. Progressions must be set as either 01, 01+02 or 01+02+03"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 252
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->WrongProgressionOrder:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Undefined:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    :cond_3
    const/4 p0, 0x0

    .line 256
    invoke-static {p1, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_4

    .line 258
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Validation fail - progression event - progression01: Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 259
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression01:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_4
    move-object v5, p1

    .line 261
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 263
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - progression event - progression01: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 264
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object v6, v5

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression01:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    .line 267
    :cond_5
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_7

    .line 269
    invoke-static {p2, p1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_6

    .line 271
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - progression event - progression02: Cannot be empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 272
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression02:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_6
    move-object v5, p2

    .line 274
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    .line 276
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - progression event - progression02: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 277
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object v6, v5

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression02:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    .line 281
    :cond_7
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_9

    .line 283
    invoke-static {p3, p1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_8

    .line 285
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - progression event - progression03: Cannot be empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 286
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression03:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_8
    move-object v5, p3

    .line 288
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_9

    .line 290
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - progression event - progression03: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 291
    new-instance v1, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ProgressionEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    move-object v6, v5

    sget-object v5, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Progression03:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {v1 .. v6}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v1

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public static varargs validateResourceCurrencies([Ljava/lang/String;)Z
    .locals 7

    const/4 v4, 0x0

    .line 661
    const-string v5, "resource currencies"

    const-wide/16 v0, 0x32

    const-wide/16 v2, 0x40

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateArrayOfStrings(JJZLjava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 667
    :cond_0
    array-length p0, v6

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-object v2, v6, v1

    .line 669
    const-string v3, "^[A-Za-z]+$"

    invoke-static {v2, v3}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 671
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "resource currencies validation failed: a resource currency can only be A-Z, a-z. String was: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static validateResourceEvent(Lcom/gameanalytics/sdk/GAResourceFlowType;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Lcom/gameanalytics/sdk/validators/ValidationResult;
    .locals 6

    .line 177
    invoke-virtual {p0}, Lcom/gameanalytics/sdk/GAResourceFlowType;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    .line 179
    const-string p0, "Validation fail - resource event - flowType: Invalid flow type."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 180
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidFlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->FlowType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 182
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 184
    const-string p0, "Validation fail - resource event - currency: Cannot be (null)"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 185
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->StringEmptyOrNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 187
    :cond_1
    invoke-static {p1}, Lcom/gameanalytics/sdk/state/GAState;->hasAvailableResourceCurrency(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 189
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Validation fail - resource event - currency: Not found in list of pre-defined available resource currencies. String: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 190
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableCurrencies:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Currency:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_2
    const-wide/16 p0, 0x0

    cmp-long p0, p2, p0

    if-gtz p0, :cond_3

    .line 194
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - amount: Float amount cannot be 0 or negative. Value: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 195
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidAmount:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->Amount:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 197
    :cond_3
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 199
    const-string p0, "Validation fail - resource event - itemType: Cannot be (null)"

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 200
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->StringEmptyOrNull:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    const-string v5, ""

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_4
    const/4 p0, 0x0

    .line 202
    invoke-static {p4, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_5

    .line 204
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - itemType: Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 205
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    :cond_5
    move-object v5, p4

    .line 207
    invoke-static {v5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 209
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - itemType: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 210
    new-instance p0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object p5, v5

    invoke-direct/range {p0 .. p5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p0

    .line 212
    :cond_6
    invoke-static {v5}, Lcom/gameanalytics/sdk/state/GAState;->hasAvailableResourceItemType(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 214
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - itemType: Not found in list of pre-defined available resource itemTypes. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 215
    new-instance p0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->NotFoundInAvailableItemTypes:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemType:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object p5, v5

    invoke-direct/range {p0 .. p5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p0

    .line 217
    :cond_7
    invoke-static {p5, p0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartLength(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_8

    .line 219
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - itemId: Cannot be (null), empty or above 64 characters. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 220
    new-instance v0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object v1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object v2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object v3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartLength:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object v4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object v0

    .line 222
    :cond_8
    invoke-static {p5}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_9

    .line 224
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Validation fail - resource event - itemId: Cannot contain other characters than A-z, 0-9, -_., ()!?. String: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    .line 225
    new-instance p0, Lcom/gameanalytics/sdk/validators/ValidationResult;

    sget-object p1, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->EventValidation:Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;

    sget-object p2, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->ResourceEvent:Lcom/gameanalytics/sdk/events/EGASdkErrorArea;

    sget-object p3, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->InvalidEventPartCharacters:Lcom/gameanalytics/sdk/events/EGASdkErrorAction;

    sget-object p4, Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;->ItemId:Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;

    invoke-direct/range {p0 .. p5}, Lcom/gameanalytics/sdk/validators/ValidationResult;-><init>(Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;Lcom/gameanalytics/sdk/events/EGASdkErrorParameter;Ljava/lang/String;)V

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public static varargs validateResourceItemTypes([Ljava/lang/String;)Z
    .locals 7

    const/4 v4, 0x0

    .line 680
    const-string v5, "resource item types"

    const-wide/16 v0, 0x14

    const-wide/16 v2, 0x20

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateArrayOfStrings(JJZLjava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 686
    :cond_0
    array-length p0, v6

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-object v2, v6, v1

    .line 688
    invoke-static {v2}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateEventPartCharacters(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 690
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "resource item types validation failed: a resource item type cannot contain other characters than A-z, 0-9, -_., ()!?. String was: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static validateSdkErrorEvent(Ljava/lang/String;Ljava/lang/String;Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;Lcom/gameanalytics/sdk/events/EGASdkErrorArea;Lcom/gameanalytics/sdk/events/EGASdkErrorAction;)Z
    .locals 2

    .line 396
    invoke-static {p0, p1}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateKeys(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 398
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "validateSdkErrorEvent failed. Game key or secret key is invalid. Can only contain characters A-z 0-9, gameKey is 32 length, gameSecret is 40 length. Failed keys - gameKey: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p2, 0x0

    sget-object p2, Lorg/checkerframework/checker/signature/qual/sx/mWmVHwCGA;->BycQXJlFUJw:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v1

    .line 402
    :cond_0
    invoke-virtual {p2}, Lcom/gameanalytics/sdk/events/EGASdkErrorCategory;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1

    .line 404
    const-string p0, "Validation fail - sdk error event - category: Category was unsupported value."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v1

    .line 407
    :cond_1
    invoke-virtual {p3}, Lcom/gameanalytics/sdk/events/EGASdkErrorArea;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    .line 409
    const-string p0, "Validation fail - sdk error event - area: Area was unsupported value."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v1

    .line 412
    :cond_2
    invoke-virtual {p4}, Lcom/gameanalytics/sdk/events/EGASdkErrorAction;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_3

    .line 414
    const-string p0, "Validation fail - sdk error event - action: Action was unsupported value."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public static validateSdkWrapperVersion(Ljava/lang/String;)Z
    .locals 1

    .line 554
    const-string v0, "^(unity|unreal|corona|marmalade|cocos2d|xamarin|lumberyard|air|gamemaker|defold|nativescript|cordova|construct|stencyl|godot|flutter) [0-9]{0,5}(\\.[0-9]{0,5}){0,2}(([a,b]{0,1})|(\\-alpha|\\-beta))$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static validateShortString(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 495
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 500
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x20

    if-le p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static validateStore(Ljava/lang/String;)Z
    .locals 1

    .line 581
    const-string v0, "^(apple|google_play|google_play_store)$"

    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/utilities/GAUtilities;->stringMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static validateString(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 510
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 515
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x40

    if-le p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static validateUserId(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 801
    invoke-static {p0, v0}, Lcom/gameanalytics/sdk/validators/GAValidator;->validateString(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_0

    .line 803
    const-string p0, "Validation fail - user id: id cannot be (null), empty or above 64 characters."

    invoke-static {p0}, Lcom/gameanalytics/sdk/logging/GALogger;->w(Ljava/lang/String;)V

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
