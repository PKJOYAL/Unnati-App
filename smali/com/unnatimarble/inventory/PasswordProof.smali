###### Class com.unnatimarble.inventory.PasswordProof (com.unnatimarble.inventory.PasswordProof)
.class public final Lcom/unnatimarble/inventory/PasswordProof;
.super Ljava/lang/Object;
.source "PasswordProof.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unnatimarble/inventory/PasswordProof$Keys;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPasswordProof.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PasswordProof.kt\ncom/unnatimarble/inventory/PasswordProof\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,95:1\n434#2:96\n507#2,5:97\n1#3:102\n*S KotlinDebug\n*F\n+ 1 PasswordProof.kt\ncom/unnatimarble/inventory/PasswordProof\n*L\n25#1:96\n25#1:97,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0008\u00c0\u0002\u0018\u00002\u00020\u0001:\u0001 B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\u0007J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0005J \u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0005J\u001e\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0007J\u000e\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\rJ\u000e\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0008\u001a\u00020\u0007J\u0016\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\rJ \u0010\u001c\u001a\u00020\r2\u0006\u0010\u000b\u001a\u00020\r2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0018\u0010\u001d\u001a\u00020\r2\u0006\u0010\u001e\u001a\u00020\r2\u0006\u0010\u001f\u001a\u00020\rH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/PasswordProof;",
        "",
        "<init>",
        "()V",
        "ITERATIONS",
        "",
        "normalizeIdentifier",
        "",
        "value",
        "deriveKeys",
        "Lcom/unnatimarble/inventory/PasswordProof$Keys;",
        "password",
        "salt",
        "",
        "iterations",
        "deriveLocalPasscode",
        "passcode",
        "proof",
        "keys",
        "challengeId",
        "nonce",
        "base64Url",
        "bytes",
        "decodeBase64Url",
        "constantTimeEquals",
        "",
        "left",
        "right",
        "pbkdf2Sha256",
        "hmac",
        "key",
        "message",
        "Keys",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

.field public static final ITERATIONS:I = 0x927c0


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unnatimarble/inventory/PasswordProof;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/PasswordProof;-><init>()V

    sput-object v0, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic deriveLocalPasscode$default(Lcom/unnatimarble/inventory/PasswordProof;Ljava/lang/String;[BIILjava/lang/Object;)[B
    .registers 6

    .line 47
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_7

    const p3, 0x927c0

    :cond_7
    invoke-virtual {p0, p1, p2, p3}, Lcom/unnatimarble/inventory/PasswordProof;->deriveLocalPasscode(Ljava/lang/String;[BI)[B

    move-result-object p0

    return-object p0
.end method

.method private final hmac([B[B)[B
    .registers 6
    .param p1, "key"    # [B
    .param p2, "message"    # [B

    .line 90
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 91
    .local v1, "mac":Ljavax/crypto/Mac;
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v2, Ljava/security/Key;

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 92
    invoke-virtual {v1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v0

    const-string v2, "doFinal(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final pbkdf2Sha256([B[BI)[B
    .registers 15
    .param p1, "password"    # [B
    .param p2, "salt"    # [B
    .param p3, "iterations"    # I

    .line 75
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 76
    .local v1, "mac":Ljavax/crypto/Mac;
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v2, Ljava/security/Key;

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 77
    array-length v0, p2

    add-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 78
    .local v3, "firstBlock":[B
    invoke-virtual {v1, v3}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v0

    .line 79
    .local v0, "u":[B
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    const-string v4, "copyOf(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    .local v2, "result":[B
    const/4 v4, 0x1

    move-object v5, v0

    .end local v0    # "u":[B
    .local v4, "iteration":I
    .local v5, "u":[B
    :goto_3d
    move v0, p3

    if-ge v4, v0, :cond_56

    .line 81
    invoke-virtual {v1, v5}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v5

    .line 82
    const/4 v6, 0x0

    .local v6, "index":I
    array-length v7, v2

    :goto_46
    if-ge v6, v7, :cond_53

    aget-byte v8, v2, v6

    aget-byte v9, v5, v6

    xor-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_46

    .line 80
    .end local v6    # "index":I
    :cond_53
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    .line 84
    .end local v4    # "iteration":I
    :cond_56
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 85
    move-object v9, v5

    .end local v5    # "u":[B
    .local v9, "u":[B
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 86
    return-object v2
.end method


# virtual methods
.method public final base64Url([B)Ljava/lang/String;
    .registers 4
    .param p1, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    nop

    .line 67
    nop

    .line 65
    const/16 v0, 0xb

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "encodeToString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    return-object v0
.end method

.method public final constantTimeEquals([B[B)Z
    .registers 4
    .param p1, "left"    # [B
    .param p2, "right"    # [B

    const-string v0, "left"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "right"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    invoke-static {p1, p2}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v0

    return v0
.end method

.method public final decodeBase64Url(Ljava/lang/String;)[B
    .registers 4
    .param p1, "value"    # Ljava/lang/String;

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    const/16 v0, 0xa

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    const-string v1, "decode(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final deriveKeys(Ljava/lang/String;[BI)Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .registers 16
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "salt"    # [B
    .param p3, "iterations"    # I

    const-string v0, "password"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "salt"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    const v0, 0x927c0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p3, v0, :cond_13

    move v0, v1

    goto :goto_14

    :cond_13
    move v0, v2

    :goto_14
    if-eqz v0, :cond_8e

    .line 37
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v3, "UTF_8"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v4, "getBytes(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    .line 38
    .local v5, "passwordBytes":[B
    array-length v0, v5

    const/16 v6, 0x8

    if-gt v6, v0, :cond_31

    const/16 v6, 0x81

    if-ge v0, v6, :cond_31

    goto :goto_32

    :cond_31
    move v1, v2

    :goto_32
    if-eqz v1, :cond_80

    .line 39
    invoke-direct {p0, v5, p2, p3}, Lcom/unnatimarble/inventory/PasswordProof;->pbkdf2Sha256([B[BI)[B

    move-result-object v0

    .line 40
    .local v0, "salted":[B
    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 41
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "Client Key"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lcom/unnatimarble/inventory/PasswordProof;->hmac([B[B)[B

    move-result-object v1

    .line 42
    .local v1, "clientKey":[B
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "Server Key"

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v2}, Lcom/unnatimarble/inventory/PasswordProof;->hmac([B[B)[B

    move-result-object v2

    .line 43
    .local v2, "serverKey":[B
    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v6, v0

    .end local v0    # "salted":[B
    .local v6, "salted":[B
    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 44
    new-instance v0, Lcom/unnatimarble/inventory/PasswordProof$Keys;

    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    const-string v4, "digest(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v3, v2}, Lcom/unnatimarble/inventory/PasswordProof$Keys;-><init>([B[B[B)V

    return-object v0

    .line 102
    .end local v1    # "clientKey":[B
    .end local v2    # "serverKey":[B
    .end local v6    # "salted":[B
    :cond_80
    const/4 v0, 0x0

    .line 38
    .local v0, "$i$a$-require-PasswordProof$deriveKeys$2\\2\\38\\0":I
    nop

    .end local v0    # "$i$a$-require-PasswordProof$deriveKeys$2\\2\\38\\0":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Use a password with 8 to 128 bytes."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    .end local v5    # "passwordBytes":[B
    :cond_8e
    const/4 v0, 0x0

    .line 36
    .local v0, "$i$a$-require-PasswordProof$deriveKeys$1\\1\\36\\0":I
    nop

    .end local v0    # "$i$a$-require-PasswordProof$deriveKeys$1\\1\\36\\0":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The server returned an unsupported password setting."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final deriveLocalPasscode(Ljava/lang/String;[BI)[B
    .registers 12
    .param p1, "passcode"    # Ljava/lang/String;
    .param p2, "salt"    # [B
    .param p3, "iterations"    # I

    const-string v0, "passcode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "salt"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\\d{6}"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 49
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "UTF_8"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    .line 50
    .local v2, "passcodeBytes":[B
    nop

    .line 51
    :try_start_2c
    invoke-direct {p0, v2, p2, p3}, Lcom/unnatimarble/inventory/PasswordProof;->pbkdf2Sha256([B[BI)[B

    move-result-object v0
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_3a

    .line 53
    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 54
    nop

    .line 50
    return-object v0

    .line 53
    :catchall_3a
    move-exception v0

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    throw v0

    .line 102
    .end local v2    # "passcodeBytes":[B
    :cond_44
    const/4 v0, 0x0

    .line 48
    .local v0, "$i$a$-require-PasswordProof$deriveLocalPasscode$1\\1\\48\\0":I
    nop

    .end local v0    # "$i$a$-require-PasswordProof$deriveLocalPasscode$1\\1\\48\\0":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Use a 6-digit passcode."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final normalizeIdentifier(Ljava/lang/String;)Ljava/lang/String;
    .registers 21
    .param p1, "value"    # Ljava/lang/String;

    move-object/from16 v0, p1

    const-string v1, "value"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 19
    .local v1, "input":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gt v3, v2, :cond_21

    const/16 v3, 0xff

    if-ge v2, v3, :cond_21

    move v2, v4

    goto :goto_22

    :cond_21
    move v2, v5

    :goto_22
    const/4 v3, 0x0

    if-nez v2, :cond_26

    return-object v3

    .line 20
    :cond_26
    new-instance v2, Lkotlin/text/Regex;

    const-string v6, "^[^\\s@]+@[^\\s@]+\\.[^\\s@]{2,}$"

    invoke-direct {v2, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v2, v6}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_42

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2

    .line 22
    :cond_42
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v6, Lkotlin/text/Regex;

    const-string v7, "[\\s().-]"

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v7, ""

    invoke-virtual {v6, v2, v7}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 23
    .local v2, "phone":Ljava/lang/String;
    const-string v6, "00"

    const/4 v7, 0x2

    invoke-static {v2, v6, v5, v7, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    const-string v8, "+"

    if-eqz v6, :cond_72

    invoke-static {v2, v7}, Lkotlin/text/StringsKt;->drop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 24
    :cond_72
    new-instance v6, Lkotlin/text/Regex;

    const-string v9, "^\\+?\\d{8,15}$"

    invoke-direct {v6, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v6, v9}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_83

    return-object v3

    .line 25
    :cond_83
    move-object v6, v2

    .local v6, "$this$filter\\1":Ljava/lang/String;
    const/4 v9, 0x0

    .line 96
    .local v9, "$i$f$filter\\1\\25":I
    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    .local v10, "$this$filterTo\\2":Ljava/lang/CharSequence;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v11, Ljava/lang/Appendable;

    .local v11, "destination\\2":Ljava/lang/Appendable;
    const/4 v12, 0x0

    .line 97
    .local v12, "$i$f$filterTo\\2\\96":I
    const/4 v13, 0x0

    .local v13, "index\\2":I
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v14

    :goto_95
    if-ge v13, v14, :cond_ab

    .line 98
    invoke-interface {v10, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15

    .line 99
    .local v15, "element\\2":C
    move/from16 v16, v15

    .local v16, "p0\\3":C
    const/16 v17, 0x0

    .line 25
    .local v17, "$i$a$-filter-PasswordProof$normalizeIdentifier$digits$1\\3\\99\\0":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->isDigit(C)Z

    move-result v18

    .line 99
    .end local v16    # "p0\\3":C
    .end local v17    # "$i$a$-filter-PasswordProof$normalizeIdentifier$digits$1\\3\\99\\0":I
    if-eqz v18, :cond_a8

    invoke-interface {v11, v15}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 97
    .end local v15    # "element\\2":C
    :cond_a8
    add-int/lit8 v13, v13, 0x1

    goto :goto_95

    .line 101
    .end local v13    # "index\\2":I
    :cond_ab
    nop

    .end local v10    # "$this$filterTo\\2":Ljava/lang/CharSequence;
    .end local v11    # "destination\\2":Ljava/lang/Appendable;
    .end local v12    # "$i$f$filterTo\\2\\96":I
    move-object v10, v11

    check-cast v10, Ljava/lang/StringBuilder;

    .line 96
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 25
    .end local v6    # "$this$filter\\1":Ljava/lang/String;
    .end local v9    # "$i$f$filter\\1\\25":I
    nop

    .line 26
    .local v6, "digits":Ljava/lang/String;
    nop

    .line 27
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xa

    const-string v11, "+91"

    if-ne v9, v10, :cond_d2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_143

    .line 28
    :cond_d2
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xb

    if-ne v9, v10, :cond_f8

    const-string v9, "0"

    invoke-static {v6, v9, v5, v7, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f8

    invoke-static {v6, v4}, Lkotlin/text/StringsKt;->drop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_143

    .line 29
    :cond_f8
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xc

    if-ne v9, v10, :cond_11a

    const-string v9, "91"

    invoke-static {v6, v9, v5, v7, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_143

    .line 30
    :cond_11a
    invoke-static {v2, v8, v5, v7, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_142

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v9, 0x8

    if-gt v9, v7, :cond_12d

    const/16 v9, 0x10

    if-ge v7, v9, :cond_12d

    goto :goto_12e

    :cond_12d
    move v4, v5

    :goto_12e
    if-eqz v4, :cond_142

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_143

    .line 31
    :cond_142
    nop

    .line 26
    :goto_143
    return-object v3
.end method

.method public final proof(Lcom/unnatimarble/inventory/PasswordProof$Keys;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 12
    .param p1, "keys"    # Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .param p2, "challengeId"    # Ljava/lang/String;
    .param p3, "nonce"    # Ljava/lang/String;

    const-string v0, "keys"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "challengeId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nonce"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v2, "UTF_8"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    .local v0, "message":[B
    invoke-virtual {p1}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getStoredKey()[B

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/unnatimarble/inventory/PasswordProof;->hmac([B[B)[B

    move-result-object v2

    .line 60
    .local v2, "signature":[B
    invoke-virtual {p1}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getClientKey()[B

    move-result-object v1

    array-length v1, v1

    new-array v3, v1, [B

    const/4 v4, 0x0

    :goto_46
    if-ge v4, v1, :cond_57

    invoke-virtual {p1}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getClientKey()[B

    move-result-object v5

    aget-byte v5, v5, v4

    aget-byte v6, v2, v4

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    :cond_57
    move-object v1, v3

    .line 61
    .local v1, "proof":[B
    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 62
    return-object v1
.end method

###### Class com.unnatimarble.inventory.PasswordProof.Keys (com.unnatimarble.inventory.PasswordProof$Keys)
.class public final Lcom/unnatimarble/inventory/PasswordProof$Keys;
.super Ljava/lang/Object;
.source "PasswordProof.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/PasswordProof;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Keys"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/PasswordProof$Keys;",
        "",
        "clientKey",
        "",
        "storedKey",
        "serverKey",
        "<init>",
        "([B[B[B)V",
        "getClientKey",
        "()[B",
        "getStoredKey",
        "getServerKey",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final clientKey:[B

.field private final serverKey:[B

.field private final storedKey:[B


# direct methods
.method public constructor <init>([B[B[B)V
    .registers 5
    .param p1, "clientKey"    # [B
    .param p2, "storedKey"    # [B
    .param p3, "serverKey"    # [B

    const-string v0, "clientKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storedKey"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serverKey"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    iput-object p2, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    iput-object p3, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/PasswordProof$Keys;[B[B[BILjava/lang/Object;)Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->copy([B[B[B)Lcom/unnatimarble/inventory/PasswordProof$Keys;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()[B
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    return-object v0
.end method

.method public final component2()[B
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    return-object v0
.end method

.method public final component3()[B
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    return-object v0
.end method

.method public final copy([B[B[B)Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .registers 5

    const-string v0, "clientKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storedKey"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serverKey"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/unnatimarble/inventory/PasswordProof$Keys;

    invoke-direct {v0, p1, p2, p3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;-><init>([B[B[B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/PasswordProof$Keys;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/PasswordProof$Keys;

    iget-object v3, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    iget-object v4, v1, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-object v3, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    iget-object v4, v1, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    return v2

    :cond_23
    iget-object v3, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    iget-object v1, v1, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    return v2

    :cond_2e
    return v0
.end method

.method public final getClientKey()[B
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    return-object v0
.end method

.method public final getServerKey()[B
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    return-object v0
.end method

.method public final getStoredKey()[B
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->clientKey:[B

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->storedKey:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/unnatimarble/inventory/PasswordProof$Keys;->serverKey:[B

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Keys(clientKey="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", storedKey="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", serverKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
