package com.unnatimarble.inventory.media;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.media.ExifInterface;
import android.net.Uri;
import android.os.Build;
import android.os.ext.SdkExtensions;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: Photos.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tJ\"\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\b\b\u0002\u0010\u0011\u001a\u00020\t¨\u0006\u0012"}, d2 = {"Lcom/unnatimarble/inventory/media/Photos;", "", "<init>", "()V", "pick", "", "activity", "Landroid/app/Activity;", "requestCode", "", "maxItems", "keep", "Ljava/io/File;", "context", "Landroid/content/Context;", "source", "Landroid/net/Uri;", "maxEdge", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class Photos {
    public static final Photos INSTANCE = new Photos();

    private Photos() {
    }

    public final void pick(Activity activity, int requestCode, int maxItems) {
        Intent picker;
        Intrinsics.checkNotNullParameter(activity, "activity");
        int limit = RangesKt.coerceIn(maxItems, 1, 3);
        if (Build.VERSION.SDK_INT >= 33 || (Build.VERSION.SDK_INT >= 30 && SdkExtensions.getExtensionVersion(30) >= 2)) {
            picker = new Intent("android.provider.action.PICK_IMAGES").putExtra("android.provider.extra.PICK_IMAGES_MAX", limit);
        } else {
            picker = new Intent("android.intent.action.GET_CONTENT").setType("image/*").addCategory("android.intent.category.OPENABLE").putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
        }
        Intrinsics.checkNotNull(picker);
        activity.startActivityForResult(picker, requestCode);
    }

    public static /* synthetic */ File keep$default(Photos photos, Context context, Uri uri, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 720;
        }
        return photos.keep(context, uri, i);
    }

    /* JADX WARN: Code duplicated, block: B:83:0x0182  */
    /* JADX WARN: Code duplicated, block: B:84:0x0185  */
    public final File keep(Context context, Uri source, int maxEdge) {
        Object obj;
        Object objM8constructorimpl;
        Object obj2;
        float f;
        Bitmap bitmapCreateBitmap;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(source, "source");
        try {
            Result.Companion companion = Result.INSTANCE;
            Photos photos = this;
            ContentResolver contentResolver = context.getContentResolver();
            BitmapFactory.Options options = new BitmapFactory.Options();
            boolean z = true;
            options.inJustDecodeBounds = true;
            InputStream inputStreamOpenInputStream = contentResolver.openInputStream(source);
            Intrinsics.checkNotNull(inputStreamOpenInputStream);
            InputStream inputStream = inputStreamOpenInputStream;
            try {
                BitmapFactory.decodeStream(inputStream, null, options);
                CloseableKt.closeFinally(inputStream, null);
                if (options.outWidth <= 0) {
                    return null;
                }
                try {
                    if (options.outHeight <= 0) {
                        return null;
                    }
                    int i = 1;
                    while (Math.max(options.outWidth, options.outHeight) / (i * 2) >= maxEdge) {
                        i *= 2;
                    }
                    try {
                        InputStream inputStreamOpenInputStream2 = contentResolver.openInputStream(source);
                        Intrinsics.checkNotNull(inputStreamOpenInputStream2);
                        InputStream inputStream2 = inputStreamOpenInputStream2;
                        try {
                            BitmapFactory.Options options2 = new BitmapFactory.Options();
                            options2.inSampleSize = i;
                            Unit unit = Unit.INSTANCE;
                            Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStream2, null, options2);
                            CloseableKt.closeFinally(inputStream2, null);
                            if (bitmapDecodeStream == null) {
                                return null;
                            }
                            InputStream inputStreamOpenInputStream3 = contentResolver.openInputStream(source);
                            Intrinsics.checkNotNull(inputStreamOpenInputStream3);
                            InputStream inputStream3 = inputStreamOpenInputStream3;
                            try {
                                switch (new ExifInterface(inputStream3).getAttributeInt("Orientation", 1)) {
                                    case 3:
                                        f = 180.0f;
                                        break;
                                    case 6:
                                        f = 90.0f;
                                        break;
                                    case 8:
                                        f = 270.0f;
                                        break;
                                    default:
                                        f = 0.0f;
                                        break;
                                }
                                CloseableKt.closeFinally(inputStream3, null);
                                if (f != 0.0f) {
                                    z = false;
                                }
                                if (z) {
                                    bitmapCreateBitmap = bitmapDecodeStream;
                                } else {
                                    int width = bitmapDecodeStream.getWidth();
                                    int height = bitmapDecodeStream.getHeight();
                                    Matrix matrix = new Matrix();
                                    matrix.postRotate(f);
                                    Unit unit2 = Unit.INSTANCE;
                                    bitmapCreateBitmap = Bitmap.createBitmap(bitmapDecodeStream, 0, 0, width, height, matrix, true);
                                    Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
                                }
                                Bitmap bitmap = bitmapCreateBitmap;
                                File file = new File(context.getFilesDir(), "item-photos");
                                file.mkdirs();
                                File file2 = new File(file, "item-" + UUID.randomUUID() + ".jpg");
                                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                                try {
                                    bitmap.compress(Bitmap.CompressFormat.JPEG, 82, fileOutputStream);
                                    CloseableKt.closeFinally(fileOutputStream, null);
                                    if (bitmap != bitmapDecodeStream) {
                                        bitmapDecodeStream.recycle();
                                    }
                                    bitmap.recycle();
                                    objM8constructorimpl = Result.m8constructorimpl(file2);
                                    obj = null;
                                    if (Result.m14isFailureimpl(objM8constructorimpl)) {
                                        obj2 = obj;
                                    } else {
                                        obj2 = objM8constructorimpl;
                                    }
                                    return (File) obj2;
                                } catch (Throwable th) {
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        CloseableKt.closeFinally(fileOutputStream, th);
                                        throw th2;
                                    }
                                }
                            } catch (Throwable th3) {
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    CloseableKt.closeFinally(inputStream3, th3);
                                    throw th4;
                                }
                            }
                        } catch (Throwable th5) {
                            try {
                                throw th5;
                            } catch (Throwable th6) {
                                CloseableKt.closeFinally(inputStream2, th5);
                                throw th6;
                            }
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        obj = null;
                        Result.Companion companion2 = Result.INSTANCE;
                        objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
                    }
                } catch (Throwable th8) {
                    th = th8;
                }
                obj = null;
                Result.Companion companion3 = Result.INSTANCE;
                objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
                if (Result.m14isFailureimpl(objM8constructorimpl)) {
                    obj2 = obj;
                } else {
                    obj2 = objM8constructorimpl;
                }
                return (File) obj2;
            } catch (Throwable th9) {
                obj = null;
                try {
                    throw th9;
                } catch (Throwable th10) {
                    try {
                        CloseableKt.closeFinally(inputStream, th9);
                        throw th10;
                    } catch (Throwable th11) {
                        th = th11;
                    }
                }
            }
        } catch (Throwable th12) {
            th = th12;
            obj = null;
        }
    }
}
