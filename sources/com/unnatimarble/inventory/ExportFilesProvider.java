package com.unnatimarble.inventory;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.webkit.MimeTypeMap;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ExportFilesProvider.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\u0018\u0000 \u001f2\u00020\u0001:\u0001\u001fB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tH\u0002J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\f\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\r2\u0006\u0010\b\u001a\u00020\tH\u0016JM\u0010\u000f\u001a\u00020\u00102\u0006\u0010\b\u001a\u00020\t2\u0010\u0010\u0011\u001a\f\u0012\u0006\b\u0001\u0012\u00020\r\u0018\u00010\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\r2\u0010\u0010\u0014\u001a\f\u0012\u0006\b\u0001\u0012\u00020\r\u0018\u00010\u00122\b\u0010\u0015\u001a\u0004\u0018\u00010\rH\u0016¢\u0006\u0002\u0010\u0016J\u001c\u0010\u0017\u001a\u0004\u0018\u00010\t2\u0006\u0010\b\u001a\u00020\t2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0016J;\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\b\u001a\u00020\t2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u0013\u001a\u0004\u0018\u00010\r2\u0010\u0010\u0014\u001a\f\u0012\u0006\b\u0001\u0012\u00020\r\u0018\u00010\u0012H\u0016¢\u0006\u0002\u0010\u001cJ1\u0010\u001d\u001a\u00020\u001b2\u0006\u0010\b\u001a\u00020\t2\b\u0010\u0013\u001a\u0004\u0018\u00010\r2\u0010\u0010\u0014\u001a\f\u0012\u0006\b\u0001\u0012\u00020\r\u0018\u00010\u0012H\u0016¢\u0006\u0002\u0010\u001e¨\u0006 "}, d2 = {"Lcom/unnatimarble/inventory/ExportFilesProvider;", "Landroid/content/ContentProvider;", "<init>", "()V", "onCreate", "", "fileFor", "Ljava/io/File;", "uri", "Landroid/net/Uri;", "openFile", "Landroid/os/ParcelFileDescriptor;", "mode", "", "getType", "query", "Landroid/database/Cursor;", "projection", "", "selection", "selectionArgs", "sortOrder", "(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;", "insert", "values", "Landroid/content/ContentValues;", "update", "", "(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I", "delete", "(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I", "Companion", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ExportFilesProvider extends ContentProvider {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    private final File fileFor(Uri uri) throws IOException {
        Context context = getContext();
        if (context != null) {
            File root = new File(context.getFilesDir(), "export-shared").getCanonicalFile();
            String lastPathSegment = uri.getLastPathSegment();
            if (lastPathSegment != null) {
                File file = new File(root, lastPathSegment).getCanonicalFile();
                if (!(Intrinsics.areEqual(file.getParentFile(), root) && file.isFile())) {
                    throw new IllegalArgumentException("Invalid export file".toString());
                }
                Intrinsics.checkNotNull(file);
                return file;
            }
            throw new IllegalArgumentException("Missing export file name");
        }
        throw new IllegalArgumentException("Required value was null.".toString());
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(mode, "mode");
        ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(fileFor(uri), 268435456);
        Intrinsics.checkNotNullExpressionValue(parcelFileDescriptorOpen, "open(...)");
        return parcelFileDescriptorOpen;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        MimeTypeMap singleton = MimeTypeMap.getSingleton();
        String extension = FilesKt.getExtension(fileFor(uri));
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = extension.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String mimeTypeFromExtension = singleton.getMimeTypeFromExtension(lowerCase);
        return mimeTypeFromExtension == null ? "application/octet-stream" : mimeTypeFromExtension;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) throws IOException {
        File file;
        Object objSubstringAfter;
        Intrinsics.checkNotNullParameter(uri, "uri");
        File file2 = fileFor(uri);
        String str = "_size";
        int i = 0;
        String[] columns = projection == null ? new String[]{"_display_name", "_size"} : projection;
        MatrixCursor matrixCursor = new MatrixCursor(columns, 1);
        Object[] objArr = columns;
        Collection arrayList = new ArrayList(objArr.length);
        int length = objArr.length;
        while (i < length) {
            if (Intrinsics.areEqual(objArr[i], str)) {
                file = file2;
                objSubstringAfter = Long.valueOf(file2.length());
            } else {
                file = file2;
                String name = file.getName();
                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                String name2 = file.getName();
                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                objSubstringAfter = StringsKt.substringAfter(name, '_', name2);
            }
            arrayList.add(objSubstringAfter);
            i++;
            file2 = file;
            str = str;
        }
        matrixCursor.addRow((List) arrayList);
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues values) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    /* JADX INFO: compiled from: ExportFilesProvider.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t¨\u0006\n"}, d2 = {"Lcom/unnatimarble/inventory/ExportFilesProvider$Companion;", "", "<init>", "()V", "uriFor", "Landroid/net/Uri;", "context", "Landroid/content/Context;", "file", "Ljava/io/File;", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Uri uriFor(Context context, File file) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(file, "file");
            Uri uriBuild = new Uri.Builder().scheme("content").authority(context.getPackageName() + ".exports").appendPath(file.getName()).build();
            Intrinsics.checkNotNullExpressionValue(uriBuild, "build(...)");
            return uriBuild;
        }
    }
}
