###### Class com.unnatimarble.inventory.SplashActivity (com.unnatimarble.inventory.SplashActivity)
.class public final Lcom/unnatimarble/inventory/SplashActivity;
.super Landroid/app/Activity;
.source "SplashActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSplashActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SplashActivity.kt\ncom/unnatimarble/inventory/SplashActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,46:1\n1#2:47\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\u0008\u0010\u000c\u001a\u00020\tH\u0014J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/SplashActivity;",
        "Landroid/app/Activity;",
        "<init>",
        "()V",
        "mainHandler",
        "Landroid/os/Handler;",
        "openApp",
        "Ljava/lang/Runnable;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "dp",
        "",
        "value",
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
.field private final mainHandler:Landroid/os/Handler;

.field private final openApp:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/unnatimarble/inventory/SplashActivity;->mainHandler:Landroid/os/Handler;

    .line 16
    new-instance v0, Lcom/unnatimarble/inventory/SplashActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/unnatimarble/inventory/SplashActivity$$ExternalSyntheticLambda0;-><init>(Lcom/unnatimarble/inventory/SplashActivity;)V

    iput-object v0, p0, Lcom/unnatimarble/inventory/SplashActivity;->openApp:Ljava/lang/Runnable;

    .line 14
    return-void
.end method

.method private final dp(I)I
    .registers 4
    .param p1, "value"    # I

    .line 44
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/unnatimarble/inventory/SplashActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static final openApp$lambda$0(Lcom/unnatimarble/inventory/SplashActivity;)V
    .registers 4
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/SplashActivity;

    .line 17
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/unnatimarble/inventory/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 18
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/SplashActivity;->finish()V

    .line 19
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 12
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x11

    const/16 v2, 0x12

    invoke-static {v1, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 24
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/SplashActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v1, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 26
    invoke-virtual {p0}, Lcom/unnatimarble/inventory/SplashActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "brand-logo.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;

    :try_start_29
    move-object v3, v0

    check-cast v3, Ljava/io/InputStream;

    .line 47
    .local v3, "it\\1":Ljava/io/InputStream;
    const/4 v4, 0x0

    .line 26
    .local v4, "$i$a$-use-SplashActivity$onCreate$logo$1\\1\\26\\0":I
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_8c

    .end local v3    # "it\\1":Ljava/io/InputStream;
    .end local v4    # "$i$a$-use-SplashActivity$onCreate$logo$1\\1\\26\\0":I
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 27
    .local v5, "logo":Landroid/graphics/Bitmap;
    new-instance v0, Landroid/widget/ImageView;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move-object v3, v0

    .local v3, "$this$onCreate_u24lambda_u242\\2":Landroid/widget/ImageView;
    const/4 v4, 0x0

    .line 28
    .local v4, "$i$a$-apply-SplashActivity$onCreate$image$1\\2\\27\\0":I
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 29
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 30
    sget v6, Lcom/unnatimarble/inventory/R$string;->app_name:I

    invoke-virtual {p0, v6}, Lcom/unnatimarble/inventory/SplashActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 31
    nop

    .line 27
    .end local v3    # "$this$onCreate_u24lambda_u242\\2":Landroid/widget/ImageView;
    .end local v4    # "$i$a$-apply-SplashActivity$onCreate$image$1\\2\\27\\0":I
    nop

    .line 32
    .local v0, "image":Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/FrameLayout;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object v4, v3

    .local v4, "$this$onCreate_u24lambda_u243\\3":Landroid/widget/FrameLayout;
    const/4 v6, 0x0

    .line 33
    .local v6, "$i$a$-apply-SplashActivity$onCreate$1\\3\\32\\0":I
    invoke-static {v1, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 34
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v8, 0x12c

    invoke-direct {p0, v8}, Lcom/unnatimarble/inventory/SplashActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/unnatimarble/inventory/SplashActivity;->dp(I)I

    move-result v8

    invoke-direct {v7, v9, v8, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    check-cast v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 35
    nop

    .line 32
    .end local v4    # "$this$onCreate_u24lambda_u243\\3":Landroid/widget/FrameLayout;
    .end local v6    # "$i$a$-apply-SplashActivity$onCreate$1\\3\\32\\0":I
    check-cast v3, Landroid/view/View;

    invoke-virtual {p0, v3}, Lcom/unnatimarble/inventory/SplashActivity;->setContentView(Landroid/view/View;)V

    .line 36
    iget-object v1, p0, Lcom/unnatimarble/inventory/SplashActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/unnatimarble/inventory/SplashActivity;->openApp:Ljava/lang/Runnable;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 37
    return-void

    .line 26
    .end local v0    # "image":Landroid/widget/ImageView;
    .end local v5    # "logo":Landroid/graphics/Bitmap;
    :catchall_8c
    move-exception v1

    .end local p1    # "savedInstanceState":Landroid/os/Bundle;
    :try_start_8d
    throw v1
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_8e

    .restart local p1    # "savedInstanceState":Landroid/os/Bundle;
    :catchall_8e
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method protected onDestroy()V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/unnatimarble/inventory/SplashActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/unnatimarble/inventory/SplashActivity;->openApp:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 41
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 42
    return-void
.end method

###### Class com.unnatimarble.inventory.SplashActivity$$ExternalSyntheticLambda0 (com.unnatimarble.inventory.SplashActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/unnatimarble/inventory/SplashActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/SplashActivity;"
    method = "openApp$lambda$0"
    proto = "(Lcom/unnatimarble/inventory/SplashActivity;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/SplashActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/SplashActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/SplashActivity$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/SplashActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/SplashActivity$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/SplashActivity;

    invoke-static {v0}, Lcom/unnatimarble/inventory/SplashActivity;->openApp$lambda$0(Lcom/unnatimarble/inventory/SplashActivity;)V

    return-void
.end method
