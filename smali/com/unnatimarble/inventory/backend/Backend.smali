###### Class com.unnatimarble.inventory.backend.Backend (com.unnatimarble.inventory.backend.Backend)
.class public final Lcom/unnatimarble/inventory/backend/Backend;
.super Ljava/lang/Object;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unnatimarble/inventory/backend/Backend$Companion;,
        Lcom/unnatimarble/inventory/backend/Backend$NotOnline;,
        Lcom/unnatimarble/inventory/backend/Backend$ServerError;,
        Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;,
        Lcom/unnatimarble/inventory/backend/Backend$User;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackend.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Backend.kt\ncom/unnatimarble/inventory/backend/Backend\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,166:1\n1#2:167\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000 12\u00020\u0001:\u0005-./01B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\"\u0010\u0018\u001a\u00020\u00192\u001a\u0008\u0002\u0010\u001a\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00190\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ \u0010\u001d\u001a\u00020\u00192\u0018\u0010\u001a\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00190\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ\u000e\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000bJ\u001a\u0010 \u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000b2\n\u0008\u0002\u0010!\u001a\u0004\u0018\u00010\u0001J\u001a\u0010\"\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000b2\n\u0008\u0002\u0010!\u001a\u0004\u0018\u00010\u0001J\u000e\u0010#\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000bJ6\u0010$\u001a\u00020\u00012\u0006\u0010%\u001a\u00020\u000b2\u0006\u0010\u001f\u001a\u00020\u000b2\u0008\u0010!\u001a\u0004\u0018\u00010\u00012\u0008\u0008\u0002\u0010&\u001a\u00020\u000f2\n\u0008\u0002\u0010\'\u001a\u0004\u0018\u00010\u000bJ4\u0010(\u001a\u00020\u0019\"\u0004\u0008\u0000\u0010)2\u000c\u0010*\u001a\u0008\u0012\u0004\u0012\u0002H)0+2\u0018\u0010\u001a\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H)0\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ\u0008\u0010,\u001a\u00020\u0019H\u0002R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0008\u001a\n \u0007*\u0004\u0018\u00010\t0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u0010R\u0011\u0010\u0011\u001a\u00020\u000f8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u0010R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u00138F\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015R\u0016\u0010\u0016\u001a\u0004\u0018\u00010\u000b8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\r\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "app",
        "kotlin.jvm.PlatformType",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "baseUrl",
        "",
        "getBaseUrl",
        "()Ljava/lang/String;",
        "isOnline",
        "",
        "()Z",
        "isSignedIn",
        "user",
        "Lcom/unnatimarble/inventory/backend/Backend$User;",
        "getUser",
        "()Lcom/unnatimarble/inventory/backend/Backend$User;",
        "token",
        "getToken",
        "signOut",
        "",
        "done",
        "Lkotlin/Function1;",
        "Lkotlin/Result;",
        "deleteAccount",
        "get",
        "path",
        "post",
        "body",
        "patch",
        "delete",
        "send",
        "method",
        "auth",
        "tokenOverride",
        "run",
        "T",
        "work",
        "Lkotlin/Function0;",
        "clearSession",
        "User",
        "NotOnline",
        "SignInRequired",
        "ServerError",
        "Companion"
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
.field public static final Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

.field private static final KEY_EXPIRES:Ljava/lang/String; = "expires_at"

.field private static final KEY_TOKEN:Ljava/lang/String; = "token"

.field private static final KEY_USER:Ljava/lang/String; = "user"

.field private static final PREFS:Ljava/lang/String; = "backend_session"

.field private static volatile instance:Lcom/unnatimarble/inventory/backend/Backend;

.field private static final main:Landroid/os/Handler;

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final app:Landroid/content/Context;

.field private final baseUrl:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    .line 153
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/unnatimarble/inventory/backend/Backend;->main:Landroid/os/Handler;

    .line 154
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/unnatimarble/inventory/backend/Backend;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->app:Landroid/content/Context;

    .line 33
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->app:Landroid/content/Context;

    const-string v1, "backend_session"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->prefs:Landroid/content/SharedPreferences;

    .line 36
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->app:Landroid/content/Context;

    sget v1, Lcom/unnatimarble/inventory/R$string;->appmama_backend_url:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/16 v3, 0x2f

    aput-char v3, v1, v2

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->baseUrl:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/unnatimarble/inventory/backend/Backend;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/unnatimarble/inventory/backend/Backend;
    .registers 1

    .line 30
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->instance:Lcom/unnatimarble/inventory/backend/Backend;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/unnatimarble/inventory/backend/Backend;)V
    .registers 1
    .param p0, "<set-?>"    # Lcom/unnatimarble/inventory/backend/Backend;

    .line 30
    sput-object p0, Lcom/unnatimarble/inventory/backend/Backend;->instance:Lcom/unnatimarble/inventory/backend/Backend;

    return-void
.end method

.method private final clearSession()V
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "token"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "expires_at"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "user"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    return-void
.end method

.method static final deleteAccount$lambda$7(Lcom/unnatimarble/inventory/backend/Backend;)Lkotlin/Unit;
    .registers 9
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/backend/Backend;

    .line 61
    const/16 v6, 0x18

    const/4 v7, 0x0

    const-string v1, "DELETE"

    const-string v2, "/api/me"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .end local p0    # "this$0":Lcom/unnatimarble/inventory/backend/Backend;
    .local v0, "this$0":Lcom/unnatimarble/inventory/backend/Backend;
    invoke-static/range {v0 .. v7}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend;->clearSession()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final getToken()Ljava/lang/String;
    .registers 9

    .line 46
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "token"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    move-object v1, v0

    .line 167
    .local v1, "it\\1":Ljava/lang/String;
    const/4 v3, 0x0

    .line 46
    .local v3, "$i$a$-takeIf-Backend$token$1\\1\\46\\0":I
    iget-object v4, p0, Lcom/unnatimarble/inventory/backend/Backend;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "expires_at"

    const-wide/16 v6, 0x0

    invoke-interface {v4, v5, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_21

    const/4 v4, 0x1

    goto :goto_22

    :cond_21
    const/4 v4, 0x0

    .end local v1    # "it\\1":Ljava/lang/String;
    .end local v3    # "$i$a$-takeIf-Backend$token$1\\1\\46\\0":I
    :goto_22
    if-eqz v4, :cond_25

    move-object v2, v0

    :cond_25
    return-object v2
.end method

.method public static synthetic patch$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 71
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/unnatimarble/inventory/backend/Backend;->patch(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic post$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 69
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static final run$lambda$15(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .param p0, "$work"    # Lkotlin/jvm/functions/Function0;
    .param p1, "$done"    # Lkotlin/jvm/functions/Function1;

    .line 118
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_16

    :catchall_b
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 119
    .local v0, "result":Ljava/lang/Object;
    :goto_16
    sget-object v1, Lcom/unnatimarble/inventory/backend/Backend;->main:Landroid/os/Handler;

    new-instance v2, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 120
    return-void
.end method

.method static final run$lambda$15$lambda$14(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)V
    .registers 3
    .param p0, "$done"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$result"    # Ljava/lang/Object;

    .line 119
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 82
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_5

    const/4 p4, 0x1

    :cond_5
    move v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_b

    const/4 p5, 0x0

    :cond_b
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/unnatimarble/inventory/backend/Backend;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic signOut$default(Lcom/unnatimarble/inventory/backend/Backend;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .registers 4

    .line 49
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_9

    new-instance p1, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda1;-><init>()V

    :cond_9
    invoke-virtual {p0, p1}, Lcom/unnatimarble/inventory/backend/Backend;->signOut(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method static final signOut$lambda$3(Lkotlin/Result;)Lkotlin/Unit;
    .registers 2
    .param p0, "it"    # Lkotlin/Result;

    .line 49
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final signOut$lambda$4(Lkotlin/jvm/functions/Function1;)V
    .registers 2
    .param p0, "$done"    # Lkotlin/jvm/functions/Function1;

    .line 52
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static final signOut$lambda$6(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Lkotlin/Unit;
    .registers 11
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$t"    # Ljava/lang/String;

    .line 53
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    .line 167
    .local v1, "$this$signOut_u24lambda_u246_u24lambda_u245\\1":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v0, 0x0

    .line 53
    .local v0, "$i$a$-runCatching-Backend$signOut$3$1\\1\\53\\0":I
    const-string v2, "POST"

    const-string v3, "/auth/logout"
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_19

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p1

    .end local p1    # "$t":Ljava/lang/String;
    .local v6, "$t":Ljava/lang/String;
    :try_start_e
    invoke-static/range {v1 .. v8}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .end local v0    # "$i$a$-runCatching-Backend$signOut$3$1\\1\\53\\0":I
    .end local v1    # "$this$signOut_u24lambda_u246_u24lambda_u245\\1":Lcom/unnatimarble/inventory/backend/Backend;
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_16

    goto :goto_25

    :catchall_16
    move-exception v0

    move-object p1, v0

    goto :goto_1c

    .end local v6    # "$t":Ljava/lang/String;
    .restart local p1    # "$t":Ljava/lang/String;
    :catchall_19
    move-exception v0

    move-object v6, p1

    move-object p1, v0

    .end local p1    # "$t":Ljava/lang/String;
    .restart local v6    # "$t":Ljava/lang/String;
    :goto_1c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_25
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method


# virtual methods
.method public final delete(Ljava/lang/String;)Ljava/lang/Object;
    .registers 11
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    const/16 v7, 0x18

    const/4 v8, 0x0

    const-string v2, "DELETE"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    .end local p1    # "path":Ljava/lang/String;
    .local v3, "path":Ljava/lang/String;
    invoke-static/range {v1 .. v8}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final deleteAccount(Lkotlin/jvm/functions/Function1;)V
    .registers 3
    .param p1, "done"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "done"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda4;-><init>(Lcom/unnatimarble/inventory/backend/Backend;)V

    invoke-virtual {p0, v0, p1}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 62
    return-void
.end method

.method public final get(Ljava/lang/String;)Ljava/lang/Object;
    .registers 11
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    const/16 v7, 0x18

    const/4 v8, 0x0

    const-string v2, "GET"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    .end local p1    # "path":Ljava/lang/String;
    .local v3, "path":Ljava/lang/String;
    invoke-static/range {v1 .. v8}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final getBaseUrl()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->baseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getUser()Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 8

    .line 44
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "user"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_37

    .line 167
    .local v0, "it\\1":Ljava/lang/String;
    const/4 v1, 0x0

    .line 44
    .local v1, "$i$a$-let-Backend$user$1\\1\\44\\0":I
    :try_start_c
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/unnatimarble/inventory/backend/Backend;

    .line 167
    .local v3, "$this$_get_user__u24lambda_u241_u24lambda_u240\\2":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v4, 0x0

    .line 44
    .local v4, "$i$a$-runCatching-Backend$user$1$1\\2\\44\\1":I
    sget-object v5, Lcom/unnatimarble/inventory/backend/Backend$User;->Companion:Lcom/unnatimarble/inventory/backend/Backend$User$Companion;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/unnatimarble/inventory/backend/Backend$User$Companion;->from(Lorg/json/JSONObject;)Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v5

    .end local v3    # "$this$_get_user__u24lambda_u241_u24lambda_u240\\2":Lcom/unnatimarble/inventory/backend/Backend;
    .end local v4    # "$i$a$-runCatching-Backend$user$1$1\\2\\44\\1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_21
    .catchall {:try_start_c .. :try_end_21} :catchall_22

    goto :goto_2d

    :catchall_22
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_2d
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    goto :goto_35

    :cond_34
    move-object v2, v3

    :goto_35
    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$User;

    .end local v0    # "it\\1":Ljava/lang/String;
    .end local v1    # "$i$a$-let-Backend$user$1\\1\\44\\0":I
    :cond_37
    return-object v2
.end method

.method public final isOnline()Z
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend;->baseUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public final isSignedIn()Z
    .registers 2

    .line 41
    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend;->getToken()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public final patch(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/Object;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    const/16 v7, 0x18

    const/4 v8, 0x0

    const-string v2, "PATCH"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "body":Ljava/lang/Object;
    .local v3, "path":Ljava/lang/String;
    .local v4, "body":Ljava/lang/Object;
    invoke-static/range {v1 .. v8}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/Object;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    const/16 v7, 0x18

    const/4 v8, 0x0

    const-string v2, "POST"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "body":Ljava/lang/Object;
    .local v3, "path":Ljava/lang/String;
    .local v4, "body":Ljava/lang/Object;
    invoke-static/range {v1 .. v8}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .param p1, "work"    # Lkotlin/jvm/functions/Function0;
    .param p2, "done"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "+TT;>;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "work"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "done"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, p2}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 121
    return-void
.end method

.method public final send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;)Ljava/lang/Object;
    .registers 17
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "body"    # Ljava/lang/Object;
    .param p4, "auth"    # Z
    .param p5, "tokenOverride"    # Ljava/lang/String;

    const-string v0, "method"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/backend/Backend;->isOnline()Z

    move-result v0

    if-eqz v0, :cond_19a

    .line 84
    const/4 v1, 0x0

    if-nez p5, :cond_24

    if-eqz p4, :cond_22

    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend;->getToken()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1c

    goto :goto_26

    :cond_1c
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    throw v0

    :cond_22
    move-object v0, v1

    goto :goto_26

    :cond_24
    move-object/from16 v0, p5

    :goto_26
    move-object v2, v0

    .line 85
    .local v2, "bearer":Ljava/lang/String;
    new-instance v0, Ljava/net/URL;

    iget-object v3, p0, Lcom/unnatimarble/inventory/backend/Backend;->baseUrl:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v3, v0

    .local v3, "$this$send_u24lambda_u248\\1":Ljava/net/HttpURLConnection;
    const/4 v4, 0x0

    .line 86
    .local v4, "$i$a$-apply-Backend$send$conn$1\\1\\85\\0":I
    invoke-virtual {v3, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 87
    const/16 v5, 0x3a98

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 88
    const/16 v5, 0x7530

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 89
    const-string v5, "Accept"

    const-string v6, "application/json"

    invoke-virtual {v3, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    if-eqz v2, :cond_7a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Bearer "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Authorization"

    invoke-virtual {v3, v7, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_7a
    nop

    .line 85
    .end local v3    # "$this$send_u24lambda_u248\\1":Ljava/net/HttpURLConnection;
    .end local v4    # "$i$a$-apply-Backend$send$conn$1\\1\\85\\0":I
    move-object v3, v0

    .line 92
    .local v3, "conn":Ljava/net/HttpURLConnection;
    nop

    .line 93
    const/4 v4, 0x1

    if-eqz p3, :cond_b3

    .line 94
    :try_start_80
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 95
    const-string v0, "Content-Type"

    invoke-virtual {v3, v0, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/io/Closeable;
    :try_end_8f
    .catchall {:try_start_80 .. :try_end_8f} :catchall_195

    :try_start_8f
    move-object v0, v5

    check-cast v0, Ljava/io/OutputStream;

    .line 167
    .local v0, "it\\2":Ljava/io/OutputStream;
    const/4 v6, 0x0

    .line 96
    .local v6, "$i$a$-use-Backend$send$1\\2\\96\\0":I
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v8, "getBytes(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/io/OutputStream;->write([B)V

    .end local v0    # "it\\2":Ljava/io/OutputStream;
    .end local v6    # "$i$a$-use-Backend$send$1\\2\\96\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_a7
    .catchall {:try_start_8f .. :try_end_a7} :catchall_ab

    :try_start_a7
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_195

    goto :goto_b3

    :catchall_ab
    move-exception v0

    move-object v1, v0

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    :try_start_ad
    throw v1
    :try_end_ae
    .catchall {:try_start_ad .. :try_end_ae} :catchall_ae

    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :catchall_ae
    move-exception v0

    :try_start_af
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    throw v0

    .line 98
    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :cond_b3
    :goto_b3
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v5, v0

    .line 99
    .local v5, "status":I
    const/16 v6, 0x190

    if-ge v5, v6, :cond_c1

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_c5

    :cond_c1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    :goto_c5
    if-eqz v0, :cond_f8

    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v0, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v8, Ljava/io/Reader;

    instance-of v0, v8, Ljava/io/BufferedReader;

    if-eqz v0, :cond_d7

    check-cast v8, Ljava/io/BufferedReader;

    goto :goto_df

    :cond_d7
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v7, 0x2000

    invoke-direct {v0, v8, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v8, v0

    :goto_df
    check-cast v8, Ljava/io/Closeable;
    :try_end_e1
    .catchall {:try_start_af .. :try_end_e1} :catchall_195

    :try_start_e1
    move-object v0, v8

    check-cast v0, Ljava/io/BufferedReader;

    .line 167
    .local v0, "it\\3":Ljava/io/BufferedReader;
    const/4 v7, 0x0

    .line 99
    .local v7, "$i$a$-use-Backend$send$text$1\\3\\99\\0":I
    move-object v9, v0

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9
    :try_end_ec
    .catchall {:try_start_e1 .. :try_end_ec} :catchall_f0

    .end local v0    # "it\\3":Ljava/io/BufferedReader;
    .end local v7    # "$i$a$-use-Backend$send$text$1\\3\\99\\0":I
    :try_start_ec
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_ef
    .catchall {:try_start_ec .. :try_end_ef} :catchall_195

    goto :goto_f9

    :catchall_f0
    move-exception v0

    move-object v1, v0

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local v5    # "status":I
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    :try_start_f2
    throw v1
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f3

    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local v5    # "status":I
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :catchall_f3
    move-exception v0

    :try_start_f4
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    throw v0
    :try_end_f8
    .catchall {:try_start_f4 .. :try_end_f8} :catchall_195

    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :cond_f8
    move-object v9, v1

    :goto_f9
    const-string v7, ""

    if-nez v9, :cond_fe

    move-object v9, v7

    .line 100
    .local v9, "text":Ljava/lang/String;
    :cond_fe
    :try_start_fe
    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10d

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_10c
    .catchall {:try_start_fe .. :try_end_10c} :catchall_195

    goto :goto_13a

    :cond_10d
    :try_start_10d
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/unnatimarble/inventory/backend/Backend;

    .line 167
    .local v0, "$this$send_u24lambda_u2411\\4":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v8, 0x0

    .line 100
    .local v8, "$i$a$-runCatching-Backend$send$parsed$1\\4\\100\\0":I
    new-instance v10, Lorg/json/JSONTokener;

    invoke-direct {v10, v9}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v10

    .end local v0    # "$this$send_u24lambda_u2411\\4":Lcom/unnatimarble/inventory/backend/Backend;
    .end local v8    # "$i$a$-runCatching-Backend$send$parsed$1\\4\\100\\0":I
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_120
    .catchall {:try_start_10d .. :try_end_120} :catchall_121

    goto :goto_12c

    :catchall_121
    move-exception v0

    :try_start_122
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_12c
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v8

    if-nez v8, :cond_133

    goto :goto_13a

    .line 167
    .local v8, "it\\5":Ljava/lang/Throwable;
    :cond_133
    const/4 v0, 0x0

    .line 100
    .local v0, "$i$a$-getOrElse-Backend$send$parsed$2\\5\\100\\0":I
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    move-object v0, v10

    .line 101
    .end local v8    # "it\\5":Ljava/lang/Throwable;
    .local v0, "parsed":Ljava/lang/Object;
    :goto_13a
    const/16 v8, 0x191

    if-ne v5, v8, :cond_14c

    if-eqz v2, :cond_14c

    if-eqz p5, :cond_143

    goto :goto_14c

    .line 102
    :cond_143
    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend;->clearSession()V

    .line 103
    new-instance v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v1}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    throw v1

    .line 105
    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :cond_14c
    :goto_14c
    if-lt v5, v6, :cond_18d

    .line 106
    instance-of v6, v0, Lorg/json/JSONObject;

    if-eqz v6, :cond_156

    move-object v6, v0

    check-cast v6, Lorg/json/JSONObject;

    goto :goto_157

    :cond_156
    move-object v6, v1

    :goto_157
    if-eqz v6, :cond_15f

    const-string v1, "error"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_15f
    if-nez v1, :cond_162

    goto :goto_163

    :cond_162
    move-object v7, v1

    .line 107
    .local v7, "error":Ljava/lang/String;
    :goto_163
    move-object v1, v7

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_16d

    goto :goto_16e

    :cond_16d
    const/4 v4, 0x0

    :goto_16e
    if-eqz v4, :cond_185

    .line 167
    const/4 v1, 0x0

    .line 107
    .local v1, "$i$a$-ifEmpty-Backend$send$2\\6\\107\\0":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "The server answered "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v1, v4

    .end local v1    # "$i$a$-ifEmpty-Backend$send$2\\6\\107\\0":I
    :cond_185
    check-cast v1, Ljava/lang/String;

    new-instance v4, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-direct {v4, v5, v1}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;-><init>(ILjava/lang/String;)V

    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "path":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/Object;
    .end local p4    # "auth":Z
    .end local p5    # "tokenOverride":Ljava/lang/String;
    throw v4

    .line 109
    .end local v7    # "error":Ljava/lang/String;
    .restart local v2    # "bearer":Ljava/lang/String;
    .restart local v3    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "path":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/Object;
    .restart local p4    # "auth":Z
    .restart local p5    # "tokenOverride":Ljava/lang/String;
    :cond_18d
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_190
    .catchall {:try_start_122 .. :try_end_190} :catchall_195

    .line 111
    .end local v0    # "parsed":Ljava/lang/Object;
    .end local v5    # "status":I
    .end local v9    # "text":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .restart local v5    # "status":I
    .restart local v9    # "text":Ljava/lang/String;
    move-object v1, v0

    .line 109
    .local v1, "parsed":Ljava/lang/Object;
    return-object v0

    .line 111
    .end local v1    # "parsed":Ljava/lang/Object;
    .end local v5    # "status":I
    .end local v9    # "text":Ljava/lang/String;
    :catchall_195
    move-exception v0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 83
    .end local v2    # "bearer":Ljava/lang/String;
    .end local v3    # "conn":Ljava/net/HttpURLConnection;
    :cond_19a
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;-><init>()V

    throw v0
.end method

.method public final signOut(Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .param p1, "done"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "done"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend;->getToken()Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "t":Ljava/lang/String;
    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend;->clearSession()V

    .line 52
    if-nez v0, :cond_19

    sget-object v1, Lcom/unnatimarble/inventory/backend/Backend;->main:Landroid/os/Handler;

    new-instance v2, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 53
    :cond_19
    new-instance v1, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)V

    invoke-virtual {p0, v1, p1}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 54
    return-void
.end method

###### Class com.unnatimarble.inventory.backend.Backend.Companion (com.unnatimarble.inventory.backend.Backend$Companion)
.class public final Lcom/unnatimarble/inventory/backend/Backend$Companion;
.super Ljava/lang/Object;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackend.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Backend.kt\ncom/unnatimarble/inventory/backend/Backend$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n1#2:167\n1563#3:168\n1634#3,3:169\n*S KotlinDebug\n*F\n+ 1 Backend.kt\ncom/unnatimarble/inventory/backend/Backend$Companion\n*L\n163#1:168\n163#1:169,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012J\u0010\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014*\u00020\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n \r*\u0004\u0018\u00010\u000c0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$Companion;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "KEY_TOKEN",
        "KEY_EXPIRES",
        "KEY_USER",
        "main",
        "Landroid/os/Handler;",
        "worker",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "instance",
        "Lcom/unnatimarble/inventory/backend/Backend;",
        "get",
        "context",
        "Landroid/content/Context;",
        "objects",
        "",
        "Lorg/json/JSONObject;",
        "Lorg/json/JSONArray;",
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

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    invoke-static {}, Lcom/unnatimarble/inventory/backend/Backend;->access$getInstance$cp()Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    if-nez v0, :cond_26

    monitor-enter p0

    .line 167
    const/4 v0, 0x0

    .line 160
    .local v0, "$i$a$-synchronized-Backend$Companion$get$1\\1\\160\\0":I
    :try_start_d
    invoke-static {}, Lcom/unnatimarble/inventory/backend/Backend;->access$getInstance$cp()Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v1

    if-nez v1, :cond_20

    new-instance v1, Lcom/unnatimarble/inventory/backend/Backend;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/unnatimarble/inventory/backend/Backend;-><init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v2, v1

    .line 167
    .local v2, "it\\2":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v3, 0x0

    .line 160
    .local v3, "$i$a$-also-Backend$Companion$get$1$1\\2\\160\\1":I
    sget-object v4, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    invoke-static {v2}, Lcom/unnatimarble/inventory/backend/Backend;->access$setInstance$cp(Lcom/unnatimarble/inventory/backend/Backend;)V
    :try_end_20
    .catchall {:try_start_d .. :try_end_20} :catchall_23

    .end local v0    # "$i$a$-synchronized-Backend$Companion$get$1\\1\\160\\0":I
    .end local v2    # "it\\2":Lcom/unnatimarble/inventory/backend/Backend;
    .end local v3    # "$i$a$-also-Backend$Companion$get$1$1\\2\\160\\1":I
    :cond_20
    monitor-exit p0

    move-object v0, v1

    goto :goto_26

    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_26
    :goto_26
    return-object v0
.end method

.method public final objects(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 11
    .param p1, "$this$objects"    # Lorg/json/JSONArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    const/4 v0, 0x0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 168
    .local v1, "$i$f$map\\1\\163":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 169
    .local v4, "$i$f$mapTo\\2\\168":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3b

    move-object v6, v5

    check-cast v6, Lkotlin/collections/IntIterator;

    invoke-virtual {v6}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v6

    .line 170
    .local v6, "item\\2":I
    move v7, v6

    .local v7, "it\\3":I
    const/4 v8, 0x0

    .line 163
    .local v8, "$i$a$-map-Backend$Companion$objects$1\\3\\170\\0":I
    invoke-virtual {p1, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 170
    .end local v7    # "it\\3":I
    .end local v8    # "$i$a$-map-Backend$Companion$objects$1\\3\\170\\0":I
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_24

    .line 171
    .end local v6    # "item\\2":I
    :cond_3b
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo\\2\\168":I
    check-cast v2, Ljava/util/List;

    .line 168
    nop

    .line 163
    .end local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map\\1\\163":I
    return-object v2
.end method

###### Class com.unnatimarble.inventory.backend.Backend.NotOnline (com.unnatimarble.inventory.backend.Backend$NotOnline)
.class public final Lcom/unnatimarble/inventory/backend/Backend$NotOnline;
.super Ljava/io/IOException;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NotOnline"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$NotOnline;",
        "Ljava/io/IOException;",
        "<init>",
        "()V",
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
.method public constructor <init>()V
    .registers 2

    .line 141
    const-string v0, "The app\'s server isn\'t online yet"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.backend.Backend.ServerError (com.unnatimarble.inventory.backend.Backend$ServerError)
.class public final Lcom/unnatimarble/inventory/backend/Backend$ServerError;
.super Ljava/io/IOException;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ServerError"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$ServerError;",
        "Ljava/io/IOException;",
        "status",
        "",
        "error",
        "",
        "<init>",
        "(ILjava/lang/String;)V",
        "getStatus",
        "()I",
        "getError",
        "()Ljava/lang/String;",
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
.field private final error:Ljava/lang/String;

.field private final status:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 4
    .param p1, "status"    # I
    .param p2, "error"    # Ljava/lang/String;

    const-string v0, "error"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->status:I

    iput-object p2, p0, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->error:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getError()Ljava/lang/String;
    .registers 2

    .line 146
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->error:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()I
    .registers 2

    .line 146
    iget v0, p0, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->status:I

    return v0
.end method

###### Class com.unnatimarble.inventory.backend.Backend.SignInRequired (com.unnatimarble.inventory.backend.Backend$SignInRequired)
.class public final Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;
.super Ljava/io/IOException;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SignInRequired"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;",
        "Ljava/io/IOException;",
        "<init>",
        "()V",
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
.method public constructor <init>()V
    .registers 2

    .line 144
    const-string v0, "Sign in to continue"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.backend.Backend.User (com.unnatimarble.inventory.backend.Backend$User)
.class public final Lcom/unnatimarble/inventory/backend/Backend$User;
.super Ljava/lang/Object;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "User"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unnatimarble/inventory/backend/Backend$User$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0086\u0008\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J7\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$User;",
        "",
        "id",
        "",
        "email",
        "",
        "name",
        "picture",
        "<init>",
        "(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getId",
        "()J",
        "getEmail",
        "()Ljava/lang/String;",
        "getName",
        "getPicture",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field public static final Companion:Lcom/unnatimarble/inventory/backend/Backend$User$Companion;


# instance fields
.field private final email:Ljava/lang/String;

.field private final id:J

.field private final name:Ljava/lang/String;

.field private final picture:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$User$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$User$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/unnatimarble/inventory/backend/Backend$User;->Companion:Lcom/unnatimarble/inventory/backend/Backend$User$Companion;

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "id"    # J
    .param p3, "email"    # Ljava/lang/String;
    .param p4, "name"    # Ljava/lang/String;
    .param p5, "picture"    # Ljava/lang/String;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    iput-object p3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    iput-object p4, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/backend/Backend$User;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 14

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-wide p1, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    :cond_6
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_d

    iget-object p3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    :cond_d
    move-object v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_14

    iget-object p4, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    :cond_14
    move-object v4, p4

    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_1b

    iget-object p5, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    :cond_1b
    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/unnatimarble/inventory/backend/Backend$User;->copy(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    return-wide v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 12

    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$User;

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/unnatimarble/inventory/backend/Backend$User;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/backend/Backend$User;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/backend/Backend$User;

    iget-wide v3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    iget-wide v5, v1, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_16

    return v2

    :cond_16
    iget-object v3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    return v2

    :cond_21
    iget-object v3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    return v2

    :cond_2c
    iget-object v3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    iget-object v1, v1, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    return v2

    :cond_37
    return v0
.end method

.method public final getEmail()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()J
    .registers 3

    .line 129
    iget-wide v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    return-wide v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPicture()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    iget-wide v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_f

    move v2, v3

    goto :goto_15

    :cond_f
    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_15
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    if-nez v2, :cond_1e

    move v2, v3

    goto :goto_24

    :cond_1e
    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_32

    :cond_2c
    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_32
    add-int/2addr v1, v3

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-wide v0, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->id:J

    iget-object v2, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->email:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->name:Ljava/lang/String;

    iget-object v4, p0, Lcom/unnatimarble/inventory/backend/Backend$User;->picture:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "User(id="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", email="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", picture="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.backend.Backend.User.Companion (com.unnatimarble.inventory.backend.Backend$User$Companion)
.class public final Lcom/unnatimarble/inventory/backend/Backend$User$Companion;
.super Ljava/lang/Object;
.source "Backend.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/backend/Backend$User;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackend.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Backend.kt\ncom/unnatimarble/inventory/backend/Backend$User$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,166:1\n1#2:167\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/backend/Backend$User$Companion;",
        "",
        "<init>",
        "()V",
        "from",
        "Lcom/unnatimarble/inventory/backend/Backend$User;",
        "o",
        "Lorg/json/JSONObject;",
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

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/unnatimarble/inventory/backend/Backend$User$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final from(Lorg/json/JSONObject;)Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 14
    .param p1, "o"    # Lorg/json/JSONObject;

    const-string v0, "o"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    nop

    .line 132
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 133
    const-string v0, "email"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    move-object v1, v0

    .local v1, "it\\1":Ljava/lang/String;
    const/4 v4, 0x0

    .line 133
    .local v4, "$i$a$-takeIf-Backend$User$Companion$from$1\\1\\133\\0":I
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lez v5, :cond_24

    move v5, v6

    goto :goto_25

    :cond_24
    move v5, v7

    :goto_25
    const-string v8, "null"

    if-eqz v5, :cond_31

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_31

    move v1, v6

    goto :goto_32

    :cond_31
    move v1, v7

    .end local v1    # "it\\1":Ljava/lang/String;
    .end local v4    # "$i$a$-takeIf-Backend$User$Companion$from$1\\1\\133\\0":I
    :goto_32
    const/4 v4, 0x0

    if-eqz v1, :cond_36

    goto :goto_37

    :cond_36
    move-object v0, v4

    .line 134
    :goto_37
    const-string v1, "name"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 167
    move-object v5, v1

    .local v5, "it\\2":Ljava/lang/String;
    const/4 v9, 0x0

    .line 134
    .local v9, "$i$a$-takeIf-Backend$User$Companion$from$2\\2\\134\\0":I
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-lez v10, :cond_4d

    move v10, v6

    goto :goto_4e

    :cond_4d
    move v10, v7

    :goto_4e
    if-eqz v10, :cond_58

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_58

    move v5, v6

    goto :goto_59

    :cond_58
    move v5, v7

    .end local v5    # "it\\2":Ljava/lang/String;
    .end local v9    # "$i$a$-takeIf-Backend$User$Companion$from$2\\2\\134\\0":I
    :goto_59
    if-eqz v5, :cond_5d

    move-object v5, v1

    goto :goto_5e

    :cond_5d
    move-object v5, v4

    .line 135
    :goto_5e
    const-string v1, "picture"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 167
    move-object v9, v1

    .local v9, "it\\3":Ljava/lang/String;
    const/4 v10, 0x0

    .line 135
    .local v10, "$i$a$-takeIf-Backend$User$Companion$from$3\\3\\135\\0":I
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_74

    move v11, v6

    goto :goto_75

    :cond_74
    move v11, v7

    :goto_75
    if-eqz v11, :cond_7e

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7e

    goto :goto_7f

    :cond_7e
    move v6, v7

    .end local v9    # "it\\3":Ljava/lang/String;
    .end local v10    # "$i$a$-takeIf-Backend$User$Companion$from$3\\3\\135\\0":I
    :goto_7f
    if-eqz v6, :cond_83

    move-object v6, v1

    goto :goto_84

    :cond_83
    move-object v6, v4

    .line 131
    :goto_84
    new-instance v1, Lcom/unnatimarble/inventory/backend/Backend$User;

    move-object v4, v0

    invoke-direct/range {v1 .. v6}, Lcom/unnatimarble/inventory/backend/Backend$User;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    return-object v1
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda0 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "run$lambda$15$lambda$14"
    proto = "(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend;->run$lambda$15$lambda$14(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda1 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "signOut$lambda$3"
    proto = "(Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lkotlin/Result;

    invoke-static {p1}, Lcom/unnatimarble/inventory/backend/Backend;->signOut$lambda$3(Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda2 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "signOut$lambda$4"
    proto = "(Lkotlin/jvm/functions/Function1;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda2;->f$0:Lkotlin/jvm/functions/Function1;

    invoke-static {v0}, Lcom/unnatimarble/inventory/backend/Backend;->signOut$lambda$4(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda3 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "signOut$lambda$6"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend;->signOut$lambda$6(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda4 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "deleteAccount$lambda$7"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda4;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda4;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    invoke-static {v0}, Lcom/unnatimarble/inventory/backend/Backend;->deleteAccount$lambda$7(Lcom/unnatimarble/inventory/backend/Backend;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda5 (com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/backend/Backend;"
    method = "run$lambda$15"
    proto = "(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;->f$0:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;->f$1:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;->f$0:Lkotlin/jvm/functions/Function0;

    iget-object v1, p0, Lcom/unnatimarble/inventory/backend/Backend$$ExternalSyntheticLambda5;->f$1:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend;->run$lambda$15(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
