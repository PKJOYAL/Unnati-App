###### Class com.unnatimarble.inventory.QuickLogin (com.unnatimarble.inventory.QuickLogin)
.class public final Lcom/unnatimarble/inventory/QuickLogin;
.super Ljava/lang/Object;
.source "QuickLogin.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unnatimarble/inventory/QuickLogin$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nQuickLogin.kt\nKotlin\n*S Kotlin\n*F\n+ 1 QuickLogin.kt\ncom/unnatimarble/inventory/QuickLogin\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,146:1\n1#2:147\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0000\u0018\u0000  2\u00020\u0001:\u0001 B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nJ\u0006\u0010\u0016\u001a\u00020\u0014J\u000e\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\nJ\u000e\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u001b\u001a\u00020\nJ\u0006\u0010\u001c\u001a\u00020\u0014J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001b\u001a\u00020\nJ\u0006\u0010\u001f\u001a\u00020\u0014R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u000f\u001a\u00020\u00108F\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006!"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/QuickLogin;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "method",
        "",
        "getMethod",
        "()Ljava/lang/String;",
        "role",
        "getRole",
        "setupOffered",
        "",
        "getSetupOffered",
        "()Z",
        "saveRole",
        "",
        "value",
        "markSetupOffered",
        "verifyAdminCode",
        "Lcom/unnatimarble/inventory/AdminCodeCheck;",
        "code",
        "savePasscode",
        "passcode",
        "saveFingerprint",
        "verifyPasscode",
        "Lcom/unnatimarble/inventory/PasscodeCheck;",
        "clear",
        "Companion",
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
.field private static final ADMIN_ACCESS_CODE:Ljava/lang/String; = "749268"

.field public static final Companion:Lcom/unnatimarble/inventory/QuickLogin$Companion;

.field private static final KEY_ADMIN_ATTEMPTS:Ljava/lang/String; = "admin_code_failed_attempts"

.field private static final KEY_ATTEMPTS:Ljava/lang/String; = "failed_attempts"

.field private static final KEY_HASH:Ljava/lang/String; = "passcode_hash"

.field private static final KEY_METHOD:Ljava/lang/String; = "method"

.field private static final KEY_ROLE:Ljava/lang/String; = "role"

.field private static final KEY_SALT:Ljava/lang/String; = "passcode_salt"

.field private static final KEY_SETUP_OFFERED:Ljava/lang/String; = "setup_offered"

.field private static final MAX_ADMIN_ATTEMPTS:I = 0x6

.field private static final MAX_ATTEMPTS:I = 0x5

.field public static final METHOD_FINGERPRINT:Ljava/lang/String; = "fingerprint"

.field public static final METHOD_PASSCODE:Ljava/lang/String; = "passcode"

.field private static final PREFS:Ljava/lang/String; = "quick_login"

.field public static final ROLE_ADMIN:Ljava/lang/String; = "admin"

.field public static final ROLE_STAFF:Ljava/lang/String; = "staff"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/unnatimarble/inventory/QuickLogin$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unnatimarble/inventory/QuickLogin$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/unnatimarble/inventory/QuickLogin;->Companion:Lcom/unnatimarble/inventory/QuickLogin$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "quick_login"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    .line 20
    return-void
.end method


# virtual methods
.method public final clear()V
    .registers 2

    .line 124
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    return-void
.end method

.method public final getMethod()Ljava/lang/String;
    .registers 4

    .line 23
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "method"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_e

    :cond_d
    move-object v2, v0

    :goto_e
    return-object v2
.end method

.method public final getRole()Ljava/lang/String;
    .registers 4

    .line 24
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "role"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_e

    :cond_d
    move-object v2, v0

    :goto_e
    return-object v2
.end method

.method public final getSetupOffered()Z
    .registers 4

    .line 25
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "setup_offered"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final markSetupOffered()V
    .registers 4

    .line 34
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "setup_offered"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    return-void
.end method

.method public final saveFingerprint()V
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 81
    const-string v1, "method"

    const-string v2, "fingerprint"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 82
    const-string v1, "passcode_salt"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 83
    const-string v1, "passcode_hash"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 84
    const-string v1, "failed_attempts"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 85
    const-string v1, "setup_offered"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 86
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 87
    return-void
.end method

.method public final savePasscode(Ljava/lang/String;)Z
    .registers 16
    .param p1, "passcode"    # Ljava/lang/String;

    const-string v6, "passcode"

    invoke-static {p1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "\\d{6}"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v7, 0x0

    if-nez v0, :cond_17

    return v7

    .line 64
    :cond_17
    const/16 v0, 0x10

    new-array v2, v0, [B

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    move-object v3, v2

    .line 147
    .local v3, "p0\\1":[B
    const/4 v4, 0x0

    .line 64
    .local v4, "$i$a$-also-QuickLogin$savePasscode$salt$1\\1\\64\\0":I
    invoke-virtual {v0, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 65
    .end local v3    # "p0\\1":[B
    .end local v4    # "$i$a$-also-QuickLogin$savePasscode$salt$1\\1\\64\\0":I
    .local v2, "salt":[B
    sget-object v0, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/unnatimarble/inventory/PasswordProof;->deriveLocalPasscode$default(Lcom/unnatimarble/inventory/PasswordProof;Ljava/lang/String;[BIILjava/lang/Object;)[B

    move-result-object v8

    .line 66
    .local v8, "hash":[B
    const/4 v0, 0x2

    invoke-static {v2, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 67
    .local v1, "saltText":Ljava/lang/String;
    invoke-static {v8, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 68
    .local v0, "hashText":Ljava/lang/String;
    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 69
    iget-object v4, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 70
    const-string v5, "method"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 71
    const-string v5, "passcode_salt"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 72
    const-string v5, "passcode_hash"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 73
    const-string v5, "failed_attempts"

    invoke-interface {v4, v5, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 74
    const-string v5, "setup_offered"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 75
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    return v6
.end method

.method public final saveRole(Ljava/lang/String;)V
    .registers 4
    .param p1, "value"    # Ljava/lang/String;

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    const-string v0, "admin"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "staff"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 29
    :cond_15
    iget-object v0, p0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "role"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 31
    :cond_24
    return-void
.end method

.method public final verifyAdminCode(Ljava/lang/String;)Lcom/unnatimarble/inventory/AdminCodeCheck;
    .registers 19
    .param p1, "code"    # Ljava/lang/String;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "code"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iget-object v2, v0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "admin_code_failed_attempts"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 39
    .local v2, "attempts":I
    const/4 v5, 0x1

    const/4 v6, 0x6

    if-lt v2, v6, :cond_1c

    .line 40
    new-instance v3, Lcom/unnatimarble/inventory/AdminCodeCheck;

    invoke-direct {v3, v4, v5, v4}, Lcom/unnatimarble/inventory/AdminCodeCheck;-><init>(ZZI)V

    return-object v3

    .line 43
    :cond_1c
    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v8, "getBytes(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v7

    .line 44
    .local v9, "provided":[B
    const-string v7, "749268"

    sget-object v10, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    .local v7, "expected":[B
    invoke-static {v9, v7}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v8

    .line 46
    .local v8, "matches":Z
    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 47
    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v13, 0x0

    move-object v10, v7

    .end local v7    # "expected":[B
    .local v10, "expected":[B
    invoke-static/range {v10 .. v15}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 48
    nop

    .line 54
    iget-object v7, v0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    .line 48
    if-eqz v8, :cond_62

    .line 49
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    new-instance v11, Lcom/unnatimarble/inventory/AdminCodeCheck;

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/unnatimarble/inventory/AdminCodeCheck;-><init>(ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v11

    .line 53
    :cond_62
    add-int/lit8 v11, v2, 0x1

    .line 54
    .local v11, "failedAttempts":I
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v3, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 55
    new-instance v3, Lcom/unnatimarble/inventory/AdminCodeCheck;

    .line 56
    nop

    .line 57
    if-lt v11, v6, :cond_75

    goto :goto_76

    :cond_75
    move v5, v4

    .line 58
    :goto_76
    rsub-int/lit8 v6, v11, 0x6

    invoke-static {v6, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    .line 55
    invoke-direct {v3, v4, v5, v6}, Lcom/unnatimarble/inventory/AdminCodeCheck;-><init>(ZZI)V

    return-object v3
.end method

.method public final verifyPasscode(Ljava/lang/String;)Lcom/unnatimarble/inventory/PasscodeCheck;
    .registers 21
    .param p1, "passcode"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    const-string v0, "passcode"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-virtual {v1}, Lcom/unnatimarble/inventory/QuickLogin;->getMethod()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x5

    const-string v9, "failed_attempts"

    const/4 v10, 0x0

    if-eqz v0, :cond_105

    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v4, "\\d{6}"

    invoke-direct {v2, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_29

    goto/16 :goto_105

    .line 93
    :cond_29
    const/4 v2, 0x2

    const/4 v4, 0x0

    :try_start_2b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/unnatimarble/inventory/QuickLogin;

    .local v0, "$this$verifyPasscode_u24lambda_u240\\1":Lcom/unnatimarble/inventory/QuickLogin;
    const/4 v5, 0x0

    .line 94
    .local v5, "$i$a$-runCatching-QuickLogin$verifyPasscode$salt$1\\1\\93\\0":I
    iget-object v6, v0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "passcode_salt"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    .line 93
    .end local v0    # "$this$verifyPasscode_u24lambda_u240\\1":Lcom/unnatimarble/inventory/QuickLogin;
    .end local v5    # "$i$a$-runCatching-QuickLogin$verifyPasscode$salt$1\\1\\93\\0":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_2b .. :try_end_41} :catchall_42

    goto :goto_4d

    :catchall_42
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 95
    :goto_4d
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_54

    move-object v0, v4

    :cond_54
    check-cast v0, [B

    .line 93
    move-object v11, v0

    .line 96
    .local v11, "salt":[B
    :try_start_57
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/unnatimarble/inventory/QuickLogin;

    .local v0, "$this$verifyPasscode_u24lambda_u241\\2":Lcom/unnatimarble/inventory/QuickLogin;
    const/4 v5, 0x0

    .line 97
    .local v5, "$i$a$-runCatching-QuickLogin$verifyPasscode$expected$1\\2\\96\\0":I
    iget-object v6, v0, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "passcode_hash"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    .line 96
    .end local v0    # "$this$verifyPasscode_u24lambda_u241\\2":Lcom/unnatimarble/inventory/QuickLogin;
    .end local v5    # "$i$a$-runCatching-QuickLogin$verifyPasscode$expected$1\\2\\96\\0":I
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6d
    .catchall {:try_start_57 .. :try_end_6d} :catchall_6e

    goto :goto_79

    :catchall_6e
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 98
    :goto_79
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_80

    goto :goto_81

    :cond_80
    move-object v4, v0

    :goto_81
    check-cast v4, [B

    .line 96
    move-object v12, v4

    .line 99
    .local v12, "expected":[B
    const/4 v0, 0x1

    if-eqz v11, :cond_fa

    if-nez v12, :cond_8c

    move-object v4, v11

    move-object v5, v12

    goto :goto_fc

    .line 104
    :cond_8c
    sget-object v2, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v4, v11

    .end local v11    # "salt":[B
    .local v4, "salt":[B
    invoke-static/range {v2 .. v7}, Lcom/unnatimarble/inventory/PasswordProof;->deriveLocalPasscode$default(Lcom/unnatimarble/inventory/PasswordProof;Ljava/lang/String;[BIILjava/lang/Object;)[B

    move-result-object v13

    .line 105
    .local v13, "actual":[B
    invoke-static {v12, v13}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v2

    .line 106
    .local v2, "matches":Z
    const/16 v17, 0x6

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v13 .. v18}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 107
    move-object v3, v13

    .end local v13    # "actual":[B
    .local v3, "actual":[B
    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v13, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 108
    move-object v5, v12

    .end local v12    # "expected":[B
    .local v5, "expected":[B
    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v12, 0x0

    .end local v4    # "salt":[B
    .restart local v11    # "salt":[B
    invoke-static/range {v11 .. v16}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 109
    .end local v11    # "salt":[B
    .restart local v4    # "salt":[B
    nop

    .line 114
    iget-object v6, v1, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    .line 109
    if-eqz v2, :cond_d1

    .line 110
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 111
    new-instance v6, Lcom/unnatimarble/inventory/PasscodeCheck;

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Lcom/unnatimarble/inventory/PasscodeCheck;-><init>(ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6

    .line 114
    :cond_d1
    invoke-interface {v6, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    add-int/2addr v6, v0

    .line 115
    .local v6, "attempts":I
    if-lt v6, v8, :cond_e1

    .line 116
    invoke-virtual {v1}, Lcom/unnatimarble/inventory/QuickLogin;->clear()V

    .line 117
    new-instance v7, Lcom/unnatimarble/inventory/PasscodeCheck;

    invoke-direct {v7, v10, v0, v10}, Lcom/unnatimarble/inventory/PasscodeCheck;-><init>(ZZI)V

    return-object v7

    .line 119
    :cond_e1
    iget-object v0, v1, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    new-instance v7, Lcom/unnatimarble/inventory/PasscodeCheck;

    rsub-int/lit8 v10, v6, 0x5

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/unnatimarble/inventory/PasscodeCheck;-><init>(ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7

    .line 99
    .end local v2    # "matches":Z
    .end local v3    # "actual":[B
    .end local v4    # "salt":[B
    .end local v5    # "expected":[B
    .end local v6    # "attempts":I
    .restart local v11    # "salt":[B
    .restart local v12    # "expected":[B
    :cond_fa
    move-object v4, v11

    move-object v5, v12

    .line 100
    .end local v11    # "salt":[B
    .end local v12    # "expected":[B
    .restart local v4    # "salt":[B
    .restart local v5    # "expected":[B
    :goto_fc
    invoke-virtual {v1}, Lcom/unnatimarble/inventory/QuickLogin;->clear()V

    .line 101
    new-instance v2, Lcom/unnatimarble/inventory/PasscodeCheck;

    invoke-direct {v2, v10, v0, v10}, Lcom/unnatimarble/inventory/PasscodeCheck;-><init>(ZZI)V

    return-object v2

    .line 91
    .end local v4    # "salt":[B
    .end local v5    # "expected":[B
    :cond_105
    :goto_105
    new-instance v11, Lcom/unnatimarble/inventory/PasscodeCheck;

    iget-object v0, v1, Lcom/unnatimarble/inventory/QuickLogin;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    rsub-int/lit8 v14, v0, 0x5

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/unnatimarble/inventory/PasscodeCheck;-><init>(ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v11
.end method

###### Class com.unnatimarble.inventory.QuickLogin.Companion (com.unnatimarble.inventory.QuickLogin$Companion)
.class public final Lcom/unnatimarble/inventory/QuickLogin$Companion;
.super Ljava/lang/Object;
.source "QuickLogin.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/QuickLogin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/QuickLogin$Companion;",
        "",
        "<init>",
        "()V",
        "METHOD_PASSCODE",
        "",
        "METHOD_FINGERPRINT",
        "ROLE_ADMIN",
        "ROLE_STAFF",
        "ADMIN_ACCESS_CODE",
        "PREFS",
        "KEY_METHOD",
        "KEY_ROLE",
        "KEY_SALT",
        "KEY_HASH",
        "KEY_ATTEMPTS",
        "KEY_SETUP_OFFERED",
        "KEY_ADMIN_ATTEMPTS",
        "MAX_ATTEMPTS",
        "",
        "MAX_ADMIN_ATTEMPTS",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/unnatimarble/inventory/QuickLogin$Companion;-><init>()V

    return-void
.end method
