###### Class com.unnatimarble.inventory.UnnatiApplication (com.unnatimarble.inventory.UnnatiApplication)
.class public final Lcom/unnatimarble/inventory/UnnatiApplication;
.super Landroid/app/Application;
.source "UnnatiApplication.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/UnnatiApplication;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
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


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method static final onCreate$lambda$0(Lcom/unnatimarble/inventory/UnnatiApplication;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 9
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/UnnatiApplication;
    .param p1, "$previousHandler"    # Ljava/lang/Thread$UncaughtExceptionHandler;
    .param p2, "thread"    # Ljava/lang/Thread;
    .param p3, "error"    # Ljava/lang/Throwable;

    .line 28
    const-string v0, "dev.appmama.action.REPORT_CRASH"

    .line 30
    :try_start_2
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 31
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/unnatimarble/inventory/UnnatiApplication;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 32
    nop

    .line 29
    const/4 v3, 0x0

    const/high16 v4, 0x4000000

    invoke-static {v1, v3, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 34
    .local v1, "sender":Landroid/app/PendingIntent;
    nop

    .line 35
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 36
    const-string v0, "dev.appmama"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 37
    const-string v2, "dev.appmama.extra.PACKAGE"

    invoke-virtual {p0}, Lcom/unnatimarble/inventory/UnnatiApplication;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 38
    const-string v2, "dev.appmama.extra.SENDER"

    move-object v3, v1

    check-cast v3, Landroid/os/Parcelable;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 39
    const-string v2, "dev.appmama.extra.TRACE"

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x4e20

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 40
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 34
    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/UnnatiApplication;->startActivity(Landroid/content/Intent;)V
    :try_end_55
    .catchall {:try_start_2 .. :try_end_55} :catchall_56

    .end local v1    # "sender":Landroid/app/PendingIntent;
    goto :goto_57

    .line 42
    :catchall_56
    move-exception v0

    .line 44
    :goto_57
    if-eqz p1, :cond_5d

    .line 45
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 50
    return-void

    .line 47
    :cond_5d
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 48
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "System.exit returned normally, while it was supposed to halt JVM."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public onCreate()V
    .registers 6

    .line 23
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 24
    sget-object v0, Lcom/unnatimarble/inventory/SalesOrderNotifications;->INSTANCE:Lcom/unnatimarble/inventory/SalesOrderNotifications;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/SalesOrderNotifications;->createChannel(Landroid/content/Context;)V

    .line 26
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 27
    .local v0, "previousHandler":Ljava/lang/Thread$UncaughtExceptionHandler;
    new-instance v1, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;-><init>(Lcom/unnatimarble/inventory/UnnatiApplication;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 52
    move-object v1, p0

    check-cast v1, Landroid/app/Application;

    .line 53
    .local v1, "app":Landroid/app/Application;
    nop

    .line 54
    const/4 v2, 0x0

    :try_start_1c
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/UnnatiApplication;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-string v4, "dev.appmama"

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_25} :catch_27

    .line 55
    const/4 v2, 0x1

    goto :goto_29

    .line 56
    :catch_27
    move-exception v3

    .line 57
    .local v3, "<unused var>":Ljava/lang/Exception;
    nop

    .line 53
    .end local v3    # "<unused var>":Ljava/lang/Exception;
    :goto_29
    nop

    .line 59
    .local v2, "appMamaInstalled":Z
    if-eqz v2, :cond_36

    new-instance v3, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;

    invoke-direct {v3, v1}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;-><init>(Landroid/app/Application;)V

    check-cast v3, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p0, v3}, Lcom/unnatimarble/inventory/UnnatiApplication;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 132
    :cond_36
    return-void
.end method

###### Class com.unnatimarble.inventory.UnnatiApplication.AnonymousClass2 (com.unnatimarble.inventory.UnnatiApplication$onCreate$2)
.class public final Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;
.super Ljava/lang/Object;
.source "UnnatiApplication.kt"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unnatimarble/inventory/UnnatiApplication;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnnatiApplication.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnnatiApplication.kt\ncom/unnatimarble/inventory/UnnatiApplication$onCreate$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,134:1\n1#2:135\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000c\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002J\u001a\u0010\r\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u0011\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u0012\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0010\u0010\u0014\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016R\u0016\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "com/unnatimarble/inventory/UnnatiApplication$onCreate$2",
        "Landroid/app/Application$ActivityLifecycleCallbacks;",
        "sensors",
        "Landroid/hardware/SensorManager;",
        "kotlin.jvm.PlatformType",
        "listener",
        "Landroid/hardware/SensorEventListener;",
        "onActivityResumed",
        "",
        "activity",
        "Landroid/app/Activity;",
        "onActivityPaused",
        "sendScreenshot",
        "onActivityCreated",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onActivityStarted",
        "onActivityStopped",
        "onActivitySaveInstanceState",
        "outState",
        "onActivityDestroyed",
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
.field final synthetic $app:Landroid/app/Application;

.field private listener:Landroid/hardware/SensorEventListener;

.field private final sensors:Landroid/hardware/SensorManager;


# direct methods
.method constructor <init>(Landroid/app/Application;)V
    .registers 3
    .param p1, "$app"    # Landroid/app/Application;

    iput-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->$app:Landroid/app/Application;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sensors:Landroid/hardware/SensorManager;

    .line 59
    return-void
.end method

.method public static final synthetic access$sendScreenshot(Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;Landroid/app/Activity;)V
    .registers 2
    .param p0, "$this"    # Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;
    .param p1, "activity"    # Landroid/app/Activity;

    .line 59
    invoke-direct {p0, p1}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sendScreenshot(Landroid/app/Activity;)V

    return-void
.end method

.method private final sendScreenshot(Landroid/app/Activity;)V
    .registers 8
    .param p1, "activity"    # Landroid/app/Activity;

    .line 93
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "getDecorView(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    .local v0, "view":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-eqz v1, :cond_45

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_45

    .line 95
    :cond_1a
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "createBitmap(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    .local v1, "shot":Landroid/graphics/Bitmap;
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    iget-object v3, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->$app:Landroid/app/Application;

    new-instance v4, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v3, p1}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;-><init>(Landroid/graphics/Bitmap;Landroid/app/Application;Landroid/app/Activity;)V

    .line 123
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 96
    invoke-static {v2, v1, v4, v3}, Landroid/view/PixelCopy;->request(Landroid/view/Window;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V

    .line 124
    return-void

    .line 94
    .end local v1    # "shot":Landroid/graphics/Bitmap;
    :cond_45
    :goto_45
    return-void
.end method

.method static final sendScreenshot$lambda$2(Landroid/graphics/Bitmap;Landroid/app/Application;Landroid/app/Activity;I)V
    .registers 14
    .param p0, "$shot"    # Landroid/graphics/Bitmap;
    .param p1, "$app"    # Landroid/app/Application;
    .param p2, "$activity"    # Landroid/app/Activity;
    .param p3, "result"    # I

    .line 97
    const-string v0, "dev.appmama.action.SEND_FEEDBACK"

    if-eqz p3, :cond_5

    return-void

    .line 98
    :cond_5
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44870000    # 1080.0f

    div-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 100
    .local v1, "scale":F
    nop

    .line 101
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 102
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    invoke-static {v4, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 103
    nop

    .line 99
    invoke-static {p0, v2, v4, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v4, "createScaledBitmap(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    .local v2, "small":Landroid/graphics/Bitmap;
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 106
    move-object v5, v4

    .line 135
    .local v5, "it\\1":Ljava/io/ByteArrayOutputStream;
    const/4 v6, 0x0

    .line 106
    .local v6, "$i$a$-also-UnnatiApplication$onCreate$2$sendScreenshot$1$jpeg$1\\1\\106\\0":I
    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v8, 0x4b

    move-object v9, v5

    check-cast v9, Ljava/io/OutputStream;

    invoke-virtual {v2, v7, v8, v9}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 107
    .end local v5    # "it\\1":Ljava/io/ByteArrayOutputStream;
    .end local v6    # "$i$a$-also-UnnatiApplication$onCreate$2$sendScreenshot$1$jpeg$1\\1\\106\\0":I
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    .line 105
    nop

    .line 108
    .local v4, "jpeg":[B
    nop

    .line 110
    :try_start_54
    move-object v5, p1

    check-cast v5, Landroid/content/Context;

    .line 111
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    .line 112
    nop

    .line 109
    const/high16 v7, 0x4000000

    invoke-static {v5, v3, v6, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 114
    .local v3, "sender":Landroid/app/PendingIntent;
    nop

    .line 115
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 116
    const-string v0, "dev.appmama"

    invoke-virtual {v5, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 117
    const-string v5, "dev.appmama.extra.PACKAGE"

    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 118
    const-string v5, "dev.appmama.extra.SENDER"

    move-object v6, v3

    check-cast v6, Landroid/os/Parcelable;

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 119
    const-string v5, "dev.appmama.extra.SCREENSHOT"

    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    move-result-object v0

    .line 114
    invoke-virtual {p2, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_93
    .catchall {:try_start_54 .. :try_end_93} :catchall_94

    .end local v3    # "sender":Landroid/app/PendingIntent;
    goto :goto_95

    .line 121
    :catchall_94
    move-exception v0

    .line 123
    :goto_95
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->listener:Landroid/hardware/SensorEventListener;

    if-eqz v0, :cond_11

    .line 135
    .local v0, "it\\1":Landroid/hardware/SensorEventListener;
    const/4 v1, 0x0

    .line 88
    .local v1, "$i$a$-let-UnnatiApplication$onCreate$2$onActivityPaused$1\\1\\88\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sensors:Landroid/hardware/SensorManager;

    if-eqz v2, :cond_11

    invoke-virtual {v2, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 89
    .end local v0    # "it\\1":Landroid/hardware/SensorEventListener;
    .end local v1    # "$i$a$-let-UnnatiApplication$onCreate$2$onActivityPaused$1\\1\\88\\0":I
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->listener:Landroid/hardware/SensorEventListener;

    .line 90
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 10
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sensors:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_38

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-nez v0, :cond_12

    move-object v7, p1

    goto :goto_39

    .line 65
    .local v0, "accelerometer":Landroid/hardware/Sensor;
    :cond_12
    new-instance v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v5, v1

    .line 66
    .local v5, "jolts":Lkotlin/jvm/internal/Ref$IntRef;
    new-instance v4, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 67
    .local v4, "firstJolt":Lkotlin/jvm/internal/Ref$LongRef;
    new-instance v3, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 68
    .local v3, "lastJolt":Lkotlin/jvm/internal/Ref$LongRef;
    new-instance v2, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;

    move-object v6, p0

    move-object v7, p1

    .end local p1    # "activity":Landroid/app/Activity;
    .local v7, "activity":Landroid/app/Activity;
    invoke-direct/range {v2 .. v7}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;-><init>(Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$IntRef;Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;Landroid/app/Activity;)V

    .line 83
    .local v2, "sensorListener":Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;
    move-object p1, v2

    check-cast p1, Landroid/hardware/SensorEventListener;

    iput-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->listener:Landroid/hardware/SensorEventListener;

    .line 84
    iget-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sensors:Landroid/hardware/SensorManager;

    move-object v1, v2

    check-cast v1, Landroid/hardware/SensorEventListener;

    const/4 v6, 0x2

    invoke-virtual {p1, v1, v0, v6}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 85
    return-void

    .line 64
    .end local v0    # "accelerometer":Landroid/hardware/Sensor;
    .end local v2    # "sensorListener":Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;
    .end local v3    # "lastJolt":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v4    # "firstJolt":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v5    # "jolts":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v7    # "activity":Landroid/app/Activity;
    .restart local p1    # "activity":Landroid/app/Activity;
    :cond_38
    move-object v7, p1

    .end local p1    # "activity":Landroid/app/Activity;
    .restart local v7    # "activity":Landroid/app/Activity;
    :goto_39
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "outState"    # Landroid/os/Bundle;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outState"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    return-void
.end method

###### Class com.unnatimarble.inventory.UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0 (com.unnatimarble.inventory.UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;"
    method = "sendScreenshot$lambda$2"
    proto = "(Landroid/graphics/Bitmap;Landroid/app/Application;Landroid/app/Activity;I)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/graphics/Bitmap;

.field public final synthetic f$1:Landroid/app/Application;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Bitmap;Landroid/app/Application;Landroid/app/Activity;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$1:Landroid/app/Application;

    iput-object p3, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$1:Landroid/app/Application;

    iget-object v2, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2, p1}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->sendScreenshot$lambda$2(Landroid/graphics/Bitmap;Landroid/app/Application;Landroid/app/Activity;I)V

    return-void
.end method

###### Class com.unnatimarble.inventory.UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1 (com.unnatimarble.inventory.UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1)
.class public final Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;
.super Ljava/lang/Object;
.source "UnnatiApplication.kt"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->onActivityResumed(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u001a\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1",
        "Landroid/hardware/SensorEventListener;",
        "onSensorChanged",
        "",
        "event",
        "Landroid/hardware/SensorEvent;",
        "onAccuracyChanged",
        "sensor",
        "Landroid/hardware/Sensor;",
        "accuracy",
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
.field final synthetic $activity:Landroid/app/Activity;

.field final synthetic $firstJolt:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic $jolts:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $lastJolt:Lkotlin/jvm/internal/Ref$LongRef;

.field final synthetic this$0:Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$IntRef;Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;Landroid/app/Activity;)V
    .registers 6
    .param p1, "$lastJolt"    # Lkotlin/jvm/internal/Ref$LongRef;
    .param p2, "$firstJolt"    # Lkotlin/jvm/internal/Ref$LongRef;
    .param p3, "$jolts"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p4, "$receiver"    # Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;
    .param p5, "$activity"    # Landroid/app/Activity;

    iput-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$lastJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p2, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$firstJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p3, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$jolts:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->this$0:Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;

    iput-object p5, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$activity:Landroid/app/Activity;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 81
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 13
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 71
    .local v0, "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    .line 72
    .local v2, "y":F
    iget-object v4, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    .line 73
    .local v4, "z":F
    mul-float v5, v0, v0

    mul-float v6, v2, v2

    add-float/2addr v5, v6

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    const/high16 v6, 0x44290000    # 676.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_23

    return-void

    .line 74
    :cond_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 75
    .local v5, "now":J
    iget-object v7, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$lastJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v7, v7, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0xc8

    cmp-long v7, v7, v9

    if-gez v7, :cond_34

    return-void

    .line 76
    :cond_34
    iget-object v7, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$firstJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v7, v7, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0x5dc

    cmp-long v7, v7, v9

    if-lez v7, :cond_48

    iget-object v7, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$jolts:Lkotlin/jvm/internal/Ref$IntRef;

    iput v1, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$firstJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide v5, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 77
    :cond_48
    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$lastJolt:Lkotlin/jvm/internal/Ref$LongRef;

    iput-wide v5, v1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 78
    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$jolts:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v7, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$jolts:Lkotlin/jvm/internal/Ref$IntRef;

    iget v7, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v7, v3

    iput v7, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$jolts:Lkotlin/jvm/internal/Ref$IntRef;

    iget v1, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_63

    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->this$0:Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;

    iget-object v3, p0, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1;->$activity:Landroid/app/Activity;

    invoke-static {v1, v3}, Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;->access$sendScreenshot(Lcom/unnatimarble/inventory/UnnatiApplication$onCreate$2;Landroid/app/Activity;)V

    .line 79
    :cond_63
    return-void
.end method

###### Class com.unnatimarble.inventory.UnnatiApplication$$ExternalSyntheticLambda0 (com.unnatimarble.inventory.UnnatiApplication$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/UnnatiApplication;"
    method = "onCreate$lambda$0"
    proto = "(Lcom/unnatimarble/inventory/UnnatiApplication;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/UnnatiApplication;

.field public final synthetic f$1:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/UnnatiApplication;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/UnnatiApplication;

    iput-object p2, p0, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/UnnatiApplication;

    iget-object v1, p0, Lcom/unnatimarble/inventory/UnnatiApplication$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0, v1, p1, p2}, Lcom/unnatimarble/inventory/UnnatiApplication;->onCreate$lambda$0(Lcom/unnatimarble/inventory/UnnatiApplication;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
