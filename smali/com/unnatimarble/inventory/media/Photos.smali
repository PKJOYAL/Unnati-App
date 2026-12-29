###### Class com.unnatimarble.inventory.media.Photos (com.unnatimarble.inventory.media.Photos)
.class public final Lcom/unnatimarble/inventory/media/Photos;
.super Ljava/lang/Object;
.source "Photos.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPhotos.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Photos.kt\ncom/unnatimarble/inventory/media/Photos\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,61:1\n1#2:62\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tJ\"\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0008\u0002\u0010\u0011\u001a\u00020\t\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/media/Photos;",
        "",
        "<init>",
        "()V",
        "pick",
        "",
        "activity",
        "Landroid/app/Activity;",
        "requestCode",
        "",
        "maxItems",
        "keep",
        "Ljava/io/File;",
        "context",
        "Landroid/content/Context;",
        "source",
        "Landroid/net/Uri;",
        "maxEdge",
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
.field public static final INSTANCE:Lcom/unnatimarble/inventory/media/Photos;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unnatimarble/inventory/media/Photos;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/media/Photos;-><init>()V

    sput-object v0, Lcom/unnatimarble/inventory/media/Photos;->INSTANCE:Lcom/unnatimarble/inventory/media/Photos;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic keep$default(Lcom/unnatimarble/inventory/media/Photos;Landroid/content/Context;Landroid/net/Uri;IILjava/lang/Object;)Ljava/io/File;
    .registers 6

    .line 33
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_6

    const/16 p3, 0x2d0

    :cond_6
    invoke-virtual {p0, p1, p2, p3}, Lcom/unnatimarble/inventory/media/Photos;->keep(Landroid/content/Context;Landroid/net/Uri;I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final keep(Landroid/content/Context;Landroid/net/Uri;I)Ljava/io/File;
    .registers 25
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "source"    # Landroid/net/Uri;
    .param p3, "maxEdge"    # I

    move-object/from16 v1, p2

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    const/4 v3, 0x0

    :try_start_f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/unnatimarble/inventory/media/Photos;

    move-object v4, v0

    .local v4, "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    const/4 v5, 0x0

    .line 34
    .local v5, "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v6, v0

    .line 35
    .local v6, "resolver\\1":Landroid/content/ContentResolver;
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v7, v0

    .line 62
    .local v7, "$this$keep_u24lambda_u248_u24lambda_u240\\2":Landroid/graphics/BitmapFactory$Options;
    const/4 v8, 0x0

    .line 35
    .local v8, "$i$a$-apply-Photos$keep$1$bounds$1\\2\\35\\1":I
    const/4 v9, 0x1

    iput-boolean v9, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .end local v7    # "$this$keep_u24lambda_u248_u24lambda_u240\\2":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "$i$a$-apply-Photos$keep$1$bounds$1\\2\\35\\1":I
    move-object v7, v0

    .line 36
    .local v7, "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    invoke-virtual {v6, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_31
    .catchall {:try_start_f .. :try_end_31} :catchall_16d

    :try_start_31
    move-object v0, v8

    check-cast v0, Ljava/io/InputStream;

    .line 62
    .local v0, "it\\3":Ljava/io/InputStream;
    const/4 v10, 0x0

    .line 36
    .local v10, "$i$a$-use-Photos$keep$1$1\\3\\36\\1":I
    invoke-static {v0, v3, v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_15f

    .end local v0    # "it\\3":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-Photos$keep$1$1\\3\\36\\1":I
    :try_start_38
    invoke-static {v8, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 37
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_16d

    if-lez v0, :cond_15a

    :try_start_3f
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v0, :cond_47

    move/from16 v10, p3

    goto/16 :goto_15c

    .line 38
    :cond_47
    const/4 v0, 0x0

    .local v0, "sample\\1":I
    const/4 v0, 0x1

    move v8, v0

    .line 39
    .end local v0    # "sample\\1":I
    .local v8, "sample\\1":I
    :goto_4a
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v10, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v0, v10}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v10, v8, 0x2

    div-int/2addr v0, v10
    :try_end_55
    .catchall {:try_start_3f .. :try_end_55} :catchall_154

    move/from16 v10, p3

    if-lt v0, v10, :cond_5c

    mul-int/lit8 v8, v8, 0x2

    goto :goto_4a

    .line 40
    :cond_5c
    :try_start_5c
    invoke-virtual {v6, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_152

    :try_start_66
    move-object v0, v11

    check-cast v0, Ljava/io/InputStream;

    .local v0, "it\\4":Ljava/io/InputStream;
    const/4 v12, 0x0

    .line 41
    .local v12, "$i$a$-use-Photos$keep$1$decoded$1\\4\\40\\1":I
    new-instance v13, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v13}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 62
    move-object v14, v13

    .local v14, "$this$keep_u24lambda_u248_u24lambda_u243_u24lambda_u242\\5":Landroid/graphics/BitmapFactory$Options;
    const/4 v15, 0x0

    .line 41
    .local v15, "$i$a$-apply-Photos$keep$1$decoded$1$1\\5\\41\\4":I
    iput v8, v14, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .end local v14    # "$this$keep_u24lambda_u248_u24lambda_u243_u24lambda_u242\\5":Landroid/graphics/BitmapFactory$Options;
    .end local v15    # "$i$a$-apply-Photos$keep$1$decoded$1$1\\5\\41\\4":I
    sget-object v14, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0, v3, v13}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v13
    :try_end_79
    .catchall {:try_start_66 .. :try_end_79} :catchall_14a

    .line 40
    .end local v0    # "it\\4":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-Photos$keep$1$decoded$1\\4\\40\\1":I
    :try_start_79
    invoke-static {v11, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v13, :cond_7f

    .line 42
    return-object v3

    .line 40
    :cond_7f
    move-object v14, v13

    .line 43
    .local v14, "decoded\\1":Landroid/graphics/Bitmap;
    invoke-virtual {v6, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_8a
    .catchall {:try_start_79 .. :try_end_8a} :catchall_152

    :try_start_8a
    move-object v0, v11

    check-cast v0, Ljava/io/InputStream;

    .local v0, "it\\6":Ljava/io/InputStream;
    const/4 v12, 0x0

    .line 44
    .local v12, "$i$a$-use-Photos$keep$1$rotation$1\\6\\43\\1":I
    new-instance v13, Landroid/media/ExifInterface;

    invoke-direct {v13, v0}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string v15, "Orientation"

    invoke-virtual {v13, v15, v9}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v13
    :try_end_99
    .catchall {:try_start_8a .. :try_end_99} :catchall_142

    const/4 v15, 0x0

    sparse-switch v13, :sswitch_data_18a

    .line 48
    move v13, v15

    goto :goto_a7

    .line 47
    :sswitch_9f
    const/high16 v13, 0x43870000    # 270.0f

    goto :goto_a7

    .line 45
    :sswitch_a2
    const/high16 v13, 0x42b40000    # 90.0f

    goto :goto_a7

    .line 46
    :sswitch_a5
    const/high16 v13, 0x43340000    # 180.0f

    .line 49
    :goto_a7
    nop

    .line 43
    .end local v0    # "it\\6":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-Photos$keep$1$rotation$1\\6\\43\\1":I
    :try_start_a8
    invoke-static {v11, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 51
    .local v13, "rotation\\1":F
    cmpg-float v0, v13, v15

    if-nez v0, :cond_b0

    goto :goto_b1

    :cond_b0
    const/4 v9, 0x0

    :goto_b1
    if-eqz v9, :cond_b5

    move-object v0, v14

    goto :goto_d8

    .line 52
    :cond_b5
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v17

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v18

    new-instance v19, Landroid/graphics/Matrix;

    invoke-direct/range {v19 .. v19}, Landroid/graphics/Matrix;-><init>()V

    .line 62
    move-object/from16 v0, v19

    .local v0, "$this$keep_u24lambda_u248_u24lambda_u245\\7":Landroid/graphics/Matrix;
    const/4 v9, 0x0

    .line 52
    .local v9, "$i$a$-apply-Photos$keep$1$upright$1\\7\\52\\1":I
    invoke-virtual {v0, v13}, Landroid/graphics/Matrix;->postRotate(F)Z

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v0    # "$this$keep_u24lambda_u248_u24lambda_u245\\7":Landroid/graphics/Matrix;
    .end local v9    # "$i$a$-apply-Photos$keep$1$upright$1\\7\\52\\1":I
    const/16 v20, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v14 .. v20}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v9, "createBitmap(...)"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    :goto_d8
    move-object v9, v0

    .line 53
    .local v9, "upright\\1":Landroid/graphics/Bitmap;
    new-instance v0, Ljava/io/File;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    const-string v12, "item-photos"

    invoke-direct {v0, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v11, v0

    .line 62
    .local v11, "$this$keep_u24lambda_u248_u24lambda_u246\\8":Ljava/io/File;
    const/4 v12, 0x0

    .line 53
    .local v12, "$i$a$-apply-Photos$keep$1$directory$1\\8\\53\\1":I
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .end local v11    # "$this$keep_u24lambda_u248_u24lambda_u246\\8":Ljava/io/File;
    .end local v12    # "$i$a$-apply-Photos$keep$1$directory$1\\8\\53\\1":I
    move-object v11, v0

    .line 54
    .local v11, "directory\\1":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "item-"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ".jpg"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .local v3, "file\\1":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    .line 55
    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_115
    .catchall {:try_start_a8 .. :try_end_115} :catchall_152

    :try_start_115
    move-object v0, v12

    check-cast v0, Ljava/io/FileOutputStream;

    .line 62
    .local v0, "it\\9":Ljava/io/FileOutputStream;
    const/4 v15, 0x0

    .line 55
    .local v15, "$i$a$-use-Photos$keep$1$2\\9\\55\\1":I
    move-object/from16 v17, v0

    .end local v0    # "it\\9":Ljava/io/FileOutputStream;
    .local v17, "it\\9":Ljava/io/FileOutputStream;
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object/from16 v1, v17

    check-cast v1, Ljava/io/OutputStream;

    const/16 v2, 0x52

    invoke-virtual {v9, v0, v2, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_126
    .catchall {:try_start_115 .. :try_end_126} :catchall_13a

    .end local v15    # "$i$a$-use-Photos$keep$1$2\\9\\55\\1":I
    .end local v17    # "it\\9":Ljava/io/FileOutputStream;
    const/4 v1, 0x0

    :try_start_127
    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 56
    if-eq v9, v14, :cond_12f

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 57
    :cond_12f
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 58
    nop

    .line 33
    .end local v3    # "file\\1":Ljava/io/File;
    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "sample\\1":I
    .end local v9    # "upright\\1":Landroid/graphics/Bitmap;
    .end local v11    # "directory\\1":Ljava/io/File;
    .end local v13    # "rotation\\1":F
    .end local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_137
    .catchall {:try_start_127 .. :try_end_137} :catchall_152

    const/16 v16, 0x0

    goto :goto_17c

    .line 55
    .restart local v3    # "file\\1":Ljava/io/File;
    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local v8    # "sample\\1":I
    .restart local v9    # "upright\\1":Landroid/graphics/Bitmap;
    .restart local v11    # "directory\\1":Ljava/io/File;
    .restart local v13    # "rotation\\1":F
    .restart local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    :catchall_13a
    move-exception v0

    move-object v1, v0

    .end local v3    # "file\\1":Ljava/io/File;
    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "sample\\1":I
    .end local v9    # "upright\\1":Landroid/graphics/Bitmap;
    .end local v11    # "directory\\1":Ljava/io/File;
    .end local v13    # "rotation\\1":F
    .end local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    :try_start_13c
    throw v1
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13d

    .restart local v3    # "file\\1":Ljava/io/File;
    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local v8    # "sample\\1":I
    .restart local v9    # "upright\\1":Landroid/graphics/Bitmap;
    .restart local v11    # "directory\\1":Ljava/io/File;
    .restart local v13    # "rotation\\1":F
    .restart local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_13d
    move-exception v0

    :try_start_13e
    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    throw v0
    :try_end_142
    .catchall {:try_start_13e .. :try_end_142} :catchall_152

    .line 43
    .end local v3    # "file\\1":Ljava/io/File;
    .end local v9    # "upright\\1":Landroid/graphics/Bitmap;
    .end local v11    # "directory\\1":Ljava/io/File;
    .end local v13    # "rotation\\1":F
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_142
    move-exception v0

    move-object v1, v0

    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "sample\\1":I
    .end local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    :try_start_144
    throw v1
    :try_end_145
    .catchall {:try_start_144 .. :try_end_145} :catchall_145

    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local v8    # "sample\\1":I
    .restart local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_145
    move-exception v0

    :try_start_146
    invoke-static {v11, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    throw v0
    :try_end_14a
    .catchall {:try_start_146 .. :try_end_14a} :catchall_152

    .line 40
    .end local v14    # "decoded\\1":Landroid/graphics/Bitmap;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_14a
    move-exception v0

    move-object v1, v0

    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "sample\\1":I
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    :try_start_14c
    throw v1
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14d

    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local v8    # "sample\\1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_14d
    move-exception v0

    :try_start_14e
    invoke-static {v11, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    throw v0
    :try_end_152
    .catchall {:try_start_14e .. :try_end_152} :catchall_152

    .line 33
    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "sample\\1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_152
    move-exception v0

    goto :goto_157

    :catchall_154
    move-exception v0

    move/from16 v10, p3

    :goto_157
    const/16 v16, 0x0

    goto :goto_172

    .line 37
    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    :cond_15a
    move/from16 v10, p3

    :goto_15c
    const/16 v16, 0x0

    return-object v16

    .line 36
    :catchall_15f
    move-exception v0

    move/from16 v10, p3

    move-object/from16 v16, v3

    move-object v1, v0

    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    :try_start_165
    throw v1
    :try_end_166
    .catchall {:try_start_165 .. :try_end_166} :catchall_166

    .restart local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .restart local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .restart local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .restart local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_166
    move-exception v0

    :try_start_167
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "source":Landroid/net/Uri;
    .end local p3    # "maxEdge":I
    throw v0
    :try_end_16b
    .catchall {:try_start_167 .. :try_end_16b} :catchall_16b

    .line 33
    .end local v4    # "$this$keep_u24lambda_u248\\1":Lcom/unnatimarble/inventory/media/Photos;
    .end local v5    # "$i$a$-runCatching-Photos$keep$1\\1\\33\\0":I
    .end local v6    # "resolver\\1":Landroid/content/ContentResolver;
    .end local v7    # "bounds\\1":Landroid/graphics/BitmapFactory$Options;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "source":Landroid/net/Uri;
    .restart local p3    # "maxEdge":I
    :catchall_16b
    move-exception v0

    goto :goto_172

    :catchall_16d
    move-exception v0

    move/from16 v10, p3

    move-object/from16 v16, v3

    :goto_172
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    :goto_17c
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_185

    move-object/from16 v3, v16

    goto :goto_186

    :cond_185
    move-object v3, v0

    :goto_186
    check-cast v3, Ljava/io/File;

    return-object v3

    nop

    :sswitch_data_18a
    .sparse-switch
        0x3 -> :sswitch_a5
        0x6 -> :sswitch_a2
        0x8 -> :sswitch_9f
    .end sparse-switch
.end method

.method public final pick(Landroid/app/Activity;II)V
    .registers 8
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "requestCode"    # I
    .param p3, "maxItems"    # I

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    const/4 v0, 0x3

    const/4 v1, 0x1

    invoke-static {p3, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 20
    .local v0, "limit":I
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-ge v2, v3, :cond_39

    .line 21
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_1f

    invoke-static {v3}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1f

    goto :goto_39

    .line 25
    :cond_1f
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.GET_CONTENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 26
    const-string v3, "image/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 27
    const-string v3, "android.intent.category.OPENABLE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 28
    const-string v3, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    goto :goto_46

    .line 23
    :cond_39
    :goto_39
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.provider.extra.PICK_IMAGES_MAX"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 20
    :goto_46
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 30
    .local v1, "picker":Landroid/content/Intent;
    invoke-virtual {p1, v1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 31
    return-void
.end method
