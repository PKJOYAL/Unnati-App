package com.unnatimarble.inventory;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.pdf.PdfDocument;
import android.graphics.pdf.PdfRenderer;
import android.hardware.biometrics.BiometricPrompt;
import android.hardware.fingerprint.FingerprintManager;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.print.PageRange;
import android.print.PrintAttributes;
import android.print.PrintDocumentAdapter;
import android.print.PrintDocumentInfo;
import android.print.PrintManager;
import android.text.TextUtils;
import android.util.Base64;
import android.view.View;
import android.view.Window;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedCallback;
import com.unnatimarble.inventory.backend.Backend;
import com.unnatimarble.inventory.media.Photos;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import java.util.concurrent.Executor;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import kotlin.Deprecated;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.SetsKt;
import kotlin.io.CloseableKt;
import kotlin.io.ConstantsKt;
import kotlin.io.FilesKt;
import kotlin.jdk7.AutoCloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000Ì\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\b&\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b=\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0012\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0007\u0018\u00002\u00020\u0001:\u0002Ð\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010%H\u0014J\b\u0010&\u001a\u00020#H\u0002J\b\u0010'\u001a\u00020#H\u0014J\b\u0010(\u001a\u00020\u0017H\u0002J\b\u0010)\u001a\u00020#H\u0002J\b\u0010*\u001a\u00020#H\u0002J\u0010\u0010+\u001a\u00020#2\u0006\u0010,\u001a\u00020-H\u0014J-\u0010.\u001a\u00020#2\u0006\u0010/\u001a\u00020\u000f2\u000e\u00100\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u0015012\u0006\u00102\u001a\u000203H\u0016¢\u0006\u0002\u00104J\u0015\u00105\u001a\u00020#2\u0006\u00106\u001a\u00020\u0015H\u0000¢\u0006\u0002\b7J\u0010\u00108\u001a\u00020#2\u0006\u00109\u001a\u00020\u0012H\u0002J\u0012\u0010:\u001a\u00020#2\b\u0010;\u001a\u0004\u0018\u00010-H\u0002J\b\u0010<\u001a\u00020#H\u0002J-\u0010=\u001a\u00020#2\u0006\u0010>\u001a\u00020\u00152\u0006\u0010?\u001a\u00020\u00152\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bBJ\b\u0010C\u001a\u00020#H\u0016J\b\u0010D\u001a\u00020#H\u0002J\u0015\u0010E\u001a\u00020#2\u0006\u0010F\u001a\u00020\u0017H\u0000¢\u0006\u0002\bGJ\r\u0010H\u001a\u00020#H\u0000¢\u0006\u0002\bIJ\r\u0010J\u001a\u00020#H\u0000¢\u0006\u0002\bKJ\u0010\u0010L\u001a\u00020#2\u0006\u0010M\u001a\u00020\u0015H\u0002J\u001d\u0010N\u001a\u00020#2\u0006\u0010O\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bPJ\r\u0010Q\u001a\u00020#H\u0000¢\u0006\u0002\bRJ\u0015\u0010S\u001a\u00020#2\u0006\u0010T\u001a\u00020\u000fH\u0000¢\u0006\u0002\bUJ\"\u0010V\u001a\u00020#2\u0006\u0010/\u001a\u00020\u000f2\u0006\u0010W\u001a\u00020\u000f2\b\u0010X\u001a\u0004\u0018\u00010-H\u0015J\u0010\u0010Y\u001a\u00020Z2\u0006\u0010[\u001a\u00020\\H\u0002J\u0015\u0010]\u001a\u00020#2\u0006\u0010^\u001a\u00020\u0015H\u0000¢\u0006\u0002\b_J/\u0010`\u001a\u00020#2\b\u0010^\u001a\u0004\u0018\u00010\u00152\u0006\u0010a\u001a\u00020\u00152\u0006\u0010b\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bcJ\u001d\u0010d\u001a\u00020#2\u0006\u0010e\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bfJ\r\u0010g\u001a\u00020\u0015H\u0000¢\u0006\u0002\bhJ\b\u0010i\u001a\u00020\u0017H\u0002J\u0015\u0010j\u001a\u00020#2\u0006\u0010k\u001a\u00020\u0017H\u0000¢\u0006\u0002\blJ%\u0010m\u001a\u00020#2\u0006\u0010n\u001a\u00020\u00152\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\boJ\u001d\u0010p\u001a\u00020#2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bqJ\u001d\u0010r\u001a\u00020#2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bsJ%\u0010t\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010u\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\bvJ%\u0010w\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010x\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\byJ%\u0010z\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010{\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\b|J%\u0010}\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0006\u0010{\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0002\b~J'\u0010\u007f\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0007\u0010\u0080\u0001\u001a\u00020\u000f2\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0081\u0001J1\u0010\u0082\u0001\u001a\u00020#2\u0006\u0010?\u001a\u00020\u00152\u0007\u0010\u0080\u0001\u001a\u00020\u000f2\u0007\u0010\u0083\u0001\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0084\u0001J1\u0010\u0085\u0001\u001a\u00020#2\u0007\u0010\u0086\u0001\u001a\u00020\u00152\u0006\u0010?\u001a\u00020\u00152\u0007\u0010\u0087\u0001\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0088\u0001J1\u0010\u0089\u0001\u001a\u00020#2\u0007\u0010\u0086\u0001\u001a\u00020\u00152\u0006\u0010?\u001a\u00020\u00152\u0007\u0010\u008a\u0001\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u008b\u0001JK\u0010\u008c\u0001\u001a\u00020#2\u0007\u0010\u0086\u0001\u001a\u00020\u00152\u0006\u0010?\u001a\u00020\u00152\u0007\u0010\u008d\u0001\u001a\u00020\u00152\u0007\u0010\u008e\u0001\u001a\u00020\u00152\u0007\u0010\u008f\u0001\u001a\u00020\u000f2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0090\u0001J1\u0010\u0091\u0001\u001a\u00020#2\u0007\u0010\u0086\u0001\u001a\u00020\u00152\u0007\u0010\u0092\u0001\u001a\u00020\u00152\u0006\u0010x\u001a\u00020\u00152\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0093\u0001J\u0017\u0010\u0094\u0001\u001a\u00020#2\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u0095\u0001J\u0012\u0010\u0096\u0001\u001a\u00020#2\u0007\u0010\u0097\u0001\u001a\u00020\u0015H\u0002J+\u0010\u0098\u0001\u001a\u00020#2\b\u0010\u0099\u0001\u001a\u00030\u009a\u00012\u0007\u0010\u009b\u0001\u001a\u00020\u00152\u0007\u0010\u009c\u0001\u001a\u00020\u0017H\u0000¢\u0006\u0003\b\u009d\u0001J\u0017\u0010\u009e\u0001\u001a\u00020#2\u0006\u0010A\u001a\u00020\u0015H\u0000¢\u0006\u0003\b\u009f\u0001J\t\u0010 \u0001\u001a\u00020#H\u0014J\u0018\u0010¡\u0001\u001a\u00020#2\u0007\u0010¢\u0001\u001a\u00020\u0015H\u0000¢\u0006\u0003\b£\u0001J\u0018\u0010¤\u0001\u001a\u00020#2\u0007\u0010¥\u0001\u001a\u00020\u0015H\u0000¢\u0006\u0003\b¦\u0001J(\u0010§\u0001\u001a\u00020#2\u0007\u0010¥\u0001\u001a\u00020\u00152\u0007\u0010¨\u0001\u001a\u00020\u000f2\u000b\b\u0002\u0010©\u0001\u001a\u0004\u0018\u00010\u0015H\u0002J\u0012\u0010ª\u0001\u001a\u00030«\u00012\u0006\u00106\u001a\u00020\u0015H\u0002J\u0017\u0010¬\u0001\u001a\u0005\u0018\u00010\u00ad\u00012\t\u0010;\u001a\u0005\u0018\u00010®\u0001H\u0002J\u0012\u0010¯\u0001\u001a\u00020\u00152\u0007\u0010°\u0001\u001a\u00020\u0015H\u0002J2\u0010±\u0001\u001a\u00020#2\b\u0010²\u0001\u001a\u00030³\u00012\u0007\u0010´\u0001\u001a\u00020\u00152\u0007\u0010µ\u0001\u001a\u00020\u00152\u000b\b\u0002\u0010©\u0001\u001a\u0004\u0018\u00010\u0015H\u0002J%\u0010¶\u0001\u001a\u00020#2\b\u0010²\u0001\u001a\u00030³\u00012\u0007\u0010´\u0001\u001a\u00020\u00152\u0007\u0010µ\u0001\u001a\u00020\u0015H\u0002J\u001c\u0010·\u0001\u001a\u00020#2\u0007\u0010°\u0001\u001a\u00020\u00152\b\u0010²\u0001\u001a\u00030³\u0001H\u0002J\u0014\u0010¸\u0001\u001a\u00030³\u00012\b\u0010¹\u0001\u001a\u00030«\u0001H\u0002J\u0014\u0010º\u0001\u001a\u00030³\u00012\b\u0010¹\u0001\u001a\u00030«\u0001H\u0002J\u0014\u0010»\u0001\u001a\u00030³\u00012\b\u0010¼\u0001\u001a\u00030\u00ad\u0001H\u0002J\u0013\u0010½\u0001\u001a\u00030¾\u00012\u0007\u0010¿\u0001\u001a\u00020\u0015H\u0002J\u0014\u0010À\u0001\u001a\u00030³\u00012\b\u0010¹\u0001\u001a\u00030«\u0001H\u0002J\u0014\u0010Á\u0001\u001a\u00030³\u00012\b\u0010¹\u0001\u001a\u00030«\u0001H\u0002J\u0014\u0010Â\u0001\u001a\u00030³\u00012\b\u0010Ã\u0001\u001a\u00030³\u0001H\u0002J-\u0010Ä\u0001\u001a\t\u0012\u0004\u0012\u00020\u00150Å\u00012\u0007\u0010Æ\u0001\u001a\u00020\u00152\b\u0010Ç\u0001\u001a\u00030È\u00012\b\u0010É\u0001\u001a\u00030Ê\u0001H\u0002J\u0012\u0010Ë\u0001\u001a\u00020\u00152\u0007\u0010Æ\u0001\u001a\u00020\u0015H\u0002J\u0012\u0010Ì\u0001\u001a\u00020\u00152\u0007\u0010Í\u0001\u001a\u00020\u000fH\u0002J\u001d\u0010Î\u0001\u001a\u0004\u0018\u00010\u00152\u0007\u0010Æ\u0001\u001a\u00020\u00152\u0007\u0010Ï\u0001\u001a\u00020\u0015H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\tR\u0010\u0010\f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u00140\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006Ñ\u0001"}, d2 = {"Lcom/unnatimarble/inventory/MainActivity;", "Landroid/app/Activity;", "<init>", "()V", "webView", "Landroid/webkit/WebView;", "quickLogin", "Lcom/unnatimarble/inventory/QuickLogin;", "getQuickLogin$app", "()Lcom/unnatimarble/inventory/QuickLogin;", "quickLogin$delegate", "Lkotlin/Lazy;", "pendingExport", "Lcom/unnatimarble/inventory/PendingExport;", "pendingItemPhotoLimit", "", "pendingSalesOrderNotifications", "", "Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;", "pendingSalesOrderApprovals", "Lkotlin/Pair;", "", "notificationPermissionRequestInFlight", "", "webPageLoaded", "waitingForInternet", "lastUnconsumedBackAt", "", "networkCallback", "Landroid/net/ConnectivityManager$NetworkCallback;", "networkLossHandler", "Landroid/os/Handler;", "closeForNetworkLoss", "Ljava/lang/Runnable;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "monitorInternetConnection", "onResume", "hasValidatedInternet", "requestLocationPermissionAtStartup", "showInternetRequiredScreen", "onNewIntent", "intent", "Landroid/content/Intent;", "onRequestPermissionsResult", "requestCode", "permissions", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "requestSalesOrderNotification", "json", "requestSalesOrderNotification$app", "postSalesOrderNotification", "notice", "handleSalesOrderApprovalIntent", "source", "dispatchPendingSalesOrderApprovals", "salesOrderApprovalResult", "orderId", "branchId", "success", "message", "salesOrderApprovalResult$app", "onBackPressed", "dispatchBackToWeb", "setProductFormMode", "enabled", "setProductFormMode$app", "openPrivacyPolicy", "openPrivacyPolicy$app", "openAccountDeletion", "openAccountDeletion$app", "openPublicPage", "path", "accountDeletionResult", "deleted", "accountDeletionResult$app", "openSalesOrderAttachmentPicker", "openSalesOrderAttachmentPicker$app", "openItemPhotoPicker", "maxCount", "openItemPhotoPicker$app", "onActivityResult", "resultCode", "data", "copySalesOrderAttachment", "Lcom/unnatimarble/inventory/MainActivity$SalesOrderAttachment;", "uri", "Landroid/net/Uri;", "deleteSalesOrderAttachment", "id", "deleteSalesOrderAttachment$app", "salesOrderAttachmentResult", "name", "mimeType", "salesOrderAttachmentResult$app", "itemPhotosPicked", "photosJson", "itemPhotosPicked$app", "startupStateJson", "startupStateJson$app", "fingerprintAvailable", "authenticateFingerprint", "forSetup", "authenticateFingerprint$app", "quickLoginSetupResult", "method", "quickLoginSetupResult$app", "quickLoginUnlockResult", "quickLoginUnlockResult$app", "adminCodeResult", "adminCodeResult$app", "branchProductsResult", "products", "branchProductsResult$app", "branchStockResult", "payload", "branchStockResult$app", "branchProductCreateResult", "product", "branchProductCreateResult$app", "branchProductUpdateResult", "branchProductUpdateResult$app", "branchProductDeleteResult", "productId", "branchProductDeleteResult$app", "branchProductPhotosResult", "photos", "branchProductPhotosResult$app", "cloudDataLoadResult", "userId", "dataJson", "cloudDataLoadResult$app", "cloudDataChecked", "revisionsJson", "cloudDataChecked$app", "cloudDataSaveResult", "dataKey", "token", "revision", "cloudDataSaveResult$app", "workspaceResult", "operation", "workspaceResult$app", "requirePasswordLogin", "requirePasswordLogin$app", "callJavaScript", "script", "passwordAuthSucceeded", "user", "Lcom/unnatimarble/inventory/backend/Backend$User;", "identifier", "created", "passwordAuthSucceeded$app", "passwordAuthFailed", "passwordAuthFailed$app", "onDestroy", "shareText", "text", "shareText$app", "openExportMenu", "reportJson", "openExportMenu$app", "startExport", "selectedOption", "targetPackage", "parseExportDocument", "Lcom/unnatimarble/inventory/ExportDocument;", "parseBillExportData", "Lcom/unnatimarble/inventory/BillExportData;", "Lorg/json/JSONObject;", "safeExportName", "title", "shareExportFile", "bytes", "", "fileName", "mime", "saveExportFile", "printPdf", "createPdf", "report", "createStyledReportPdf", "createBillPdf", "bill", "billTheme", "Lcom/unnatimarble/inventory/BillTheme;", "templateId", "createXlsx", "createJpeg", "createPdfPreviewJpeg", "pdfBytes", "wrapExportText", "", "value", "paint", "Landroid/graphics/Paint;", "maxWidth", "", "xmlEscape", "excelColumn", "index", "parseExportNumber", "columnName", "SalesOrderAttachment", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MainActivity extends Activity {
    private long lastUnconsumedBackAt;
    private ConnectivityManager.NetworkCallback networkCallback;
    private boolean notificationPermissionRequestInFlight;
    private PendingExport pendingExport;
    private boolean waitingForInternet;
    private boolean webPageLoaded;
    private WebView webView;

    /* JADX INFO: renamed from: quickLogin$delegate, reason: from kotlin metadata */
    private final Lazy quickLogin = LazyKt.lazy(new Function0() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda17
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivity.quickLogin_delegate$lambda$0(this.f$0);
        }
    });
    private int pendingItemPhotoLimit = 3;
    private final List<SalesOrderNotificationDetails> pendingSalesOrderNotifications = new ArrayList();
    private final List<Pair<String, String>> pendingSalesOrderApprovals = new ArrayList();
    private final Handler networkLossHandler = new Handler(Looper.getMainLooper());
    private final Runnable closeForNetworkLoss = new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda18
        @Override // java.lang.Runnable
        public final void run() {
            MainActivity.closeForNetworkLoss$lambda$1(this.f$0);
        }
    };

    static final QuickLogin quickLogin_delegate$lambda$0(MainActivity this$0) {
        return new QuickLogin(this$0);
    }

    public final QuickLogin getQuickLogin$app() {
        return (QuickLogin) this.quickLogin.getValue();
    }

    static final void closeForNetworkLoss$lambda$1(MainActivity this$0) {
        if (this$0.isFinishing() || this$0.hasValidatedInternet()) {
            return;
        }
        this$0.finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(Color.rgb(0, 108, 152));
        getWindow().setNavigationBarColor(Color.rgb(243, 245, 251));
        getWindow().getDecorView().setSystemUiVisibility(16);
        if (!hasValidatedInternet()) {
            this.waitingForInternet = true;
            showInternetRequiredScreen();
            requestLocationPermissionAtStartup();
            return;
        }
        WebView webView = new WebView(this);
        webView.setBackgroundColor(Color.rgb(243, 245, 251));
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        webView.getSettings().setAllowFileAccess(true);
        webView.getSettings().setAllowContentAccess(false);
        webView.setOverScrollMode(2);
        webView.setWebViewClient(new WebViewClient() { // from class: com.unnatimarble.inventory.MainActivity$onCreate$1$1
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                Intrinsics.checkNotNullParameter(view, "view");
                super.onPageFinished(view, url);
                boolean z = false;
                if (url != null && StringsKt.startsWith$default(url, "file:///android_asset/web/index.html", false, 2, (Object) null)) {
                    z = true;
                }
                if (z) {
                    this.this$0.webPageLoaded = true;
                    this.this$0.dispatchPendingSalesOrderApprovals();
                }
            }

            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Intrinsics.checkNotNullParameter(view, "view");
                Intrinsics.checkNotNullParameter(request, "request");
                Uri uri = request.getUrl();
                if (Intrinsics.areEqual(uri.getScheme(), "mailto") || Intrinsics.areEqual(uri.getScheme(), "tel")) {
                    MainActivity mainActivity = this.this$0;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        MainActivity$onCreate$1$1 mainActivity$onCreate$1$1 = this;
                        mainActivity.startActivity(new Intent("android.intent.action.VIEW", uri));
                        Result.m8constructorimpl(Unit.INSTANCE);
                        return true;
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m8constructorimpl(ResultKt.createFailure(th));
                        return true;
                    }
                }
                return false;
            }
        });
        webView.setWebChromeClient(new WebChromeClient());
        webView.addJavascriptInterface(new NativeAuthBridge(this), "AppAuth");
        this.webView = webView;
        WebView webView2 = this.webView;
        WebView webView3 = null;
        if (webView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
            webView2 = null;
        }
        setContentView(webView2);
        WebView webView4 = this.webView;
        if (webView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
        } else {
            webView3 = webView4;
        }
        webView3.loadUrl("file:///android_asset/web/index.html");
        monitorInternetConnection();
        requestLocationPermissionAtStartup();
        handleSalesOrderApprovalIntent(getIntent());
        if (Build.VERSION.SDK_INT >= 33) {
            OnBackInvokedCallback callback = new OnBackInvokedCallback() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda26
                public final void onBackInvoked() {
                    this.f$0.dispatchBackToWeb();
                }
            };
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, callback);
        }
    }

    private final void monitorInternetConnection() {
        ConnectivityManager manager = (ConnectivityManager) getSystemService(ConnectivityManager.class);
        if (manager == null) {
            return;
        }
        ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: com.unnatimarble.inventory.MainActivity$monitorInternetConnection$callback$1
            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLost(Network network) {
                Intrinsics.checkNotNullParameter(network, "network");
                this.this$0.networkLossHandler.removeCallbacks(this.this$0.closeForNetworkLoss);
                this.this$0.networkLossHandler.postDelayed(this.this$0.closeForNetworkLoss, 1500L);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onAvailable(Network network) {
                Intrinsics.checkNotNullParameter(network, "network");
                boolean zHasValidatedInternet = this.this$0.hasValidatedInternet();
                MainActivity mainActivity = this.this$0;
                if (zHasValidatedInternet) {
                    mainActivity.networkLossHandler.removeCallbacks(this.this$0.closeForNetworkLoss);
                } else {
                    mainActivity.networkLossHandler.removeCallbacks(this.this$0.closeForNetworkLoss);
                    this.this$0.networkLossHandler.postDelayed(this.this$0.closeForNetworkLoss, 1500L);
                }
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onCapabilitiesChanged(Network network, NetworkCapabilities capabilities) {
                Intrinsics.checkNotNullParameter(network, "network");
                Intrinsics.checkNotNullParameter(capabilities, "capabilities");
                if (!capabilities.hasCapability(12) || !capabilities.hasCapability(16)) {
                    this.this$0.networkLossHandler.removeCallbacks(this.this$0.closeForNetworkLoss);
                    this.this$0.networkLossHandler.postDelayed(this.this$0.closeForNetworkLoss, 1500L);
                } else {
                    this.this$0.networkLossHandler.removeCallbacks(this.this$0.closeForNetworkLoss);
                }
            }
        };
        try {
            manager.registerDefaultNetworkCallback(networkCallback);
            this.networkCallback = networkCallback;
        } catch (Exception e) {
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (!this.waitingForInternet || !hasValidatedInternet()) {
            return;
        }
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean hasValidatedInternet() {
        Network network;
        NetworkCapabilities capabilities;
        ConnectivityManager manager = (ConnectivityManager) getSystemService(ConnectivityManager.class);
        return (manager == null || (network = manager.getActiveNetwork()) == null || (capabilities = manager.getNetworkCapabilities(network)) == null || !capabilities.hasCapability(12) || !capabilities.hasCapability(16)) ? false : true;
    }

    private final void requestLocationPermissionAtStartup() {
        if (checkSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0) {
            return;
        }
        SharedPreferences prefs = getSharedPreferences("startup_permissions", 0);
        if (prefs.getBoolean("location_prompted", false)) {
            return;
        }
        prefs.edit().putBoolean("location_prompted", true).apply();
        requestPermissions(new String[]{"android.permission.ACCESS_COARSE_LOCATION"}, 5105);
    }

    private static final int showInternetRequiredScreen$dp(MainActivity this$0, int value) {
        return (int) ((value * this$0.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private final void showInternetRequiredScreen() {
        int teal = Color.rgb(0, 108, 152);
        int ink = Color.rgb(0, 61, 87);
        int muted = Color.rgb(83, 104, 115);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setGravity(17);
        root.setPadding(showInternetRequiredScreen$dp(this, 28), showInternetRequiredScreen$dp(this, 24), showInternetRequiredScreen$dp(this, 28), showInternetRequiredScreen$dp(this, 24));
        root.setBackgroundColor(Color.rgb(243, 245, 251));
        TextView textView = new TextView(this);
        textView.setText("Internet connection needed");
        textView.setTextSize(24.0f);
        textView.setTextColor(ink);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView.setGravity(17);
        root.addView(textView, new LinearLayout.LayoutParams(-1, -2));
        TextView textView2 = new TextView(this);
        textView2.setText("Connect to the internet to open Unnati Marble. Then tap Retry.");
        textView2.setTextSize(16.0f);
        textView2.setTextColor(muted);
        textView2.setGravity(17);
        textView2.setPadding(0, showInternetRequiredScreen$dp(this, 12), 0, showInternetRequiredScreen$dp(this, 24));
        root.addView(textView2, new LinearLayout.LayoutParams(-1, -2));
        TextView textView3 = new TextView(this);
        textView3.setText("Retry");
        textView3.setTextSize(16.0f);
        textView3.setTypeface(Typeface.create("sans-serif-medium", 0));
        textView3.setTextColor(-1);
        textView3.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(teal);
        gradientDrawable.setCornerRadius(showInternetRequiredScreen$dp(this, 14));
        textView3.setBackground(gradientDrawable);
        textView3.setClickable(true);
        textView3.setFocusable(true);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.showInternetRequiredScreen$lambda$9$lambda$8(this.f$0, view);
            }
        });
        root.addView(textView3, new LinearLayout.LayoutParams(-1, showInternetRequiredScreen$dp(this, 54)));
        setContentView(root);
    }

    static final void showInternetRequiredScreen$lambda$9$lambda$8(MainActivity this$0, View it) {
        if (!this$0.hasValidatedInternet()) {
            Toast.makeText(this$0, "No internet connection yet. Please connect and retry.", 0).show();
        } else {
            this$0.recreate();
        }
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        Intrinsics.checkNotNullParameter(intent, "intent");
        super.onNewIntent(intent);
        setIntent(intent);
        handleSalesOrderApprovalIntent(intent);
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(grantResults, "grantResults");
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode != 5104) {
            return;
        }
        this.notificationPermissionRequestInFlight = false;
        Iterable notices = CollectionsKt.toList(this.pendingSalesOrderNotifications);
        this.pendingSalesOrderNotifications.clear();
        Integer numFirstOrNull = ArraysKt.firstOrNull(grantResults);
        if (numFirstOrNull == null || numFirstOrNull.intValue() != 0) {
            if (!((Collection) notices).isEmpty()) {
                Toast.makeText(this, "Sales orders are saved. Allow notifications to approve them from the notification bar.", 1).show();
            }
        } else {
            Iterator it = notices.iterator();
            while (it.hasNext()) {
                postSalesOrderNotification((SalesOrderNotificationDetails) it.next());
            }
        }
    }

    public final void requestSalesOrderNotification$app(String json) {
        Object objM8constructorimpl;
        Intrinsics.checkNotNullParameter(json, "json");
        try {
            Result.Companion companion = Result.INSTANCE;
            MainActivity mainActivity = this;
            JSONObject jSONObject = new JSONObject(json);
            String strOptString = jSONObject.optString("orderId");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            String strTake = StringsKt.take(strOptString, 120);
            String strOptString2 = jSONObject.optString("branchId");
            Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
            String strOptString3 = jSONObject.optString("orderNumber");
            Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
            String strTake2 = StringsKt.take(strOptString3, 60);
            String strOptString4 = jSONObject.optString("customerName");
            Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
            objM8constructorimpl = Result.m8constructorimpl(new SalesOrderNotificationDetails(strTake, strOptString2, strTake2, StringsKt.take(strOptString4, 100), jSONObject.optDouble("total", 0.0d)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m14isFailureimpl(objM8constructorimpl)) {
            objM8constructorimpl = null;
        }
        SalesOrderNotificationDetails salesOrderNotificationDetails = (SalesOrderNotificationDetails) objM8constructorimpl;
        if (salesOrderNotificationDetails != null) {
            boolean z = false;
            if (!StringsKt.isBlank(salesOrderNotificationDetails.getOrderId()) && SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(salesOrderNotificationDetails.getBranchId())) {
                if (Math.abs(salesOrderNotificationDetails.getTotal()) <= Double.MAX_VALUE) {
                    z = true;
                }
            }
            final SalesOrderNotificationDetails notice = z ? salesOrderNotificationDetails : null;
            if (notice != null) {
                runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda6
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.requestSalesOrderNotification$lambda$12(this.f$0, notice);
                    }
                });
            }
        }
    }

    static final void requestSalesOrderNotification$lambda$12(MainActivity this$0, SalesOrderNotificationDetails $notice) {
        if (Build.VERSION.SDK_INT >= 33 && this$0.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            this$0.pendingSalesOrderNotifications.add($notice);
            if (!this$0.notificationPermissionRequestInFlight) {
                this$0.notificationPermissionRequestInFlight = true;
                this$0.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 5104);
                return;
            }
            return;
        }
        this$0.postSalesOrderNotification($notice);
    }

    private final void postSalesOrderNotification(SalesOrderNotificationDetails notice) {
        if (!SalesOrderNotifications.INSTANCE.canNotify(this)) {
            Toast.makeText(this, "Sales order saved. Turn on notifications to approve it from the notification bar.", 1).show();
        } else {
            SalesOrderNotifications.INSTANCE.show(this, notice.getOrderId(), notice.getBranchId(), notice.getOrderNumber(), notice.getCustomerName(), notice.getTotal());
        }
    }

    private final void handleSalesOrderApprovalIntent(Intent source) {
        if (Intrinsics.areEqual(source != null ? source.getAction() : null, SalesOrderNotifications.ACTION_APPROVE)) {
            String orderId = source.getStringExtra(SalesOrderNotifications.EXTRA_ORDER_ID);
            if (orderId == null) {
                orderId = "";
            }
            String stringExtra = source.getStringExtra(SalesOrderNotifications.EXTRA_BRANCH_ID);
            String branchId = stringExtra != null ? stringExtra : "";
            source.setAction(null);
            source.removeExtra(SalesOrderNotifications.EXTRA_ORDER_ID);
            source.removeExtra(SalesOrderNotifications.EXTRA_BRANCH_ID);
            setIntent(source);
            if (StringsKt.isBlank(orderId) || !SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId)) {
                return;
            }
            if (!this.pendingSalesOrderApprovals.contains(TuplesKt.to(orderId, branchId))) {
                this.pendingSalesOrderApprovals.add(TuplesKt.to(orderId, branchId));
            }
            dispatchPendingSalesOrderApprovals();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dispatchPendingSalesOrderApprovals() {
        if (!this.webPageLoaded || this.webView == null || this.pendingSalesOrderApprovals.isEmpty()) {
            return;
        }
        Iterable<Pair> pending = CollectionsKt.toList(this.pendingSalesOrderApprovals);
        this.pendingSalesOrderApprovals.clear();
        for (Pair pair : pending) {
            String str = (String) pair.component1();
            String str2 = (String) pair.component2();
            callJavaScript("if(typeof window.approveSalesOrderFromNotification==='function')window.approveSalesOrderFromNotification(" + JSONObject.quote(str) + "," + JSONObject.quote(str2) + ");else window.AppAuth?.salesOrderApprovalResult?.(" + JSONObject.quote(str) + "," + JSONObject.quote(str2) + ",false,'Could not open the order. Reopen the app and try again.')");
        }
    }

    public final void salesOrderApprovalResult$app(final String orderId, final String branchId, final boolean success, final String message) {
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(message, "message");
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.salesOrderApprovalResult$lambda$14(success, this, branchId, orderId, message);
            }
        });
    }

    static final void salesOrderApprovalResult$lambda$14(boolean $success, MainActivity this$0, String $branchId, String $orderId, String $message) {
        if ($success) {
            SalesOrderNotifications.INSTANCE.cancel(this$0, $branchId, $orderId);
        }
        Toast.makeText(this$0, StringsKt.take($message, 180), 1).show();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        dispatchBackToWeb();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dispatchBackToWeb() {
        if (this.webView == null) {
            return;
        }
        WebView webView = this.webView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
            webView = null;
        }
        webView.post(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.dispatchBackToWeb$lambda$16(this.f$0);
            }
        });
    }

    static final void dispatchBackToWeb$lambda$16(final MainActivity this$0) {
        WebView webView = this$0.webView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
            webView = null;
        }
        webView.evaluateJavascript("window.handleAppBack?.()", new ValueCallback() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda12
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                MainActivity.dispatchBackToWeb$lambda$16$lambda$15(this.f$0, (String) obj);
            }
        });
    }

    static final void dispatchBackToWeb$lambda$16$lambda$15(MainActivity this$0, String result) {
        if (Intrinsics.areEqual(result, "false")) {
            long now = SystemClock.elapsedRealtime();
            if (now - this$0.lastUnconsumedBackAt <= 2000) {
                this$0.finish();
                return;
            } else {
                this$0.lastUnconsumedBackAt = now;
                Toast.makeText(this$0, "Press back again to exit", 0).show();
                return;
            }
        }
        this$0.lastUnconsumedBackAt = 0L;
    }

    public final void setProductFormMode$app(final boolean enabled) {
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.setProductFormMode$lambda$17(enabled, this);
            }
        });
    }

    static final void setProductFormMode$lambda$17(boolean $enabled, MainActivity this$0) {
        if ($enabled) {
            this$0.getWindow().setStatusBarColor(Color.rgb(243, 245, 251));
            this$0.getWindow().setNavigationBarColor(Color.rgb(243, 245, 251));
            this$0.getWindow().getDecorView().setSystemUiVisibility(8208);
        } else {
            this$0.getWindow().setStatusBarColor(Color.rgb(0, 108, 152));
            this$0.getWindow().setNavigationBarColor(Color.rgb(243, 245, 251));
            this$0.getWindow().getDecorView().setSystemUiVisibility(16);
        }
    }

    public final void openPrivacyPolicy$app() {
        callJavaScript("window.openInAppPrivacyPolicy?.()");
    }

    public final void openAccountDeletion$app() {
        openPublicPage("delete-account");
    }

    private final void openPublicPage(String path) {
        final String page = "privacy";
        if (!Intrinsics.areEqual(path, "privacy")) {
            page = "delete-account";
            if (!Intrinsics.areEqual(path, "delete-account")) {
                return;
            }
        }
        String string = getString(R.string.appmama_backend_url);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        final String baseUrl = StringsKt.trimEnd(StringsKt.trim((CharSequence) string).toString(), '/');
        if (!StringsKt.startsWith$default(baseUrl, "https://", false, 2, (Object) null)) {
            Toast.makeText(this, "This page isn't available right now.", 1).show();
        } else {
            runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.openPublicPage$lambda$18(this.f$0, baseUrl, page);
                }
            });
        }
    }

    static final void openPublicPage$lambda$18(MainActivity this$0, String $baseUrl, String $page) {
        try {
            this$0.startActivity(new Intent("android.intent.action.VIEW", Uri.parse($baseUrl + "/" + $page)));
        } catch (Throwable th) {
            Toast.makeText(this$0, "No browser is available to open this page.", 1).show();
        }
    }

    public final void accountDeletionResult$app(boolean deleted, String message) {
        String script;
        Intrinsics.checkNotNullParameter(message, "message");
        if (deleted) {
            getQuickLogin$app().clear();
            FilesKt.deleteRecursively(new File(getFilesDir(), "sales-order-attachments"));
            FilesKt.deleteRecursively(new File(getFilesDir(), "export-shared"));
        }
        if (deleted) {
            script = "window.localStorage.clear();window.onAccountDeletionResult?.(true,\"\")";
        } else {
            script = "window.onAccountDeletionResult?.(false," + JSONObject.quote(message) + ")";
        }
        callJavaScript(script);
    }

    public final void openSalesOrderAttachmentPicker$app() {
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.openSalesOrderAttachmentPicker$lambda$20(this.f$0);
            }
        });
    }

    static final void openSalesOrderAttachmentPicker$lambda$20(MainActivity this$0) {
        Intent picker = new Intent("android.intent.action.OPEN_DOCUMENT");
        picker.addCategory("android.intent.category.OPENABLE");
        picker.setType("*/*");
        picker.addFlags(1);
        try {
            this$0.startActivityForResult(picker, 5101);
        } catch (Throwable th) {
            this$0.salesOrderAttachmentResult$app(null, "", "", "The file picker isn't available on this phone.");
        }
    }

    public final void openItemPhotoPicker$app(final int maxCount) {
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.openItemPhotoPicker$lambda$21(this.f$0, maxCount);
            }
        });
    }

    static final void openItemPhotoPicker$lambda$21(MainActivity this$0, int $maxCount) {
        this$0.pendingItemPhotoLimit = RangesKt.coerceIn($maxCount, 1, 3);
        try {
            Photos.INSTANCE.pick(this$0, 5103, this$0.pendingItemPhotoLimit);
        } catch (Throwable th) {
            this$0.itemPhotosPicked$app("[]", "The photo picker isn't available on this phone.");
        }
    }

    @Override // android.app.Activity
    @Deprecated(message = "Framework file picker result for this dependency-free app")
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        final Uri uri;
        Uri data2;
        ClipData clipData;
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == 5102) {
            final PendingExport export = this.pendingExport;
            this.pendingExport = null;
            if (resultCode != -1 || export == null) {
                return;
            }
            final Uri uri2 = data != null ? data.getData() : null;
            if (uri2 == null) {
                Toast.makeText(this, "Couldn't save the file. Try again.", 1).show();
                return;
            } else {
                new Thread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.onActivityResult$lambda$25(this.f$0, uri2, export);
                    }
                }).start();
                return;
            }
        }
        if (requestCode == 5103) {
            if (resultCode != -1) {
                return;
            }
            List selectedUris = new ArrayList();
            if (data != null && (clipData = data.getClipData()) != null) {
                int iMin = Math.min(clipData.getItemCount(), this.pendingItemPhotoLimit);
                for (int i = 0; i < iMin; i++) {
                    Uri uri3 = clipData.getItemAt(i).getUri();
                    Intrinsics.checkNotNullExpressionValue(uri3, "getUri(...)");
                    selectedUris.add(uri3);
                }
            }
            if (selectedUris.isEmpty() && data != null && (data2 = data.getData()) != null) {
                selectedUris.add(data2);
            }
            final List uris = CollectionsKt.take(CollectionsKt.distinct(selectedUris), this.pendingItemPhotoLimit);
            if (uris.isEmpty()) {
                itemPhotosPicked$app("[]", "Choose a PNG or JPG photo.");
                return;
            } else {
                new Thread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.onActivityResult$lambda$33(uris, this);
                    }
                }).start();
                return;
            }
        }
        if (requestCode != 5101 || resultCode != -1) {
            return;
        }
        if (data == null || (uri = data.getData()) == null) {
            salesOrderAttachmentResult$app(null, "", "", "Couldn't read that file. Try again.");
        } else {
            new Thread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.onActivityResult$lambda$39(this.f$0, uri);
                }
            }).start();
        }
    }

    static final void onActivityResult$lambda$25(final MainActivity this$0, Uri $uri, final PendingExport $export) {
        final Object result;
        try {
            Result.Companion companion = Result.INSTANCE;
            OutputStream outputStreamOpenOutputStream = this$0.getContentResolver().openOutputStream($uri, "wt");
            if (outputStreamOpenOutputStream != null) {
                OutputStream outputStream = outputStreamOpenOutputStream;
                try {
                    outputStream.write($export.getBytes());
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(outputStream, null);
                    result = Result.m8constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(outputStream, th);
                        throw th2;
                    }
                }
            } else {
                throw new IOException("Couldn't open the selected folder.");
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            result = Result.m8constructorimpl(ResultKt.createFailure(th3));
        }
        this$0.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onActivityResult$lambda$25$lambda$24(this.f$0, result, $export);
            }
        });
    }

    static final void onActivityResult$lambda$25$lambda$24(MainActivity this$0, Object $result, PendingExport $export) {
        String message;
        MainActivity mainActivity = this$0;
        if (Result.m15isSuccessimpl($result)) {
            message = "Saved " + $export.getFileName();
        } else {
            Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl($result);
            if (thM11exceptionOrNullimpl == null || (message = thM11exceptionOrNullimpl.getMessage()) == null) {
                message = "Couldn't save this file.";
            }
        }
        Toast.makeText(mainActivity, message, 1).show();
    }

    /* JADX WARN: Code duplicated, block: B:108:0x0135 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x0159 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:112:0x000e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:63:0x0106 A[Catch: all -> 0x0130, TRY_LEAVE, TryCatch #1 {all -> 0x0130, blocks: (B:61:0x00f9, B:63:0x0106, B:66:0x0128, B:67:0x012f), top: B:92:0x00f9, outer: #4 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x0128 A[Catch: all -> 0x0130, TRY_ENTER, TryCatch #1 {all -> 0x0130, blocks: (B:61:0x00f9, B:63:0x0106, B:66:0x0128, B:67:0x012f), top: B:92:0x00f9, outer: #4 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x00f9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    static final void onActivityResult$lambda$33(List $uris, final MainActivity this$0) {
        final String message;
        Object result;
        String str;
        File fileKeep$default;
        byte[] bytes;
        String strTake;
        final JSONArray photos = new JSONArray();
        Iterator it = $uris.iterator();
        int failed = 0;
        while (it.hasNext()) {
            Uri uri = (Uri) it.next();
            try {
                Result.Companion companion = Result.INSTANCE;
                Cursor cursorQuery = this$0.getContentResolver().query(uri, new String[]{"_size"}, null, null, null);
                long j = -1;
                if (cursorQuery != null) {
                    Cursor cursor = cursorQuery;
                    try {
                        Cursor cursor2 = cursor;
                        if (cursor2.moveToFirst() && !cursor2.isNull(0)) {
                            j = cursor2.getLong(0);
                        }
                        CloseableKt.closeFinally(cursor, null);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(cursor, th);
                            throw th2;
                        }
                    }
                }
                if (j > 2097152) {
                    throw new IOException("Each item photo must be 2 MB or smaller.");
                }
                String type = this$0.getContentResolver().getType(uri);
                if (type != null && !SetsKt.setOf((Object[]) new String[]{"image/jpeg", "image/jpg", "image/png"}).contains(type)) {
                    throw new IOException("Choose a PNG or JPG photo.");
                }
                Cursor cursorQuery2 = this$0.getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
                if (cursorQuery2 != null) {
                    Cursor cursor3 = cursorQuery2;
                    try {
                        Cursor cursor4 = cursor3;
                        String string = cursor4.moveToFirst() ? cursor4.getString(0) : null;
                        CloseableKt.closeFinally(cursor3, null);
                        if (string == null || (strTake = StringsKt.take(string, 120)) == null) {
                            str = "Item photo";
                        } else {
                            str = StringsKt.isBlank(strTake) ? null : strTake;
                            if (str == null) {
                                str = "Item photo";
                            }
                        }
                        try {
                            fileKeep$default = Photos.keep$default(Photos.INSTANCE, this$0, uri, 0, 4, null);
                            if (fileKeep$default != null) {
                                throw new IOException("Couldn't read that photo.");
                            }
                            try {
                                bytes = FilesKt.readBytes(fileKeep$default);
                                if (bytes.length <= 350000) {
                                    throw new IOException("That photo is too detailed. Choose a smaller image.");
                                }
                                JSONArray jSONArrayPut = photos.put(new JSONObject().put("name", str).put("data", Base64.encodeToString(bytes, 2)));
                                fileKeep$default.delete();
                                result = Result.m8constructorimpl(jSONArrayPut);
                            } catch (Throwable th3) {
                                fileKeep$default.delete();
                                throw th3;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            Result.Companion companion2 = Result.INSTANCE;
                            result = Result.m8constructorimpl(ResultKt.createFailure(th));
                        }
                    } catch (Throwable th5) {
                        try {
                            throw th5;
                        } catch (Throwable th6) {
                            CloseableKt.closeFinally(cursor3, th5);
                            throw th6;
                        }
                    }
                } else {
                    str = "Item photo";
                    fileKeep$default = Photos.keep$default(Photos.INSTANCE, this$0, uri, 0, 4, null);
                    if (fileKeep$default != null) {
                        throw new IOException("Couldn't read that photo.");
                    }
                    bytes = FilesKt.readBytes(fileKeep$default);
                    if (bytes.length <= 350000) {
                        throw new IOException("That photo is too detailed. Choose a smaller image.");
                    }
                    JSONArray jSONArrayPut2 = photos.put(new JSONObject().put("name", str).put("data", Base64.encodeToString(bytes, 2)));
                    fileKeep$default.delete();
                    result = Result.m8constructorimpl(jSONArrayPut2);
                }
                if (Result.m14isFailureimpl(result)) {
                    failed++;
                }
            } catch (Throwable th7) {
                th = th7;
                Result.Companion companion3 = Result.INSTANCE;
                result = Result.m8constructorimpl(ResultKt.createFailure(th));
                if (Result.m14isFailureimpl(result)) {
                    failed++;
                }
            }
        }
        if (photos.length() == 0) {
            message = "Couldn't add those photos. Choose PNG or JPG images up to 2 MB each.";
        } else {
            message = failed > 0 ? "Some photos couldn't be added. Choose PNG or JPG images up to 2 MB each." : "";
        }
        this$0.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onActivityResult$lambda$33$lambda$32(this.f$0, photos, message);
            }
        });
    }

    static final void onActivityResult$lambda$33$lambda$32(MainActivity this$0, JSONArray $photos, String $message) {
        String string = $photos.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        this$0.itemPhotosPicked$app(string, $message);
    }

    static final void onActivityResult$lambda$39(final MainActivity this$0, Uri $uri) {
        final Object result;
        try {
            Result.Companion companion = Result.INSTANCE;
            result = Result.m8constructorimpl(this$0.copySalesOrderAttachment($uri));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            result = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
        this$0.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.onActivityResult$lambda$39$lambda$38(result, this$0);
            }
        });
    }

    static final void onActivityResult$lambda$39$lambda$38(Object $result, MainActivity this$0) {
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl($result);
        if (thM11exceptionOrNullimpl == null) {
            SalesOrderAttachment salesOrderAttachment = (SalesOrderAttachment) $result;
            this$0.salesOrderAttachmentResult$app(salesOrderAttachment.getId(), salesOrderAttachment.getName(), salesOrderAttachment.getMimeType(), "");
        } else {
            String message = thM11exceptionOrNullimpl.getMessage();
            if (message == null) {
                message = "Couldn't add that file. Try another one.";
            }
            this$0.salesOrderAttachmentResult$app(null, "", "", message);
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0054  */
    private final SalesOrderAttachment copySalesOrderAttachment(Uri uri) throws Throwable {
        String strTake;
        File file;
        Throwable th;
        Throwable th2;
        ContentResolver resolver = getContentResolver();
        Cursor cursorQuery = resolver.query(uri, new String[]{"_display_name"}, null, null, null);
        if (cursorQuery != null) {
            Cursor cursor = cursorQuery;
            try {
                Cursor cursor2 = cursor;
                String string = cursor2.moveToFirst() ? cursor2.getString(0) : null;
                CloseableKt.closeFinally(cursor, null);
                if (string == null || (strTake = StringsKt.take(string, 120)) == null) {
                    strTake = "Attachment";
                } else {
                    if (StringsKt.isBlank(strTake)) {
                        strTake = null;
                    }
                    if (strTake == null) {
                        strTake = "Attachment";
                    }
                }
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(cursor, th3);
                    throw th4;
                }
            }
        } else {
            strTake = "Attachment";
        }
        String displayName = strTake;
        File file2 = new File(getFilesDir(), "sales-order-attachments");
        file2.mkdirs();
        String id = UUID.randomUUID().toString();
        Intrinsics.checkNotNullExpressionValue(id, "toString(...)");
        File file3 = new File(file2, id);
        try {
            InputStream input = resolver.openInputStream(uri);
            try {
                if (input == null) {
                    throw new IOException("Couldn't open that file.");
                }
                InputStream inputStream = input;
                try {
                    try {
                        InputStream inputStream2 = inputStream;
                        FileOutputStream fileOutputStream = new FileOutputStream(file3);
                        try {
                            FileOutputStream fileOutputStream2 = fileOutputStream;
                            byte[] bArr = new byte[ConstantsKt.DEFAULT_BUFFER_SIZE];
                            long j = 0;
                            while (true) {
                                int i = inputStream2.read(bArr);
                                if (i < 0) {
                                    Unit unit = Unit.INSTANCE;
                                    CloseableKt.closeFinally(fileOutputStream, null);
                                    Unit unit2 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(inputStream, null);
                                    String type = resolver.getType(uri);
                                    if (type == null) {
                                        type = "application/octet-stream";
                                    }
                                    return new SalesOrderAttachment(id, displayName, type);
                                }
                                file = file3;
                                j += (long) i;
                                if (j > 10485760) {
                                    throw new IOException("Each attachment must be 10 MB or smaller.");
                                }
                                try {
                                    fileOutputStream2.write(bArr, 0, i);
                                    file3 = file;
                                } catch (Throwable th5) {
                                    th2 = th5;
                                    try {
                                        throw th2;
                                    } catch (Throwable th6) {
                                        CloseableKt.closeFinally(fileOutputStream, th2);
                                        throw th6;
                                    }
                                }
                            }
                        } catch (Throwable th7) {
                            file = file3;
                            th2 = th7;
                        }
                    } catch (Throwable th8) {
                        th = th8;
                        try {
                            throw th;
                        } catch (Throwable th9) {
                            CloseableKt.closeFinally(inputStream, th);
                            throw th9;
                        }
                    }
                } catch (Throwable th10) {
                    file = file3;
                    th = th10;
                    throw th;
                }
            } catch (Throwable th11) {
                error = th11;
                file.delete();
                throw error;
            }
        } catch (Throwable th12) {
            error = th12;
            file = file3;
        }
    }

    public final void deleteSalesOrderAttachment$app(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        if (new Regex("^[A-Za-z0-9-]{1,80}$").matches(id)) {
            new File(new File(getFilesDir(), "sales-order-attachments"), id).delete();
        }
    }

    public final void salesOrderAttachmentResult$app(String id, String name, String mimeType, String message) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        Intrinsics.checkNotNullParameter(message, "message");
        String payload = new JSONObject().put("id", id == null ? "" : id).put("name", name).put("mimeType", mimeType).toString();
        Intrinsics.checkNotNullExpressionValue(payload, "toString(...)");
        callJavaScript("window.onSalesOrderAttachmentResult?.(" + JSONObject.quote(payload) + "," + JSONObject.quote(message) + ")");
    }

    public final void itemPhotosPicked$app(String photosJson, String message) {
        Intrinsics.checkNotNullParameter(photosJson, "photosJson");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onItemPhotosPicked?.(" + JSONObject.quote(photosJson) + "," + JSONObject.quote(message) + ")");
    }

    public final String startupStateJson$app() throws JSONException {
        Backend backend = Backend.INSTANCE.get(this);
        boolean signedIn = backend.isSignedIn();
        Backend.User user = signedIn ? backend.getUser() : null;
        JSONObject jSONObjectPut = new JSONObject().put("signed_in", signedIn).put("user_id", user != null ? user.getId() : 0L).put("quick_method", signedIn ? getQuickLogin$app().getMethod() : "").put("quick_setup_offered", getQuickLogin$app().getSetupOffered()).put("role", signedIn ? getQuickLogin$app().getRole() : "").put("fingerprint_available", fingerprintAvailable());
        String name = user != null ? user.getName() : null;
        if (name == null) {
            name = "";
        }
        JSONObject jSONObjectPut2 = jSONObjectPut.put("name", name);
        String email = user != null ? user.getEmail() : null;
        String string = jSONObjectPut2.put("email", email != null ? email : "").toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private final boolean fingerprintAvailable() {
        FingerprintManager manager;
        return Build.VERSION.SDK_INT >= 28 && (manager = (FingerprintManager) getSystemService(FingerprintManager.class)) != null && manager.isHardwareDetected() && manager.hasEnrolledFingerprints();
    }

    public final void authenticateFingerprint$app(final boolean forSetup) {
        if (Build.VERSION.SDK_INT < 28) {
            if (forSetup) {
                quickLoginSetupResult$app(QuickLogin.METHOD_FINGERPRINT, false, "Fingerprint unlock needs Android 9 or newer. Set a passcode instead.");
                return;
            } else {
                quickLoginUnlockResult$app(false, "Fingerprint unlock needs Android 9 or newer. Set a passcode instead.");
                return;
            }
        }
        try {
            Executor executor = getMainExecutor();
            BiometricPrompt prompt = new BiometricPrompt.Builder(this).setTitle(forSetup ? "Set up fingerprint" : "Unlock with fingerprint").setSubtitle("Use a fingerprint saved on this phone").setNegativeButton(forSetup ? "Cancel" : "Use account password", executor, new DialogInterface.OnClickListener() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda7
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.authenticateFingerprint$lambda$45(forSetup, this, dialogInterface, i);
                }
            }).build();
            Intrinsics.checkNotNullExpressionValue(prompt, "build(...)");
            prompt.authenticate(new CancellationSignal(), executor, new BiometricPrompt.AuthenticationCallback() { // from class: com.unnatimarble.inventory.MainActivity$authenticateFingerprint$1
                public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult result) {
                    Intrinsics.checkNotNullParameter(result, "result");
                    boolean z = forSetup;
                    MainActivity mainActivity = this;
                    if (!z) {
                        mainActivity.quickLoginUnlockResult$app(true, "");
                    } else {
                        mainActivity.getQuickLogin$app().saveFingerprint();
                        this.quickLoginSetupResult$app(QuickLogin.METHOD_FINGERPRINT, true, "Fingerprint login is ready.");
                    }
                }

                public void onAuthenticationFailed() {
                    if (!forSetup) {
                        this.quickLoginUnlockResult$app(false, "Fingerprint not recognized. Try again.");
                    }
                }

                public void onAuthenticationError(int errorCode, CharSequence errString) {
                    String message;
                    Intrinsics.checkNotNullParameter(errString, "errString");
                    switch (errorCode) {
                        case 1:
                            message = "Fingerprint is temporarily unavailable. Try again or use a passcode.";
                            break;
                        case 11:
                            message = "Add a fingerprint in phone settings, or use a passcode.";
                            break;
                        case 12:
                            message = "This phone has no fingerprint sensor. Use a passcode instead.";
                            break;
                        default:
                            message = !StringsKt.isBlank(errString) ? errString.toString() : "Fingerprint could not be verified. Try again.";
                            break;
                    }
                    boolean z = forSetup;
                    MainActivity mainActivity = this;
                    if (z) {
                        mainActivity.quickLoginSetupResult$app(QuickLogin.METHOD_FINGERPRINT, false, message);
                    } else {
                        mainActivity.quickLoginUnlockResult$app(false, message);
                    }
                }
            });
        } catch (Throwable th) {
            if (forSetup) {
                quickLoginSetupResult$app(QuickLogin.METHOD_FINGERPRINT, false, "Fingerprint isn't available right now. Set a passcode instead.");
            } else {
                quickLoginUnlockResult$app(false, "Fingerprint isn't available right now. Set a passcode instead.");
            }
        }
    }

    static final void authenticateFingerprint$lambda$45(boolean $forSetup, MainActivity this$0, DialogInterface dialogInterface, int i) {
        if ($forSetup) {
            this$0.quickLoginSetupResult$app(QuickLogin.METHOD_FINGERPRINT, false, "Fingerprint setup cancelled.");
        } else {
            this$0.requirePasswordLogin$app("Log in with your account password to continue.");
        }
    }

    public final void quickLoginSetupResult$app(String method, boolean success, String message) {
        Intrinsics.checkNotNullParameter(method, "method");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onQuickLoginSetupResult?.(" + JSONObject.quote(method) + "," + success + "," + JSONObject.quote(message) + ")");
    }

    public final void quickLoginUnlockResult$app(boolean success, String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onQuickUnlockResult?.(" + success + "," + JSONObject.quote(message) + ")");
    }

    public final void adminCodeResult$app(boolean success, String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onAdminCodeResult?.(" + success + "," + JSONObject.quote(message) + ")");
    }

    public final void branchProductsResult$app(String branchId, String products, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(products, "products");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchProductsResult?.(" + JSONObject.quote(branchId) + "," + JSONObject.quote(products) + "," + JSONObject.quote(message) + ")");
    }

    public final void branchStockResult$app(String branchId, String payload, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(payload, "payload");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchStockResult?.(" + JSONObject.quote(branchId) + "," + JSONObject.quote(payload) + "," + JSONObject.quote(message) + ")");
    }

    public final void branchProductCreateResult$app(String branchId, String product, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(product, "product");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchProductCreateResult?.(" + JSONObject.quote(branchId) + "," + JSONObject.quote(product) + "," + JSONObject.quote(message) + ")");
    }

    public final void branchProductUpdateResult$app(String branchId, String product, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(product, "product");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchProductUpdateResult?.(" + JSONObject.quote(branchId) + "," + JSONObject.quote(product) + "," + JSONObject.quote(message) + ")");
    }

    public final void branchProductDeleteResult$app(String branchId, int productId, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchProductDeleteResult?.(" + JSONObject.quote(branchId) + "," + productId + "," + JSONObject.quote(message) + ")");
    }

    public final void branchProductPhotosResult$app(String branchId, int productId, String photos, String message) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(photos, "photos");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onBranchProductPhotosResult?.(" + JSONObject.quote(branchId) + "," + productId + "," + JSONObject.quote(photos) + "," + JSONObject.quote(message) + ")");
    }

    public final void cloudDataLoadResult$app(String userId, String branchId, String dataJson, String message) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(dataJson, "dataJson");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onCloudDataLoaded?.(" + JSONObject.quote(userId) + "," + JSONObject.quote(branchId) + "," + JSONObject.quote(dataJson) + "," + JSONObject.quote(message) + ")");
    }

    public final void cloudDataChecked$app(String userId, String branchId, String revisionsJson, String message) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(revisionsJson, "revisionsJson");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onCloudDataChecked?.(" + JSONObject.quote(userId) + "," + JSONObject.quote(branchId) + "," + JSONObject.quote(revisionsJson) + "," + JSONObject.quote(message) + ")");
    }

    public final void cloudDataSaveResult$app(String userId, String branchId, String dataKey, String token, int revision, boolean success, String message) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(dataKey, "dataKey");
        Intrinsics.checkNotNullParameter(token, "token");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onCloudDataSaveResult?.(" + JSONObject.quote(userId) + "," + JSONObject.quote(branchId) + "," + JSONObject.quote(dataKey) + "," + JSONObject.quote(token) + "," + revision + "," + success + "," + JSONObject.quote(message) + ")");
    }

    public final void workspaceResult$app(String userId, String operation, String payload, String message) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(operation, "operation");
        Intrinsics.checkNotNullParameter(payload, "payload");
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onWorkspaceResult?.(" + JSONObject.quote(userId) + "," + JSONObject.quote(operation) + "," + JSONObject.quote(payload) + "," + JSONObject.quote(message) + ")");
    }

    public final void requirePasswordLogin$app(String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        getQuickLogin$app().clear();
        Backend.signOut$default(Backend.INSTANCE.get(this), null, 1, null);
        callJavaScript("window.onAccountPasswordRequired?.(" + JSONObject.quote(message) + ")");
    }

    private final void callJavaScript(final String script) {
        if (this.webView == null) {
            return;
        }
        WebView webView = this.webView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
            webView = null;
        }
        webView.post(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.callJavaScript$lambda$46(this.f$0, script);
            }
        });
    }

    static final void callJavaScript$lambda$46(MainActivity this$0, String $script) {
        WebView webView = this$0.webView;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("webView");
            webView = null;
        }
        webView.evaluateJavascript($script, null);
    }

    public final void passwordAuthSucceeded$app(Backend.User user, String identifier, boolean created) {
        Intrinsics.checkNotNullParameter(user, "user");
        Intrinsics.checkNotNullParameter(identifier, "identifier");
        String name = user.getName();
        if (name == null) {
            name = "";
        }
        String name2 = JSONObject.quote(name);
        String email = user.getEmail();
        String email2 = JSONObject.quote(email != null ? email : "");
        String loginId = JSONObject.quote(identifier);
        String callback = created ? "window.onAccountCreated?.(" + name2 + ", " + email2 + ", " + loginId + ")" : "window.onPasswordAuthResult?.(" + name2 + ", " + email2 + ", " + user.getId() + ")";
        callJavaScript(callback);
    }

    public final void passwordAuthFailed$app(String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        callJavaScript("window.onPasswordAuthError?.(" + JSONObject.quote(message) + ")");
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        Object objM8constructorimpl;
        Unit unit;
        this.networkLossHandler.removeCallbacks(this.closeForNetworkLoss);
        ConnectivityManager.NetworkCallback networkCallback = this.networkCallback;
        WebView webView = null;
        if (networkCallback != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService(ConnectivityManager.class);
                if (connectivityManager != null) {
                    connectivityManager.unregisterNetworkCallback(networkCallback);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                objM8constructorimpl = Result.m8constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
            }
            Result.m7boximpl(objM8constructorimpl);
        }
        this.networkCallback = null;
        if (this.webView != null) {
            WebView webView2 = this.webView;
            if (webView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("webView");
            } else {
                webView = webView2;
            }
            webView.destroy();
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/unnatimarble/inventory/MainActivity$SalesOrderAttachment;", "", "id", "", "name", "mimeType", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getName", "getMimeType", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class SalesOrderAttachment {
        private final String id;
        private final String mimeType;
        private final String name;

        public static /* synthetic */ SalesOrderAttachment copy$default(SalesOrderAttachment salesOrderAttachment, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = salesOrderAttachment.id;
            }
            if ((i & 2) != 0) {
                str2 = salesOrderAttachment.name;
            }
            if ((i & 4) != 0) {
                str3 = salesOrderAttachment.mimeType;
            }
            return salesOrderAttachment.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getMimeType() {
            return this.mimeType;
        }

        public final SalesOrderAttachment copy(String id, String name, String mimeType) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(mimeType, "mimeType");
            return new SalesOrderAttachment(id, name, mimeType);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SalesOrderAttachment)) {
                return false;
            }
            SalesOrderAttachment salesOrderAttachment = (SalesOrderAttachment) other;
            return Intrinsics.areEqual(this.id, salesOrderAttachment.id) && Intrinsics.areEqual(this.name, salesOrderAttachment.name) && Intrinsics.areEqual(this.mimeType, salesOrderAttachment.mimeType);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.mimeType.hashCode();
        }

        public String toString() {
            return "SalesOrderAttachment(id=" + this.id + ", name=" + this.name + ", mimeType=" + this.mimeType + ")";
        }

        public SalesOrderAttachment(String id, String name, String mimeType) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(mimeType, "mimeType");
            this.id = id;
            this.name = name;
            this.mimeType = mimeType;
        }

        public final String getId() {
            return this.id;
        }

        public final String getMimeType() {
            return this.mimeType;
        }

        public final String getName() {
            return this.name;
        }
    }

    public final void shareText$app(final String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.shareText$lambda$49(text, this);
            }
        });
    }

    static final void shareText$lambda$49(String $text, MainActivity this$0) {
        Intent send = new Intent("android.intent.action.SEND").setType("text/plain").putExtra("android.intent.extra.TEXT", StringsKt.take($text, 10000));
        Intrinsics.checkNotNullExpressionValue(send, "putExtra(...)");
        this$0.startActivity(Intent.createChooser(send, "Share report"));
    }

    public final void openExportMenu$app(final String reportJson) {
        Object objM8constructorimpl;
        Intrinsics.checkNotNullParameter(reportJson, "reportJson");
        try {
            Result.Companion companion = Result.INSTANCE;
            MainActivity mainActivity = this;
            objM8constructorimpl = Result.m8constructorimpl(new JSONObject(reportJson).optString("title", "Report"));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
        Object obj = Result.m14isFailureimpl(objM8constructorimpl) ? "Report" : objM8constructorimpl;
        Intrinsics.checkNotNullExpressionValue(obj, "getOrDefault(...)");
        final String reportTitle = StringsKt.take((String) obj, 80);
        String[] strArr = {"Share as PDF", "Save as PDF", "Share Excel (.xlsx)", "Save Excel (.xlsx)", "Share JPEG preview", "Save JPEG preview", "Print as PDF"};
        runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.openExportMenu$lambda$79(this.f$0, reportTitle, reportJson);
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v41, types: [T, android.app.AlertDialog, java.lang.Object] */
    static final void openExportMenu$lambda$79(final MainActivity this$0, String $reportTitle, final String $reportJson) {
        AlertDialog alertDialog;
        AlertDialog alertDialog2;
        AlertDialog alertDialog3;
        AlertDialog alertDialog4;
        AlertDialog alertDialog5;
        String str;
        String str2;
        int i;
        if (this$0.isFinishing() || this$0.isDestroyed()) {
            return;
        }
        int teal = Color.rgb(0, 108, 152);
        int ink = Color.rgb(0, 61, 87);
        int muted = Color.rgb(83, 104, 115);
        int pale = Color.rgb(237, 245, 248);
        final Ref.ObjectRef dialog = new Ref.ObjectRef();
        LinearLayout linearLayout = new LinearLayout(this$0);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(openExportMenu$lambda$79$rounded(this$0, -1, 24));
        linearLayout.setClipToOutline(true);
        LinearLayout headingCopy = new LinearLayout(this$0);
        headingCopy.setOrientation(1);
        headingCopy.addView(openExportMenu$lambda$79$text(this$0, "Export", 23.0f, -1, true));
        LinearLayout headingCopy2 = headingCopy;
        TextView textViewOpenExportMenu$lambda$79$text$default = openExportMenu$lambda$79$text$default(this$0, $reportTitle, 14.0f, Color.rgb(218, 238, 246), false, 16, null);
        textViewOpenExportMenu$lambda$79$text$default.setMaxLines(2);
        textViewOpenExportMenu$lambda$79$text$default.setEllipsize(TextUtils.TruncateAt.END);
        textViewOpenExportMenu$lambda$79$text$default.setPadding(0, openExportMenu$lambda$79$dp$51(this$0, 3), 0, 0);
        headingCopy2.addView(textViewOpenExportMenu$lambda$79$text$default);
        TextView textViewOpenExportMenu$lambda$79$text = openExportMenu$lambda$79$text(this$0, "Close", 14.0f, -1, true);
        textViewOpenExportMenu$lambda$79$text.setGravity(17);
        int i2 = 4;
        textViewOpenExportMenu$lambda$79$text.setPadding(openExportMenu$lambda$79$dp$51(this$0, 12), openExportMenu$lambda$79$dp$51(this$0, 10), openExportMenu$lambda$79$dp$51(this$0, 4), openExportMenu$lambda$79$dp$51(this$0, 10));
        textViewOpenExportMenu$lambda$79$text.setClickable(true);
        textViewOpenExportMenu$lambda$79$text.setFocusable(true);
        TextView close = textViewOpenExportMenu$lambda$79$text;
        LinearLayout linearLayout2 = new LinearLayout(this$0);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(openExportMenu$lambda$79$dp$51(this$0, 22), openExportMenu$lambda$79$dp$51(this$0, 16), openExportMenu$lambda$79$dp$51(this$0, 18), openExportMenu$lambda$79$dp$51(this$0, 16));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(teal);
        int i3 = 5;
        gradientDrawable.setCornerRadii(new float[]{openExportMenu$lambda$79$dp$51(this$0, 24), openExportMenu$lambda$79$dp$51(this$0, 24), openExportMenu$lambda$79$dp$51(this$0, 24), openExportMenu$lambda$79$dp$51(this$0, 24), 0.0f, 0.0f, 0.0f, 0.0f});
        linearLayout2.setBackground(gradientDrawable);
        linearLayout2.addView(headingCopy2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(close, new LinearLayout.LayoutParams(-2, openExportMenu$lambda$79$dp$51(this$0, 44)));
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(this$0);
        scrollView.setFillViewport(false);
        scrollView.setClipToPadding(false);
        scrollView.setPadding(openExportMenu$lambda$79$dp$51(this$0, 22), openExportMenu$lambda$79$dp$51(this$0, 14), openExportMenu$lambda$79$dp$51(this$0, 22), 0);
        ScrollView scroll = scrollView;
        LinearLayout groups = new LinearLayout(this$0);
        groups.setOrientation(1);
        LinearLayout content = linearLayout;
        Iterable sections = CollectionsKt.listOf((Object[]) new Triple[]{new Triple("PDF", "Share, save or print a formatted document", CollectionsKt.listOf((Object[]) new Integer[]{0, 1, 6})), new Triple("Excel spreadsheet", "Work with the data in a spreadsheet", CollectionsKt.listOf((Object[]) new Integer[]{2, 3})), new Triple("Image preview", "Share or save a quick visual copy", CollectionsKt.listOf((Object[]) new Integer[]{4, 5}))});
        int i4 = 0;
        for (Object obj : sections) {
            int i5 = i4 + 1;
            if (i4 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Triple triple = (Triple) obj;
            int i6 = i4;
            TextView textViewOpenExportMenu$lambda$79$text2 = openExportMenu$lambda$79$text(this$0, (String) triple.getFirst(), 13.0f, teal, true);
            textViewOpenExportMenu$lambda$79$text2.setPadding(openExportMenu$lambda$79$dp$51(this$0, 2), i6 == 0 ? 0 : openExportMenu$lambda$79$dp$51(this$0, 12), 0, openExportMenu$lambda$79$dp$51(this$0, 7));
            groups.addView(textViewOpenExportMenu$lambda$79$text2);
            LinearLayout linearLayout3 = new LinearLayout(this$0);
            linearLayout3.setOrientation(1);
            linearLayout3.setBackground(openExportMenu$lambda$79$rounded(this$0, pale, 16));
            LinearLayout linearLayout4 = linearLayout3;
            int i7 = i2;
            LinearLayout content2 = groups;
            linearLayout3.setPadding(openExportMenu$lambda$79$dp$51(this$0, 7), openExportMenu$lambda$79$dp$51(this$0, i7), openExportMenu$lambda$79$dp$51(this$0, 7), openExportMenu$lambda$79$dp$51(this$0, i7));
            int i8 = 0;
            for (Object obj2 : (Iterable) triple.getThird()) {
                int i9 = i8 + 1;
                if (i8 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                final int iIntValue = ((Number) obj2).intValue();
                int i10 = i8;
                LinearLayout linearLayout5 = new LinearLayout(this$0);
                linearLayout5.setOrientation(1);
                linearLayout5.setGravity(16);
                linearLayout5.setPadding(openExportMenu$lambda$79$dp$51(this$0, 12), openExportMenu$lambda$79$dp$51(this$0, 8), openExportMenu$lambda$79$dp$51(this$0, 8), openExportMenu$lambda$79$dp$51(this$0, 8));
                switch (iIntValue) {
                    case 0:
                        str = "Share as PDF";
                        break;
                    case 1:
                        str = "Save as PDF";
                        break;
                    case 2:
                        str = "Share Excel (.xlsx)";
                        break;
                    case 3:
                        str = "Save Excel (.xlsx)";
                        break;
                    case 4:
                        str = "Share JPEG preview";
                        break;
                    case 5:
                        str = "Save JPEG preview";
                        break;
                    default:
                        str = "Print as PDF";
                        break;
                }
                switch (iIntValue) {
                    case 0:
                        str2 = "Send a PDF using another app";
                        break;
                    case 1:
                        str2 = "Choose where to save the PDF";
                        break;
                    case 2:
                        str2 = "Send a spreadsheet";
                        break;
                    case 3:
                        str2 = "Choose where to save the spreadsheet";
                        break;
                    case 4:
                        str2 = "Send an image preview";
                        break;
                    case 5:
                        str2 = "Choose where to save the image";
                        break;
                    default:
                        str2 = "Open the system PDF print screen";
                        break;
                }
                linearLayout5.addView(openExportMenu$lambda$79$text(this$0, str, 15.0f, ink, true));
                LinearLayout content3 = content;
                int pale2 = pale;
                LinearLayout groups2 = content2;
                int ink2 = ink;
                TextView close2 = close;
                LinearLayout headingCopy3 = headingCopy2;
                LinearLayout linearLayout6 = linearLayout4;
                String str3 = str2;
                int muted2 = muted;
                ScrollView scroll2 = scroll;
                TextView textViewOpenExportMenu$lambda$79$text$default2 = openExportMenu$lambda$79$text$default(this$0, str3, 12.0f, muted2, false, 16, null);
                textViewOpenExportMenu$lambda$79$text$default2.setPadding(0, openExportMenu$lambda$79$dp$51(this$0, 2), 0, 0);
                linearLayout5.addView(textViewOpenExportMenu$lambda$79$text$default2);
                LinearLayout linearLayout7 = new LinearLayout(this$0);
                linearLayout7.setOrientation(0);
                linearLayout7.setGravity(16);
                linearLayout7.setClickable(true);
                linearLayout7.setFocusable(true);
                linearLayout7.setBackground(openExportMenu$lambda$79$rounded(this$0, -1, 12));
                linearLayout7.setOnClickListener(new View.OnClickListener() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.openExportMenu$lambda$79$lambda$71$lambda$70$lambda$67$lambda$66(dialog, this$0, $reportJson, iIntValue, view);
                    }
                });
                linearLayout7.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textViewOpenExportMenu$lambda$79$text3 = openExportMenu$lambda$79$text(this$0, "›", 26.0f, teal, true);
                textViewOpenExportMenu$lambda$79$text3.setGravity(17);
                textViewOpenExportMenu$lambda$79$text3.setPadding(0, 0, openExportMenu$lambda$79$dp$51(this$0, 12), 0);
                linearLayout7.addView(textViewOpenExportMenu$lambda$79$text3, new LinearLayout.LayoutParams(openExportMenu$lambda$79$dp$51(this$0, 34), openExportMenu$lambda$79$dp$51(this$0, 56)));
                LinearLayout linearLayout8 = linearLayout7;
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, openExportMenu$lambda$79$dp$51(this$0, 58));
                if (i10 > 0) {
                    i = i3;
                    layoutParams.topMargin = openExportMenu$lambda$79$dp$51(this$0, i);
                } else {
                    i = i3;
                }
                Unit unit = Unit.INSTANCE;
                linearLayout6.addView(linearLayout8, layoutParams);
                content2 = groups2;
                pale = pale2;
                content = content3;
                linearLayout4 = linearLayout6;
                i3 = i;
                ink = ink2;
                headingCopy2 = headingCopy3;
                close = close2;
                scroll = scroll2;
                i7 = 4;
                i8 = i9;
                muted = muted2;
            }
            LinearLayout content4 = content;
            int pale3 = pale;
            LinearLayout groups3 = content2;
            groups3.addView(linearLayout4);
            groups = groups3;
            pale = pale3;
            ink = ink;
            content = content4;
            scroll = scroll;
            i2 = i7;
            i4 = i5;
        }
        int ink3 = ink;
        ScrollView scroll3 = scroll;
        LinearLayout content5 = content;
        scroll3.addView(groups);
        content5.addView(scroll3, new LinearLayout.LayoutParams(-1, openExportMenu$lambda$79$dp$51(this$0, 350)));
        LinearLayout linearLayout9 = new LinearLayout(this$0);
        linearLayout9.setOrientation(0);
        linearLayout9.setGravity(17);
        linearLayout9.setPadding(openExportMenu$lambda$79$dp$51(this$0, 22), openExportMenu$lambda$79$dp$51(this$0, 10), openExportMenu$lambda$79$dp$51(this$0, 22), openExportMenu$lambda$79$dp$51(this$0, 16));
        int ink4 = Color.rgb(37, 170, 92);
        linearLayout9.addView(openExportMenu$lambda$79$directShareButton(this$0, ink3, dialog, $reportJson, "W", "WhatsApp", ink4, "com.whatsapp"), new LinearLayout.LayoutParams(0, openExportMenu$lambda$79$dp$51(this$0, 52), 1.0f));
        View view = new View(this$0);
        view.setBackgroundColor(0);
        linearLayout9.addView(view, new LinearLayout.LayoutParams(openExportMenu$lambda$79$dp$51(this$0, 10), 1));
        linearLayout9.addView(openExportMenu$lambda$79$directShareButton(this$0, ink3, dialog, $reportJson, "M", "Gmail", Color.rgb(219, 68, 55), "com.google.android.gm"), new LinearLayout.LayoutParams(0, openExportMenu$lambda$79$dp$51(this$0, 52), 1.0f));
        content5.addView(linearLayout9);
        ?? Create = new AlertDialog.Builder(this$0).create();
        Intrinsics.checkNotNullExpressionValue(Create, "create(...)");
        dialog.element = Create;
        close.setOnClickListener(new View.OnClickListener() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                MainActivity.openExportMenu$lambda$79$lambda$78(dialog, view2);
            }
        });
        AlertDialog alertDialog6 = null;
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog = null;
        } else {
            alertDialog = (AlertDialog) dialog.element;
        }
        alertDialog.setView(content5);
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog2 = null;
        } else {
            alertDialog2 = (AlertDialog) dialog.element;
        }
        alertDialog2.setCancelable(true);
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog3 = null;
        } else {
            alertDialog3 = (AlertDialog) dialog.element;
        }
        alertDialog3.setCanceledOnTouchOutside(true);
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog4 = null;
        } else {
            alertDialog4 = (AlertDialog) dialog.element;
        }
        alertDialog4.show();
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog5 = null;
        } else {
            alertDialog5 = (AlertDialog) dialog.element;
        }
        Window window = alertDialog5.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            Unit unit2 = Unit.INSTANCE;
        }
        if (dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
        } else {
            alertDialog6 = (AlertDialog) dialog.element;
        }
        Window window2 = alertDialog6.getWindow();
        if (window2 != null) {
            window2.setLayout(Math.min(this$0.getResources().getDisplayMetrics().widthPixels - openExportMenu$lambda$79$dp$51(this$0, 36), openExportMenu$lambda$79$dp$51(this$0, 460)), -2);
            Unit unit3 = Unit.INSTANCE;
        }
    }

    private static final int openExportMenu$lambda$79$dp$51(MainActivity this$0, int value) {
        return (int) ((value * this$0.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private static final GradientDrawable openExportMenu$lambda$79$rounded(MainActivity this$0, int color, int radius) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(color);
        gradientDrawable.setCornerRadius(openExportMenu$lambda$79$dp$51(this$0, radius));
        return gradientDrawable;
    }

    private static final TextView openExportMenu$lambda$79$text(MainActivity mainActivity, String str, float f, int i, boolean z) {
        TextView textView = new TextView(mainActivity);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(Typeface.create("sans-serif", z ? 1 : 0));
        textView.setGravity(16);
        return textView;
    }

    static /* synthetic */ TextView openExportMenu$lambda$79$text$default(MainActivity mainActivity, String str, float f, int i, boolean z, int i2, Object obj) {
        if ((i2 & 16) != 0) {
            z = false;
        }
        return openExportMenu$lambda$79$text(mainActivity, str, f, i, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static final void openExportMenu$lambda$79$lambda$71$lambda$70$lambda$67$lambda$66(Ref.ObjectRef $dialog, MainActivity this$0, String $reportJson, int $optionIndex, View it) {
        AlertDialog alertDialog;
        if ($dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog = null;
        } else {
            alertDialog = (AlertDialog) $dialog.element;
        }
        alertDialog.dismiss();
        startExport$default(this$0, $reportJson, $optionIndex, null, 4, null);
    }

    private static final LinearLayout openExportMenu$lambda$79$directShareButton(final MainActivity this$0, int ink, final Ref.ObjectRef<AlertDialog> objectRef, final String $reportJson, String mark, String label, int color, final String packageName) {
        LinearLayout tile = new LinearLayout(this$0);
        tile.setOrientation(0);
        tile.setGravity(17);
        tile.setBackground(openExportMenu$lambda$79$rounded(this$0, Color.rgb(237, 245, 248), 14));
        tile.setClickable(true);
        tile.setFocusable(true);
        tile.setOnClickListener(new View.OnClickListener() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.openExportMenu$lambda$79$directShareButton$lambda$74$lambda$73(objectRef, this$0, $reportJson, packageName, view);
            }
        });
        TextView textView = new TextView(this$0);
        textView.setText(mark);
        textView.setTextSize(16.0f);
        textView.setTypeface(Typeface.create("sans-serif", 1));
        textView.setTextColor(-1);
        textView.setGravity(17);
        textView.setBackground(openExportMenu$lambda$79$rounded(this$0, color, 12));
        tile.addView(textView, new LinearLayout.LayoutParams(openExportMenu$lambda$79$dp$51(this$0, 32), openExportMenu$lambda$79$dp$51(this$0, 32)));
        TextView textViewOpenExportMenu$lambda$79$text = openExportMenu$lambda$79$text(this$0, label, 14.0f, ink, true);
        textViewOpenExportMenu$lambda$79$text.setPadding(openExportMenu$lambda$79$dp$51(this$0, 8), 0, openExportMenu$lambda$79$dp$51(this$0, 4), 0);
        tile.addView(textViewOpenExportMenu$lambda$79$text);
        return tile;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static final void openExportMenu$lambda$79$directShareButton$lambda$74$lambda$73(Ref.ObjectRef $dialog, MainActivity this$0, String $reportJson, String $packageName, View it) {
        AlertDialog alertDialog;
        if ($dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog = null;
        } else {
            alertDialog = (AlertDialog) $dialog.element;
        }
        alertDialog.dismiss();
        this$0.startExport($reportJson, 0, $packageName);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static final void openExportMenu$lambda$79$lambda$78(Ref.ObjectRef $dialog, View it) {
        AlertDialog alertDialog;
        if ($dialog.element == 0) {
            Intrinsics.throwUninitializedPropertyAccessException("dialog");
            alertDialog = null;
        } else {
            alertDialog = (AlertDialog) $dialog.element;
        }
        alertDialog.dismiss();
    }

    static /* synthetic */ void startExport$default(MainActivity mainActivity, String str, int i, String str2, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            str2 = null;
        }
        mainActivity.startExport(str, i, str2);
    }

    private final void startExport(final String reportJson, final int selectedOption, final String targetPackage) {
        new Thread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                MainActivity.startExport$lambda$82(this.f$0, reportJson, selectedOption, targetPackage);
            }
        }).start();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x004f  */
    /* JADX WARN: Code duplicated, block: B:34:0x0053 A[Catch: all -> 0x008d, TRY_ENTER, TRY_LEAVE, TryCatch #2 {all -> 0x008d, blocks: (B:2:0x0001, B:21:0x002a, B:30:0x0047, B:39:0x0060, B:34:0x0053, B:25:0x0036, B:29:0x0042), top: B:54:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x0059  */
    /* JADX WARN: Code duplicated, block: B:38:0x005d  */
    static final void startExport$lambda$82(MainActivity this$0, String $reportJson, int $selectedOption, final String $targetPackage) throws IOException {
        final MainActivity this$1;
        String str;
        final byte[] bytes;
        final String mime;
        try {
            final ExportDocument report = this$0.parseExportDocument($reportJson);
            switch ($selectedOption) {
                case 2:
                case 3:
                    str = "xlsx";
                    break;
                case 4:
                case 5:
                    str = "jpg";
                    break;
                default:
                    str = "pdf";
                    break;
            }
            String format = str;
            final String action = "share";
            if ($targetPackage == null) {
                switch ($selectedOption) {
                    case 0:
                    case 2:
                    case 4:
                        break;
                    case 1:
                    case 3:
                    case 5:
                        action = "save";
                        break;
                    default:
                        action = "print";
                        break;
                }
            }
            try {
                try {
                    if (!Intrinsics.areEqual(format, "xlsx")) {
                        if (Intrinsics.areEqual(format, "jpg")) {
                            bytes = this$0.createJpeg(report);
                        } else {
                            bytes = this$0.createPdf(report);
                        }
                        if (Intrinsics.areEqual(format, "xlsx")) {
                            mime = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                        } else if (Intrinsics.areEqual(format, "jpg")) {
                            mime = "image/jpeg";
                        } else {
                            mime = "application/pdf";
                        }
                        final String fileName = this$0.safeExportName(report.getTitle()) + "." + format;
                        this$1 = this$0;
                        this$1.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda22
                            @Override // java.lang.Runnable
                            public final void run() {
                                MainActivity.startExport$lambda$82$lambda$80(action, this$1, bytes, fileName, mime, $targetPackage, report);
                            }
                        });
                        return;
                    }
                    bytes = this$0.createXlsx(report);
                    this$1.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda22
                        @Override // java.lang.Runnable
                        public final void run() {
                            MainActivity.startExport$lambda$82$lambda$80(action, this$1, bytes, fileName, mime, $targetPackage, report);
                        }
                    });
                    return;
                } catch (Throwable th) {
                    error = th;
                    this$1.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.MainActivity$$ExternalSyntheticLambda23
                        @Override // java.lang.Runnable
                        public final void run() {
                            MainActivity.startExport$lambda$82$lambda$81(this.f$0, error);
                        }
                    });
                    return;
                }
                if (Intrinsics.areEqual(format, "xlsx")) {
                    mime = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                } else if (Intrinsics.areEqual(format, "jpg")) {
                    mime = "image/jpeg";
                } else {
                    mime = "application/pdf";
                }
                final String fileName2 = this$0.safeExportName(report.getTitle()) + "." + format;
                this$1 = this$0;
            } catch (Throwable th2) {
                error = th2;
                this$1 = this$0;
            }
        } catch (Throwable th3) {
            error = th3;
            this$1 = this$0;
        }
    }

    static final void startExport$lambda$82$lambda$80(String $action, MainActivity this$0, byte[] $bytes, String $fileName, String $mime, String $targetPackage, ExportDocument $report) {
        if (!Intrinsics.areEqual($action, "share")) {
            if (!Intrinsics.areEqual($action, "save")) {
                this$0.printPdf($report.getTitle(), $bytes);
                return;
            } else {
                this$0.saveExportFile($bytes, $fileName, $mime);
                return;
            }
        }
        this$0.shareExportFile($bytes, $fileName, $mime, $targetPackage);
    }

    static final void startExport$lambda$82$lambda$81(MainActivity this$0, Throwable $error) {
        MainActivity mainActivity = this$0;
        String message = $error.getMessage();
        if (message == null) {
            message = "Couldn't create the export.";
        }
        Toast.makeText(mainActivity, message, 1).show();
    }

    private final ExportDocument parseExportDocument(String json) {
        List listListOf;
        JSONObject source = new JSONObject(json);
        JSONArray columnsArray = source.optJSONArray("columns");
        JSONArray rowsArray = source.optJSONArray("rows");
        int i = 0;
        Iterable iterableUntil = RangesKt.until(0, columnsArray != null ? columnsArray.length() : 0);
        Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
        Iterator<Integer> it = iterableUntil.iterator();
        while (it.hasNext()) {
            int iNextInt = ((IntIterator) it).nextInt();
            Intrinsics.checkNotNull(columnsArray);
            arrayList.add(columnsArray.optString(iNextInt, ""));
        }
        List columns = (List) arrayList;
        Iterable iterableUntil2 = RangesKt.until(0, rowsArray != null ? rowsArray.length() : 0);
        Collection arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil2, 10));
        Iterator<Integer> it2 = iterableUntil2.iterator();
        while (it2.hasNext()) {
            int iNextInt2 = ((IntIterator) it2).nextInt();
            Intrinsics.checkNotNull(rowsArray);
            JSONArray jSONArrayOptJSONArray = rowsArray.optJSONArray(iNextInt2);
            if (jSONArrayOptJSONArray != null) {
                Iterable iterableUntil3 = RangesKt.until(i, jSONArrayOptJSONArray.length());
                Collection arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil3, 10));
                Iterator<Integer> it3 = iterableUntil3.iterator();
                while (it3.hasNext()) {
                    arrayList3.add(jSONArrayOptJSONArray.optString(((IntIterator) it3).nextInt(), ""));
                }
                listListOf = (List) arrayList3;
            } else {
                listListOf = CollectionsKt.listOf(rowsArray.optString(iNextInt2, ""));
            }
            arrayList2.add(listListOf);
            rowsArray = rowsArray;
            columnsArray = columnsArray;
            i = 0;
        }
        List rows = (List) arrayList2;
        String str = "Report";
        String strOptString = source.optString("title", "Report");
        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
        String strTake = StringsKt.take(strOptString, 100);
        if (!StringsKt.isBlank(strTake)) {
            str = strTake;
        }
        String str2 = str;
        String strOptString2 = source.optString("subtitle", "");
        Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
        String strTake2 = StringsKt.take(strOptString2, 500);
        List listListOf2 = columns;
        if (listListOf2.isEmpty()) {
            listListOf2 = CollectionsKt.listOf("Details");
        }
        List list = listListOf2;
        String strOptString3 = source.optString("templateId", "marble_gold");
        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
        return new ExportDocument(str2, strTake2, list, rows, strOptString3, parseBillExportData(source.optJSONObject("bill")));
    }

    private final BillExportData parseBillExportData(JSONObject source) {
        String str;
        String str2;
        String str3;
        BillExportAdjustment billExportAdjustment;
        BillExportLine billExportLine;
        if (source == null) {
            return null;
        }
        JSONArray addresses = source.optJSONArray("sellerAddress");
        JSONArray items = source.optJSONArray("items");
        JSONArray sundries = source.optJSONArray("sundries");
        String strOptString = source.optString("templateId", "marble_gold");
        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
        String strOptString2 = source.optString("documentType", "Invoice");
        Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
        String strOptString3 = source.optString("number", "");
        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
        String strOptString4 = source.optString("date", "");
        Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
        String strOptString5 = source.optString("sellerName", "UNNATI MARBLE & TILES");
        Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
        Iterable iterableUntil = RangesKt.until(0, addresses != null ? addresses.length() : 0);
        Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
        Iterator<Integer> it = iterableUntil.iterator();
        while (it.hasNext()) {
            int iNextInt = ((IntIterator) it).nextInt();
            Intrinsics.checkNotNull(addresses);
            arrayList.add(addresses.optString(iNextInt, ""));
        }
        Iterable iterable = (List) arrayList;
        Collection arrayList2 = new ArrayList();
        for (Object obj : iterable) {
            Iterable iterable2 = iterable;
            String str4 = (String) obj;
            Intrinsics.checkNotNull(str4);
            if (!StringsKt.isBlank(str4)) {
                arrayList2.add(obj);
            }
            iterable = iterable2;
        }
        ArrayList arrayList3 = (List) arrayList2;
        String strOptString6 = source.optString("sellerPhone", "");
        Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
        String strOptString7 = source.optString("sellerEmail", "");
        Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
        String strOptString8 = source.optString("sellerGstin", "");
        Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
        String strOptString9 = source.optString("accountName", "Account");
        Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
        String strOptString10 = source.optString("accountPhone", "");
        Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
        String strOptString11 = source.optString("accountAddress", "");
        Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
        Iterable iterableUntil2 = RangesKt.until(0, items != null ? items.length() : 0);
        int i = 0;
        Collection arrayList4 = new ArrayList();
        Iterator<Integer> it2 = iterableUntil2.iterator();
        while (true) {
            int i2 = i;
            str = strOptString10;
            str2 = strOptString;
            str3 = strOptString2;
            if (!it2.hasNext()) {
                break;
            }
            int iNextInt2 = ((IntIterator) it2).nextInt();
            Intrinsics.checkNotNull(items);
            JSONObject jSONObjectOptJSONObject = items.optJSONObject(iNextInt2);
            if (jSONObjectOptJSONObject == null) {
                billExportLine = null;
            } else {
                String strOptString12 = jSONObjectOptJSONObject.optString("name", "Item");
                Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                double dOptDouble = jSONObjectOptJSONObject.optDouble("quantity", 0.0d);
                String strOptString13 = jSONObjectOptJSONObject.optString("unit", "Nos.");
                Intrinsics.checkNotNullExpressionValue(strOptString13, "optString(...)");
                billExportLine = new BillExportLine(strOptString12, dOptDouble, strOptString13, jSONObjectOptJSONObject.optDouble("rate", 0.0d), jSONObjectOptJSONObject.optDouble("amount", 0.0d));
            }
            if (billExportLine != null) {
                arrayList4.add(billExportLine);
            }
            i = i2;
            strOptString10 = str;
            strOptString = str2;
            strOptString2 = str3;
            items = items;
            strOptString3 = strOptString3;
            strOptString4 = strOptString4;
            strOptString5 = strOptString5;
        }
        String str5 = strOptString3;
        String str6 = strOptString4;
        String str7 = strOptString5;
        ArrayList arrayList5 = (List) arrayList4;
        double dOptDouble2 = source.optDouble("subtotal", 0.0d);
        double dOptDouble3 = source.optDouble("total", 0.0d);
        Iterable iterableUntil3 = RangesKt.until(0, sundries != null ? sundries.length() : 0);
        int i3 = 0;
        Collection arrayList6 = new ArrayList();
        Iterable iterable3 = iterableUntil3;
        int i4 = 0;
        Iterator<Integer> it3 = iterable3.iterator();
        while (it3.hasNext()) {
            int iNextInt3 = ((IntIterator) it3).nextInt();
            Intrinsics.checkNotNull(sundries);
            Iterable iterable4 = iterableUntil3;
            JSONObject jSONObjectOptJSONObject2 = sundries.optJSONObject(iNextInt3);
            if (jSONObjectOptJSONObject2 == null) {
                billExportAdjustment = null;
            } else {
                String strOptString14 = jSONObjectOptJSONObject2.optString("name", "Adjustment");
                Intrinsics.checkNotNullExpressionValue(strOptString14, "optString(...)");
                billExportAdjustment = new BillExportAdjustment(strOptString14, jSONObjectOptJSONObject2.optDouble("amount", 0.0d), jSONObjectOptJSONObject2.optBoolean("discount", false));
            }
            if (billExportAdjustment != null) {
                arrayList6.add(billExportAdjustment);
            }
            iterable3 = iterable3;
            i4 = i4;
            iterableUntil3 = iterable4;
            i3 = i3;
            sundries = sundries;
            dOptDouble2 = dOptDouble2;
        }
        String strOptString15 = source.optString("notes", "");
        Intrinsics.checkNotNullExpressionValue(strOptString15, "optString(...)");
        String strOptString16 = source.optString("transporter", "");
        Intrinsics.checkNotNullExpressionValue(strOptString16, "optString(...)");
        String strOptString17 = source.optString("ewayBill", "");
        Intrinsics.checkNotNullExpressionValue(strOptString17, "optString(...)");
        return new BillExportData(str2, str3, str5, str6, str7, arrayList3, strOptString6, strOptString7, strOptString8, strOptString9, str, strOptString11, arrayList5, dOptDouble2, dOptDouble3, (List) arrayList6, strOptString15, strOptString16, strOptString17);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String safeExportName(String title) {
        String strTake = StringsKt.take(StringsKt.trim(new Regex("[^A-Za-z0-9_-]+").replace(title, "_"), '_'), 64);
        if (StringsKt.isBlank(strTake)) {
            strTake = "unnati_report";
        }
        return strTake;
    }

    static /* synthetic */ void shareExportFile$default(MainActivity mainActivity, byte[] bArr, String str, String str2, String str3, int i, Object obj) {
        if ((i & 8) != 0) {
            str3 = null;
        }
        mainActivity.shareExportFile(bArr, str, str2, str3);
    }

    /* JADX WARN: Code duplicated, block: B:43:0x0107  */
    /* JADX WARN: Code duplicated, block: B:50:0x0120  */
    /* JADX WARN: Code duplicated, block: B:51:0x0123  */
    private final void shareExportFile(byte[] bytes, String fileName, String mime, String targetPackage) {
        String message;
        String appName;
        try {
            File directory = new File(getFilesDir(), "export-shared");
            directory.mkdirs();
            File[] fileArrListFiles = directory.listFiles();
            if (fileArrListFiles != null) {
                Collection arrayList = new ArrayList();
                for (File file : fileArrListFiles) {
                    if (System.currentTimeMillis() - file.lastModified() > 86400000) {
                        arrayList.add(file);
                    }
                }
                Iterator it = ((List) arrayList).iterator();
                while (it.hasNext()) {
                    ((File) it.next()).delete();
                }
            }
            File file2 = new File(directory, UUID.randomUUID() + "_" + fileName);
            try {
                FilesKt.writeBytes(file2, bytes);
                Uri uri = ExportFilesProvider.INSTANCE.uriFor(this, file2);
                try {
                    Intent send = new Intent("android.intent.action.SEND").setType(mime).putExtra("android.intent.extra.SUBJECT", fileName).putExtra("android.intent.extra.STREAM", uri).addFlags(1);
                    Intrinsics.checkNotNullExpressionValue(send, "addFlags(...)");
                    send.setClipData(ClipData.newRawUri(fileName, uri));
                    if (targetPackage != null) {
                        send.setPackage(targetPackage);
                    }
                    if (targetPackage == null) {
                        startActivity(Intent.createChooser(send, "Share " + fileName));
                    } else {
                        startActivity(send);
                    }
                } catch (ActivityNotFoundException e) {
                    if (Intrinsics.areEqual(targetPackage, "com.whatsapp")) {
                        appName = "WhatsApp";
                    } else {
                        appName = "Gmail";
                    }
                    Toast.makeText(this, appName + " isn't installed on this phone.", 1).show();
                } catch (Throwable th) {
                    error = th;
                    MainActivity mainActivity = this;
                    message = error.getMessage();
                    if (message == null) {
                        message = "Couldn't share this file.";
                    }
                    Toast.makeText(mainActivity, message, 1).show();
                }
            } catch (ActivityNotFoundException e2) {
                if (Intrinsics.areEqual(targetPackage, "com.whatsapp")) {
                    appName = "WhatsApp";
                } else {
                    appName = "Gmail";
                }
                Toast.makeText(this, appName + " isn't installed on this phone.", 1).show();
            } catch (Throwable th2) {
                error = th2;
                MainActivity mainActivity2 = this;
                message = error.getMessage();
                if (message == null) {
                    message = "Couldn't share this file.";
                }
                Toast.makeText(mainActivity2, message, 1).show();
            }
        } catch (ActivityNotFoundException e3) {
        } catch (Throwable th3) {
            error = th3;
        }
    }

    private final void saveExportFile(byte[] bytes, String fileName, String mime) {
        this.pendingExport = new PendingExport(bytes, fileName);
        Intent picker = new Intent("android.intent.action.CREATE_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType(mime).putExtra("android.intent.extra.TITLE", fileName);
        Intrinsics.checkNotNullExpressionValue(picker, "putExtra(...)");
        try {
            startActivityForResult(picker, 5102);
        } catch (Throwable error) {
            this.pendingExport = null;
            MainActivity mainActivity = this;
            String message = error.getMessage();
            if (message == null) {
                message = "The save dialog isn't available on this phone.";
            }
            Toast.makeText(mainActivity, message, 1).show();
        }
    }

    private final void printPdf(final String title, final byte[] bytes) {
        try {
            Object systemService = getSystemService("print");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.print.PrintManager");
            PrintManager printManager = (PrintManager) systemService;
            PrintDocumentAdapter printDocumentAdapter = new PrintDocumentAdapter() { // from class: com.unnatimarble.inventory.MainActivity$printPdf$adapter$1
                @Override // android.print.PrintDocumentAdapter
                public void onLayout(PrintAttributes oldAttributes, PrintAttributes newAttributes, CancellationSignal cancellationSignal, PrintDocumentAdapter.LayoutResultCallback callback, Bundle extras) {
                    Intrinsics.checkNotNullParameter(newAttributes, "newAttributes");
                    Intrinsics.checkNotNullParameter(cancellationSignal, "cancellationSignal");
                    Intrinsics.checkNotNullParameter(callback, "callback");
                    if (!cancellationSignal.isCanceled()) {
                        PrintDocumentInfo info = new PrintDocumentInfo.Builder(this.this$0.safeExportName(title) + ".pdf").setContentType(0).setPageCount(-1).build();
                        Intrinsics.checkNotNullExpressionValue(info, "build(...)");
                        callback.onLayoutFinished(info, true);
                        return;
                    }
                    callback.onLayoutCancelled();
                }

                @Override // android.print.PrintDocumentAdapter
                public void onWrite(PageRange[] pages, ParcelFileDescriptor destination, CancellationSignal cancellationSignal, PrintDocumentAdapter.WriteResultCallback callback) {
                    Intrinsics.checkNotNullParameter(pages, "pages");
                    Intrinsics.checkNotNullParameter(destination, "destination");
                    Intrinsics.checkNotNullParameter(cancellationSignal, "cancellationSignal");
                    Intrinsics.checkNotNullParameter(callback, "callback");
                    if (cancellationSignal.isCanceled()) {
                        callback.onWriteCancelled();
                        return;
                    }
                    try {
                        ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream = new ParcelFileDescriptor.AutoCloseOutputStream(destination);
                        try {
                            autoCloseOutputStream.write(bytes);
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(autoCloseOutputStream, null);
                            callback.onWriteFinished(new PageRange[]{PageRange.ALL_PAGES});
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(autoCloseOutputStream, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable error) {
                        String message = error.getMessage();
                        if (message == null) {
                            message = "Couldn't prepare the print job.";
                        }
                        callback.onWriteFailed(message);
                    }
                }
            };
            PrintAttributes attributes = new PrintAttributes.Builder().setMediaSize(PrintAttributes.MediaSize.ISO_A4).setResolution(new PrintAttributes.Resolution("unnati-report", "Report", 300, 300)).setMinMargins(new PrintAttributes.Margins(180, 180, 180, 180)).build();
            Intrinsics.checkNotNullExpressionValue(attributes, "build(...)");
            Intrinsics.checkNotNull(printManager.print(StringsKt.take(title, 80), printDocumentAdapter, attributes));
        } catch (Throwable error) {
            MainActivity mainActivity = this;
            String message = error.getMessage();
            if (message == null) {
                message = "Printing isn't available on this phone.";
            }
            Toast.makeText(mainActivity, message, 1).show();
        }
    }

    private final byte[] createPdf(ExportDocument report) {
        BillExportData bill = report.getBill();
        if (bill != null) {
            return createBillPdf(bill);
        }
        return createStyledReportPdf(report);
    }

    /* JADX WARN: Code duplicated, block: B:184:0x0695  */
    /* JADX WARN: Code duplicated, block: B:187:0x069d  */
    /* JADX WARN: Multi-variable type inference failed */
    private final byte[] createStyledReportPdf(ExportDocument report) throws Throwable {
        Ref.ObjectRef canvas;
        float margin;
        float right;
        Paint rulePaint;
        Bitmap logo;
        Paint rulePaint2;
        Ref.IntRef pageNumber;
        Ref.ObjectRef page;
        PdfDocument document;
        Ref.FloatRef y;
        Ref.ObjectRef page2;
        Paint footerPaint;
        ByteArrayOutputStream byteArrayOutputStream;
        Integer numValueOf;
        int i;
        float fCoerceAtLeast;
        int width;
        int height;
        boolean solidHeader;
        Paint footerPaint2;
        float contentWidth;
        Paint.Align align;
        BillTheme theme = billTheme(report.getTemplateId());
        PdfDocument document2 = new PdfDocument();
        float right2 = 595 - 36.0f;
        float contentWidth2 = right2 - 36.0f;
        List<String> columns = report.getColumns();
        if (columns.isEmpty()) {
            columns = CollectionsKt.listOf("Details");
        }
        List<String> list = columns;
        List<String> list2 = list;
        int i2 = 0;
        Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        for (String str : list2) {
            Iterable iterable = list2;
            int i3 = i2;
            arrayList.add(Float.valueOf(new Regex("item|account|party|name|details|description|voucher|category", RegexOption.IGNORE_CASE).containsMatchIn(str) ? 2.2f : new Regex("unit|date|type|code", RegexOption.IGNORE_CASE).containsMatchIn(str) ? 0.9f : 1.15f));
            list2 = iterable;
            i2 = i3;
        }
        List weights = (List) arrayList;
        float weightTotal = RangesKt.coerceAtLeast(CollectionsKt.sumOfFloat(weights), 1.0f);
        int size = list.size();
        float[] columnWidths = new float[size];
        for (int i4 = 0; i4 < size; i4++) {
            columnWidths[i4] = (((Number) weights.get(i4)).floatValue() * contentWidth2) / weightTotal;
        }
        Bitmap logo2 = BitmapFactory.decodeResource(getResources(), R.drawable.brand_logo);
        Typeface regular = Typeface.create("sans-serif", 0);
        Typeface medium = Typeface.create("sans-serif-medium", 0);
        boolean solidHeader2 = SetsKt.setOf((Object[]) new String[]{"classic_blue", "emerald", "indigo"}).contains(report.getTemplateId());
        Paint paint = new Paint(1);
        paint.setColor(Color.rgb(211, 217, 222));
        paint.setStrokeWidth(0.65f);
        Ref.IntRef pageNumber2 = new Ref.IntRef();
        Ref.ObjectRef page3 = new Ref.ObjectRef();
        Ref.ObjectRef canvas2 = new Ref.ObjectRef();
        Ref.FloatRef y2 = new Ref.FloatRef();
        Paint mutedPaint = createStyledReportPdf$paint$default(medium, regular, Color.rgb(99, 107, 115), 7.8f, false, null, 48, null);
        Paint footerPaint3 = createStyledReportPdf$paint$default(medium, regular, Color.rgb(125, 130, 136), 7.1f, false, null, 48, null);
        Regex numericCell = new Regex("^\\s*₹?\\s*-?[\\d,]+(\\.\\d+)?%?\\s*$");
        int i5 = 10;
        try {
            createStyledReportPdf$startPage(pageNumber2, page3, document2, 595, 842, canvas2, report, 36.0f, right2, paint, logo2, solidHeader2, theme, y2, this, contentWidth2, footerPaint3, medium, regular, true);
            Ref.ObjectRef page4 = page3;
            int width2 = 595;
            Paint footerPaint4 = footerPaint3;
            Bitmap logo3 = logo2;
            boolean solidHeader3 = solidHeader2;
            float contentWidth3 = contentWidth2;
            int height2 = 842;
            rulePaint = paint;
            MainActivity mainActivity = this;
            try {
                createStyledReportPdf$drawTableHeader(report, theme, canvas2, 36.0f, y2, right2, list, rulePaint, mainActivity, columnWidths, medium, regular);
                document = document2;
                Ref.IntRef pageNumber3 = pageNumber2;
                Ref.FloatRef y3 = y2;
                canvas = canvas2;
                right = right2;
                margin = 36.0f;
                try {
                    try {
                        if (report.getRows().isEmpty()) {
                            try {
                                T t = canvas.element;
                                Intrinsics.checkNotNull(t);
                                ((Canvas) t).drawText("No records in this report.", 6.0f + 36.0f, y3.element + 17.0f, mutedPaint);
                                pageNumber = pageNumber3;
                                y = y3;
                                logo = logo3;
                                page2 = page4;
                                footerPaint = footerPaint4;
                                page = page2;
                                rulePaint2 = footerPaint;
                                try {
                                    createStyledReportPdf$finishPage(page, canvas, margin, right, rulePaint, pageNumber, rulePaint2, document);
                                    byteArrayOutputStream = new ByteArrayOutputStream();
                                    try {
                                        ByteArrayOutputStream byteArrayOutputStream2 = byteArrayOutputStream;
                                        document.writeTo(byteArrayOutputStream2);
                                        byte[] byteArray = byteArrayOutputStream2.toByteArray();
                                        CloseableKt.closeFinally(byteArrayOutputStream, null);
                                        Intrinsics.checkNotNullExpressionValue(byteArray, "use(...)");
                                        if (page.element != 0) {
                                            createStyledReportPdf$finishPage(page, canvas, margin, right, rulePaint, pageNumber, rulePaint2, document);
                                        }
                                        document.close();
                                        if (logo != null) {
                                            logo.recycle();
                                            Unit unit = Unit.INSTANCE;
                                        }
                                        return byteArray;
                                    } catch (Throwable th) {
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            CloseableKt.closeFinally(byteArrayOutputStream, th);
                                            throw th2;
                                        }
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                pageNumber = pageNumber3;
                                logo = logo3;
                                page = page4;
                                rulePaint2 = footerPaint4;
                            }
                        } else {
                            Paint mutedPaint2 = mutedPaint;
                            try {
                                int i6 = 0;
                                for (Object obj : report.getRows()) {
                                    try {
                                        int i7 = i6 + 1;
                                        if (i6 < 0) {
                                            CollectionsKt.throwIndexOverflow();
                                        }
                                        List list3 = (List) obj;
                                        int i8 = i6;
                                        List<String> list4 = list;
                                        Ref.IntRef pageNumber4 = pageNumber3;
                                        try {
                                            Collection arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list4, i5));
                                            Iterable iterable2 = list4;
                                            int i9 = 0;
                                            for (Object obj2 : iterable2) {
                                                try {
                                                    int i10 = i9 + 1;
                                                    if (i9 < 0) {
                                                        CollectionsKt.throwIndexOverflow();
                                                    }
                                                    int i11 = i9;
                                                    Iterable iterable3 = iterable2;
                                                    Iterable iterable4 = list4;
                                                    Paint paintCreateStyledReportPdf$paint$default = createStyledReportPdf$paint$default(medium, regular, Color.rgb(45, 52, 59), list.size() > 5 ? 7.2f : 8.3f, false, null, 48, null);
                                                    String str2 = (String) CollectionsKt.getOrNull(list3, i11);
                                                    if (str2 == null) {
                                                        str2 = "";
                                                    }
                                                    arrayList2.add(CollectionsKt.take(mainActivity.wrapExportText(str2, paintCreateStyledReportPdf$paint$default, columnWidths[i11] - 8.0f), 2));
                                                    i9 = i10;
                                                    iterable2 = iterable3;
                                                    list4 = iterable4;
                                                } catch (Throwable th5) {
                                                    th = th5;
                                                    page = page4;
                                                    rulePaint2 = footerPaint4;
                                                    pageNumber = pageNumber4;
                                                    logo = logo3;
                                                }
                                            }
                                            List list5 = (List) arrayList2;
                                            Iterator it = list5.iterator();
                                            if (it.hasNext()) {
                                                numValueOf = Integer.valueOf(((List) it.next()).size());
                                                while (it.hasNext()) {
                                                    Integer numValueOf2 = Integer.valueOf(((List) it.next()).size());
                                                    if (numValueOf.compareTo(numValueOf2) < 0) {
                                                        numValueOf = numValueOf2;
                                                    }
                                                }
                                            } else {
                                                numValueOf = null;
                                            }
                                            Integer num = numValueOf;
                                            if (num != null) {
                                                int iIntValue = num.intValue();
                                                i = 1;
                                                fCoerceAtLeast = (RangesKt.coerceAtLeast(iIntValue, 1) * 10.5f) + 10.0f;
                                            } else {
                                                i = 1;
                                                fCoerceAtLeast = 24.0f;
                                            }
                                            float fMax = Math.max(24.0f, fCoerceAtLeast);
                                            if (y3.element + fMax > 778.0f) {
                                                PdfDocument document3 = document;
                                                int width3 = width2;
                                                Bitmap logo4 = logo3;
                                                Ref.ObjectRef page5 = page4;
                                                Paint rulePaint3 = rulePaint;
                                                MainActivity mainActivity2 = mainActivity;
                                                boolean solidHeader4 = solidHeader3;
                                                float margin2 = margin;
                                                float right3 = right;
                                                Ref.ObjectRef canvas3 = canvas;
                                                int height3 = height2;
                                                float contentWidth4 = contentWidth3;
                                                Paint footerPaint5 = footerPaint4;
                                                try {
                                                    createStyledReportPdf$continuePage(pageNumber4, page5, document3, width3, height3, canvas3, report, margin2, right3, rulePaint3, logo4, solidHeader4, theme, y3, mainActivity2, contentWidth4, footerPaint5, medium, regular, list, columnWidths);
                                                    right = right3;
                                                    logo = logo4;
                                                    solidHeader = solidHeader4;
                                                    contentWidth = contentWidth4;
                                                    footerPaint2 = footerPaint5;
                                                    pageNumber = pageNumber4;
                                                    document = document3;
                                                    width = width3;
                                                    height = height3;
                                                    canvas = canvas3;
                                                    margin = margin2;
                                                    rulePaint = rulePaint3;
                                                    page = page5;
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    right = right3;
                                                    logo = logo4;
                                                    pageNumber = pageNumber4;
                                                    document = document3;
                                                    canvas = canvas3;
                                                    margin = margin2;
                                                    rulePaint = rulePaint3;
                                                    page = page5;
                                                    rulePaint2 = footerPaint5;
                                                }
                                            } else {
                                                width = width2;
                                                height = height2;
                                                solidHeader = solidHeader3;
                                                page = page4;
                                                footerPaint2 = footerPaint4;
                                                pageNumber = pageNumber4;
                                                contentWidth = contentWidth3;
                                                logo = logo3;
                                            }
                                            try {
                                                if (i8 % 2 == i) {
                                                    try {
                                                        T t2 = canvas.element;
                                                        Intrinsics.checkNotNull(t2);
                                                        Canvas canvas4 = (Canvas) t2;
                                                        float f = y3.element;
                                                        float f2 = y3.element + fMax;
                                                        Paint paint2 = new Paint(i);
                                                        try {
                                                            paint2.setColor(theme.getSoft());
                                                            Unit unit2 = Unit.INSTANCE;
                                                            float right4 = right;
                                                            float margin3 = margin;
                                                            try {
                                                                canvas4.drawRect(margin3, f, right4, f2, paint2);
                                                            } catch (Throwable th7) {
                                                                th = th7;
                                                                margin = margin3;
                                                                right = right4;
                                                                rulePaint2 = footerPaint2;
                                                            }
                                                        } catch (Throwable th8) {
                                                            th = th8;
                                                            rulePaint2 = footerPaint2;
                                                        }
                                                    } catch (Throwable th9) {
                                                        th = th9;
                                                        rulePaint2 = footerPaint2;
                                                    }
                                                }
                                                float f3 = margin;
                                                try {
                                                    List<String> list6 = list;
                                                    int i12 = 0;
                                                    int i13 = 0;
                                                    for (Object obj3 : list6) {
                                                        int i14 = i13 + 1;
                                                        if (i13 < 0) {
                                                            CollectionsKt.throwIndexOverflow();
                                                        }
                                                        float f4 = f3;
                                                        List list7 = list3;
                                                        String str3 = (String) CollectionsKt.getOrNull(list7, i13);
                                                        if (str3 == null) {
                                                            str3 = "";
                                                        }
                                                        list3 = list7;
                                                        Iterable iterable5 = list6;
                                                        Regex numericCell2 = numericCell;
                                                        try {
                                                            boolean zMatches = numericCell2.matches(str3);
                                                            if (zMatches) {
                                                                try {
                                                                    align = Paint.Align.RIGHT;
                                                                } catch (Throwable th10) {
                                                                    th = th10;
                                                                    rulePaint2 = footerPaint2;
                                                                }
                                                            } else {
                                                                align = Paint.Align.LEFT;
                                                            }
                                                            Paint.Align align2 = align;
                                                            float f5 = zMatches ? (f4 + columnWidths[i13]) - 4.0f : f4 + 4.0f;
                                                            List list8 = list5;
                                                            List list9 = (List) list8.get(i13);
                                                            list5 = list8;
                                                            try {
                                                                float fMax2 = Math.max(1, list9.size()) * 10.5f;
                                                                float f6 = y3.element + ((fMax - fMax2) / 2.0f) + 8.0f;
                                                                List list10 = list9;
                                                                int i15 = 0;
                                                                for (Object obj4 : list10) {
                                                                    int i16 = i15 + 1;
                                                                    if (i15 < 0) {
                                                                        try {
                                                                            CollectionsKt.throwIndexOverflow();
                                                                        } catch (Throwable th11) {
                                                                            th = th11;
                                                                            rulePaint2 = footerPaint2;
                                                                        }
                                                                    }
                                                                    String str4 = (String) obj4;
                                                                    int i17 = i15;
                                                                    float f7 = fMax2;
                                                                    T t3 = canvas.element;
                                                                    Intrinsics.checkNotNull(t3);
                                                                    float f8 = f6;
                                                                    int i18 = i12;
                                                                    int height4 = height;
                                                                    Ref.ObjectRef page6 = page;
                                                                    try {
                                                                        float f9 = f5;
                                                                        ((Canvas) t3).drawText(str4, f9, f8 + (i17 * 10.5f), createStyledReportPdf$paint(medium, regular, Color.rgb(45, 52, 59), list.size() > 5 ? 7.2f : 8.3f, false, align2));
                                                                        f5 = f9;
                                                                        height = height4;
                                                                        align2 = align2;
                                                                        page = page6;
                                                                        i15 = i16;
                                                                        i12 = i18;
                                                                        fMax2 = f7;
                                                                        f6 = f8;
                                                                    } catch (Throwable th12) {
                                                                        th = th12;
                                                                        page = page6;
                                                                        rulePaint2 = footerPaint2;
                                                                    }
                                                                }
                                                                int i19 = i12;
                                                                int height5 = height;
                                                                Ref.ObjectRef page7 = page;
                                                                float f10 = f4 + columnWidths[i13];
                                                                T t4 = canvas.element;
                                                                Intrinsics.checkNotNull(t4);
                                                                Paint rulePaint4 = rulePaint;
                                                                try {
                                                                    ((Canvas) t4).drawLine(f10, y3.element, f10, y3.element + fMax, rulePaint4);
                                                                    i13 = i14;
                                                                    f3 = f10;
                                                                    height = height5;
                                                                    page = page7;
                                                                    list6 = iterable5;
                                                                    numericCell = numericCell2;
                                                                    i12 = i19;
                                                                } catch (Throwable th13) {
                                                                    th = th13;
                                                                    rulePaint = rulePaint4;
                                                                    page = page7;
                                                                    rulePaint2 = footerPaint2;
                                                                }
                                                            } catch (Throwable th14) {
                                                                th = th14;
                                                                rulePaint2 = footerPaint2;
                                                            }
                                                        } catch (Throwable th15) {
                                                            th = th15;
                                                            rulePaint2 = footerPaint2;
                                                        }
                                                    }
                                                    int height6 = height;
                                                    Ref.ObjectRef page8 = page;
                                                    Regex numericCell3 = numericCell;
                                                    y3.element += fMax;
                                                    T t5 = canvas.element;
                                                    Intrinsics.checkNotNull(t5);
                                                    float margin4 = margin;
                                                    float right5 = right;
                                                    Paint rulePaint5 = rulePaint;
                                                    try {
                                                        ((Canvas) t5).drawLine(margin4, y3.element, right5, y3.element, rulePaint5);
                                                        pageNumber3 = pageNumber;
                                                        y3 = y3;
                                                        contentWidth3 = contentWidth;
                                                        mutedPaint2 = mutedPaint2;
                                                        height2 = height6;
                                                        i6 = i7;
                                                        logo3 = logo;
                                                        solidHeader3 = solidHeader;
                                                        page4 = page8;
                                                        footerPaint4 = footerPaint2;
                                                        width2 = width;
                                                        numericCell = numericCell3;
                                                        i5 = 10;
                                                        mainActivity = this;
                                                    } catch (Throwable th16) {
                                                        th = th16;
                                                        margin = margin4;
                                                        right = right5;
                                                        rulePaint = rulePaint5;
                                                        page = page8;
                                                        rulePaint2 = footerPaint2;
                                                    }
                                                } catch (Throwable th17) {
                                                    th = th17;
                                                    rulePaint2 = footerPaint2;
                                                }
                                            } catch (Throwable th18) {
                                                th = th18;
                                                rulePaint2 = footerPaint2;
                                            }
                                        } catch (Throwable th19) {
                                            th = th19;
                                            pageNumber = pageNumber4;
                                            logo = logo3;
                                            page = page4;
                                            rulePaint2 = footerPaint4;
                                        }
                                    } catch (Throwable th20) {
                                        th = th20;
                                        pageNumber = pageNumber3;
                                        logo = logo3;
                                        page = page4;
                                        rulePaint2 = footerPaint4;
                                    }
                                }
                                pageNumber = pageNumber3;
                                y = y3;
                                logo = logo3;
                                page2 = page4;
                                footerPaint = footerPaint4;
                                page = page2;
                                rulePaint2 = footerPaint;
                                createStyledReportPdf$finishPage(page, canvas, margin, right, rulePaint, pageNumber, rulePaint2, document);
                                byteArrayOutputStream = new ByteArrayOutputStream();
                                ByteArrayOutputStream byteArrayOutputStream3 = byteArrayOutputStream;
                                document.writeTo(byteArrayOutputStream3);
                                byte[] byteArray2 = byteArrayOutputStream3.toByteArray();
                                CloseableKt.closeFinally(byteArrayOutputStream, null);
                                Intrinsics.checkNotNullExpressionValue(byteArray2, "use(...)");
                                if (page.element != 0) {
                                    createStyledReportPdf$finishPage(page, canvas, margin, right, rulePaint, pageNumber, rulePaint2, document);
                                }
                                document.close();
                                if (logo != null) {
                                    logo.recycle();
                                    Unit unit3 = Unit.INSTANCE;
                                }
                                return byteArray2;
                            } catch (Throwable th21) {
                                th = th21;
                                pageNumber = pageNumber3;
                                logo = logo3;
                                page = page4;
                                rulePaint2 = footerPaint4;
                            }
                        }
                    } catch (Throwable th22) {
                        th = th22;
                        pageNumber = pageNumber3;
                        logo = logo3;
                        page = page4;
                        rulePaint2 = footerPaint4;
                    }
                } catch (Throwable th23) {
                    th = th23;
                    pageNumber = pageNumber3;
                    logo = logo3;
                    page = page4;
                    rulePaint2 = footerPaint4;
                }
            } catch (Throwable th24) {
                th = th24;
                document = document2;
                logo = logo3;
                pageNumber = pageNumber2;
                rulePaint2 = footerPaint4;
                canvas = canvas2;
                right = right2;
                margin = 36.0f;
                page = page4;
            }
        } catch (Throwable th25) {
            th = th25;
            canvas = canvas2;
            margin = 36.0f;
            right = right2;
            rulePaint = paint;
            logo = logo2;
            rulePaint2 = footerPaint3;
            pageNumber = pageNumber2;
            page = page3;
            document = document2;
        }
        if (page.element != 0) {
            createStyledReportPdf$finishPage(page, canvas, margin, right, rulePaint, pageNumber, rulePaint2, document);
        }
        document.close();
        if (logo != null) {
            logo.recycle();
            Unit unit4 = Unit.INSTANCE;
        }
        throw th;
    }

    static /* synthetic */ Paint createStyledReportPdf$paint$default(Typeface typeface, Typeface typeface2, int i, float f, boolean z, Paint.Align align, int i2, Object obj) {
        if ((i2 & 16) != 0) {
            z = false;
        }
        boolean z2 = z;
        if ((i2 & 32) != 0) {
            align = Paint.Align.LEFT;
        }
        return createStyledReportPdf$paint(typeface, typeface2, i, f, z2, align);
    }

    private static final Paint createStyledReportPdf$paint(Typeface medium, Typeface regular, int color, float size, boolean bold, Paint.Align align) {
        Paint paint = new Paint(1);
        paint.setColor(color);
        paint.setTextSize(size);
        paint.setTypeface(bold ? medium : regular);
        paint.setTextAlign(align);
        return paint;
    }

    private static final void createStyledReportPdf$finishPage(Ref.ObjectRef<PdfDocument.Page> objectRef, Ref.ObjectRef<Canvas> objectRef2, float margin, float right, Paint rulePaint, Ref.IntRef pageNumber, Paint footerPaint, PdfDocument document) {
        float margin2;
        PdfDocument.Page current = objectRef.element;
        if (current == null) {
            return;
        }
        Canvas canvas = objectRef2.element;
        if (canvas != null) {
            margin2 = margin;
            canvas.drawLine(margin2, 811.0f, right, 811.0f, rulePaint);
        } else {
            margin2 = margin;
        }
        Canvas canvas2 = objectRef2.element;
        if (canvas2 != null) {
            canvas2.drawText("UNNATI MARBLE & TILES  ·  Page " + pageNumber.element, margin2, 825.0f, footerPaint);
        }
        document.finishPage(current);
        objectRef.element = null;
        objectRef2.element = null;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0187 A[PHI: r16 r21
      0x0187: PHI (r16v7 'c' android.graphics.Canvas) = (r16v1 'c' android.graphics.Canvas), (r16v4 'c' android.graphics.Canvas), (r16v8 'c' android.graphics.Canvas) binds: [B:33:0x0184, B:22:0x012d, B:16:0x00ee] A[DONT_GENERATE, DONT_INLINE]
      0x0187: PHI (r21v4 'accentFill' android.graphics.Paint) = 
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v5 'accentFill' android.graphics.Paint)
     binds: [B:33:0x0184, B:22:0x012d, B:16:0x00ee] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:40:0x01c1 A[PHI: r16 r21
      0x01c1: PHI (r16v15 'c' android.graphics.Canvas) = 
      (r16v0 'c' android.graphics.Canvas)
      (r16v1 'c' android.graphics.Canvas)
      (r16v2 'c' android.graphics.Canvas)
      (r16v3 'c' android.graphics.Canvas)
      (r16v4 'c' android.graphics.Canvas)
      (r16v6 'c' android.graphics.Canvas)
      (r16v9 'c' android.graphics.Canvas)
      (r16v11 'c' android.graphics.Canvas)
      (r16v16 'c' android.graphics.Canvas)
     binds: [B:37:0x01a2, B:33:0x0184, B:29:0x0166, B:25:0x013b, B:22:0x012d, B:19:0x0100, B:11:0x00bc, B:7:0x008c, B:4:0x007e] A[DONT_GENERATE, DONT_INLINE]
      0x01c1: PHI (r21v6 'accentFill' android.graphics.Paint) = 
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v3 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
     binds: [B:37:0x01a2, B:33:0x0184, B:29:0x0166, B:25:0x013b, B:22:0x012d, B:19:0x0100, B:11:0x00bc, B:7:0x008c, B:4:0x007e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Type inference failed for: r0v5, types: [T, android.graphics.pdf.PdfDocument$Page] */
    /* JADX WARN: Type inference failed for: r0v8, types: [T, android.graphics.Canvas] */
    private static final void createStyledReportPdf$startPage(Ref.IntRef pageNumber, Ref.ObjectRef<PdfDocument.Page> objectRef, PdfDocument document, int width, int height, Ref.ObjectRef<Canvas> objectRef2, ExportDocument $report, float margin, float right, Paint rulePaint, Bitmap logo, boolean solidHeader, BillTheme theme, Ref.FloatRef y, MainActivity this$0, float contentWidth, Paint footerPaint, Typeface medium, Typeface regular, boolean first) {
        Canvas c;
        float f;
        Canvas c2;
        Paint accentFill;
        int i;
        int i2;
        int i3;
        createStyledReportPdf$finishPage(objectRef, objectRef2, margin, right, rulePaint, pageNumber, footerPaint, document);
        pageNumber.element++;
        objectRef.element = document.startPage(new PdfDocument.PageInfo.Builder(width, height, pageNumber.element).create());
        PdfDocument.Page page = objectRef.element;
        Intrinsics.checkNotNull(page);
        objectRef2.element = page.getCanvas();
        Canvas canvas = objectRef2.element;
        Intrinsics.checkNotNull(canvas);
        Canvas c3 = canvas;
        c3.drawColor(-1);
        Paint paint = new Paint(1);
        paint.setColor(theme.getAccent());
        Paint accentFill2 = paint;
        Paint paint2 = new Paint(1);
        paint2.setColor(theme.getSoft());
        String templateId = $report.getTemplateId();
        switch (templateId.hashCode()) {
            case -1905977571:
                c = c3;
                if (templateId.equals("monochrome")) {
                    c.drawRect(0.0f, 0.0f, width, 2.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawLine(f, 111.0f, right, 111.0f, accentFill2);
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -1634062812:
                c = c3;
                if (templateId.equals("emerald")) {
                    c.drawRect(0.0f, 0.0f, width, 112.0f, accentFill2);
                    f = margin;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -1405039131:
                c = c3;
                if (templateId.equals("terracotta")) {
                    c.drawRect(0.0f, 0.0f, 10.0f, 112.0f, accentFill2);
                    f = margin;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -1268786147:
                c = c3;
                if (templateId.equals("forest")) {
                    c.drawRect(0.0f, 0.0f, width, 5.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -1184235822:
                c = c3;
                if (templateId.equals("indigo")) {
                    c.drawRect(0.0f, 0.0f, width, 112.0f, accentFill2);
                    f = margin;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -1177090378:
                c = c3;
                accentFill = accentFill2;
                if (templateId.equals("burgundy")) {
                    c.drawRect(0.0f, 0.0f, width, 112.0f, paint2);
                    c.drawRect(0.0f, 0.0f, 8.0f, 112.0f, accentFill);
                    f = margin;
                    c2 = c;
                } else {
                    accentFill2 = accentFill;
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case -5358617:
                c = c3;
                accentFill = accentFill2;
                if (templateId.equals("classic_blue")) {
                    accentFill2 = accentFill;
                    c.drawRect(0.0f, 0.0f, width, 112.0f, accentFill2);
                    f = margin;
                    c2 = c;
                }
                accentFill2 = accentFill;
                c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                f = margin;
                c2 = c;
                c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                break;
            case 109519257:
                c = c3;
                if (templateId.equals("slate")) {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawLine(f, 111.0f, right, 111.0f, rulePaint);
                } else {
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            case 956385452:
                if (templateId.equals("teal_ledger")) {
                    c3.drawRect(0.0f, 0.0f, width, 9.0f, accentFill2);
                    c3.drawRect(0.0f, 105.0f, width, 108.0f, accentFill2);
                    f = margin;
                    c2 = c3;
                } else {
                    c = c3;
                    c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                    f = margin;
                    c2 = c;
                    c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                }
                break;
            default:
                c = c3;
                c.drawRect(0.0f, 0.0f, width, 3.0f, accentFill2);
                f = margin;
                c2 = c;
                c2.drawRect(f, 108.0f, right, 111.0f, accentFill2);
                break;
        }
        RectF logoBox = new RectF(38.0f, 20.0f, 103.0f, 85.0f);
        Paint paint3 = new Paint(1);
        paint3.setColor(-1);
        Unit unit = Unit.INSTANCE;
        c2.drawRoundRect(logoBox, 4.0f, 4.0f, paint3);
        if (logo != null) {
            c2.drawBitmap(logo, (Rect) null, new RectF(logoBox.left + 3.0f, logoBox.top + 3.0f, logoBox.right - 3.0f, logoBox.bottom - 3.0f), new Paint(3));
        }
        int companyColor = solidHeader ? -1 : theme.getInk();
        if (solidHeader) {
            i = 242;
            i2 = 248;
            i3 = 236;
        } else {
            i = 103;
            i2 = 111;
            i3 = 95;
        }
        int detailColor = Color.rgb(i3, i, i2);
        float center = 337.0f;
        c2.drawText("UNNATI MARBLE & TILES", 337.0f, 35.0f, createStyledReportPdf$paint(medium, regular, companyColor, 15.2f, true, Paint.Align.CENTER));
        Paint addressPaint = createStyledReportPdf$paint$default(medium, regular, detailColor, 7.1f, false, Paint.Align.CENTER, 16, null);
        c2.drawText("KHATA NO-132, PLOT NO-229, KARMKALA, DALTONGANJ, PALAMU", 337.0f, 49.0f, addressPaint);
        c2.drawText("Chhatarpur Palamu  ·  Palamu, Jharkhand, India, 822113", 337.0f, 60.0f, addressPaint);
        c2.drawText("Mobile: +91 7569005335  |  prashantkumarjoyal@gmail.com", 337.0f, 72.0f, addressPaint);
        c2.drawText("GSTIN: 20MGCPS0013D2Z1", 337.0f, 84.0f, addressPaint);
        if (!first) {
            y.element = 137.0f;
            c2.drawText($report.getTitle() + " · continued", f, y.element, createStyledReportPdf$paint$default(medium, regular, theme.getAccent(), 10.5f, true, null, 32, null));
            y.element += 17.0f;
            return;
        }
        y.element = 137.0f;
        Paint titlePaint = createStyledReportPdf$paint$default(medium, regular, theme.getAccent(), 16.2f, true, null, 32, null);
        List listTake = CollectionsKt.take(this$0.wrapExportText($report.getTitle(), titlePaint, contentWidth), 2);
        if (listTake.isEmpty()) {
            listTake = CollectionsKt.listOf("Report");
        }
        List titleLines = listTake;
        Iterator it = titleLines.iterator();
        while (it.hasNext()) {
            c2.drawText((String) it.next(), f, y.element, titlePaint);
            y.element += 19.0f;
            titleLines = titleLines;
            addressPaint = addressPaint;
        }
        Paint subtitlePaint = createStyledReportPdf$paint$default(medium, regular, Color.rgb(82, 89, 97), 8.2f, false, null, 48, null);
        Iterable<String> iterableTake = CollectionsKt.take(this$0.wrapExportText($report.getSubtitle(), subtitlePaint, contentWidth), 3);
        for (String str : iterableTake) {
            Iterable iterable = iterableTake;
            float center2 = center;
            float center3 = y.element;
            c2.drawText(str, f, center3 + 1.0f, subtitlePaint);
            y.element += 12.0f;
            iterableTake = iterable;
            center = center2;
        }
        y.element += 8.0f;
    }

    private static final void createStyledReportPdf$drawTableHeader(ExportDocument $report, BillTheme theme, Ref.ObjectRef<Canvas> objectRef, float margin, Ref.FloatRef y, float right, List<String> list, Paint rulePaint, MainActivity this$0, float[] columnWidths, Typeface medium, Typeface regular) {
        int i = 2;
        int headerFillColor = SetsKt.setOf((Object[]) new String[]{"monochrome", "slate", "marble_gold"}).contains($report.getTemplateId()) ? theme.getSoft() : theme.getAccent();
        Canvas canvas = objectRef.element;
        Intrinsics.checkNotNull(canvas);
        Canvas canvas2 = canvas;
        float f = y.element;
        float f2 = 31.0f;
        float f3 = y.element + 31.0f;
        Paint paint = new Paint(1);
        paint.setColor(headerFillColor);
        Unit unit = Unit.INSTANCE;
        canvas2.drawRect(margin, f, right, f3, paint);
        int labelColor = headerFillColor == theme.getAccent() ? -1 : theme.getInk();
        float x = margin;
        List<String> list2 = list;
        int i2 = 0;
        int i3 = 0;
        for (Object obj : list2) {
            int i4 = i3 + 1;
            if (i3 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            String str = (String) obj;
            float f4 = f2;
            Paint paintCreateStyledReportPdf$paint$default = createStyledReportPdf$paint$default(medium, regular, labelColor, list.size() > 5 ? 7.1f : 8.1f, true, null, 32, null);
            int labelColor2 = labelColor;
            int i5 = 0;
            for (Object obj2 : CollectionsKt.take(this$0.wrapExportText(str, paintCreateStyledReportPdf$paint$default, columnWidths[i3] - 8.0f), i)) {
                int i6 = i5 + 1;
                if (i5 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                int headerFillColor2 = headerFillColor;
                Canvas canvas3 = objectRef.element;
                Intrinsics.checkNotNull(canvas3);
                float x2 = x;
                canvas3.drawText((String) obj2, x2 + 4.0f, y.element + 11.0f + (i5 * 9.0f), paintCreateStyledReportPdf$paint$default);
                i5 = i6;
                i2 = i2;
                headerFillColor = headerFillColor2;
                list2 = list2;
                x = x2;
            }
            x += columnWidths[i3];
            i3 = i4;
            labelColor = labelColor2;
            f2 = f4;
            headerFillColor = headerFillColor;
            i = 2;
        }
        y.element += f2;
        Canvas canvas4 = objectRef.element;
        Intrinsics.checkNotNull(canvas4);
        canvas4.drawLine(margin, y.element, right, y.element, rulePaint);
    }

    private static final void createStyledReportPdf$continuePage(Ref.IntRef pageNumber, Ref.ObjectRef<PdfDocument.Page> objectRef, PdfDocument document, int width, int height, Ref.ObjectRef<Canvas> objectRef2, ExportDocument $report, float margin, float right, Paint rulePaint, Bitmap logo, boolean solidHeader, BillTheme theme, Ref.FloatRef y, MainActivity this$0, float contentWidth, Paint footerPaint, Typeface medium, Typeface regular, List<String> list, float[] columnWidths) {
        createStyledReportPdf$startPage(pageNumber, objectRef, document, width, height, objectRef2, $report, margin, right, rulePaint, logo, solidHeader, theme, y, this$0, contentWidth, footerPaint, medium, regular, false);
        createStyledReportPdf$drawTableHeader($report, theme, objectRef2, margin, y, right, list, rulePaint, this$0, columnWidths, medium, regular);
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 18 */
    /*  JADX ERROR: JadxRuntimeException in pass: BlockProcessor
        jadx.core.utils.exceptions.JadxRuntimeException: Unreachable block: B:233:0x0b19
        	at jadx.core.dex.visitors.blocks.BlockProcessor.checkForUnreachableBlocks(BlockProcessor.java:143)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.processBlocksTree(BlockProcessor.java:58)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.visit(BlockProcessor.java:50)
        */
    private final byte[] createBillPdf(com.unnatimarble.inventory.BillExportData r73) {
        /*
            Method dump skipped, instruction units count: 3236
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unnatimarble.inventory.MainActivity.createBillPdf(com.unnatimarble.inventory.BillExportData):byte[]");
    }

    static /* synthetic */ Paint createBillPdf$paint$118$default(Typeface typeface, Typeface typeface2, int i, float f, boolean z, Paint.Align align, int i2, Object obj) {
        if ((i2 & 16) != 0) {
            z = false;
        }
        boolean z2 = z;
        if ((i2 & 32) != 0) {
            align = Paint.Align.LEFT;
        }
        return createBillPdf$paint$118(typeface, typeface2, i, f, z2, align);
    }

    private static final Paint createBillPdf$paint$118(Typeface medium, Typeface regular, int color, float size, boolean bold, Paint.Align align) {
        Paint paint = new Paint(1);
        paint.setColor(color);
        paint.setTextSize(size);
        paint.setTypeface(bold ? medium : regular);
        paint.setTextAlign(align);
        return paint;
    }

    private static final String createBillPdf$amount(NumberFormat numberFormat, double value) {
        return "₹" + numberFormat.format(value);
    }

    private static final String createBillPdf$quantity(NumberFormat numberFormat, double value) {
        String str = numberFormat.format(value);
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private static final void createBillPdf$finishPage$121(Ref.ObjectRef<PdfDocument.Page> objectRef, Ref.ObjectRef<Canvas> objectRef2, float margin, float contentRight, Paint rulePaint, BillExportData $bill, Ref.IntRef pageNumber, Paint footerPaint, PdfDocument document, Typeface medium, Typeface regular) {
        PdfDocument.Page current = objectRef.element;
        if (current == null) {
            return;
        }
        Canvas canvas = objectRef2.element;
        if (canvas != null) {
            canvas.drawLine(margin, 811.0f, contentRight, 811.0f, rulePaint);
        }
        Canvas canvas2 = objectRef2.element;
        if (canvas2 != null) {
            canvas2.drawText($bill.getSellerName() + "  ·  Page " + pageNumber.element, margin, 825.0f, footerPaint);
        }
        Canvas canvas3 = objectRef2.element;
        if (canvas3 != null) {
            canvas3.drawText(StringsKt.take($bill.getNumber(), 40), contentRight, 825.0f, createBillPdf$paint$118$default(medium, regular, Color.rgb(125, 130, 136), 7.2f, false, Paint.Align.RIGHT, 16, null));
        }
        document.finishPage(current);
        objectRef.element = null;
        objectRef2.element = null;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0221 A[PHI: r6 r9 r16 r21 r28
      0x0221: PHI (r6v21 int) = (r6v1 int), (r6v2 int), (r6v3 int), (r6v5 int), (r6v8 int), (r6v12 int), (r6v14 int), (r6v22 int) binds: [B:46:0x01fc, B:42:0x01dc, B:38:0x01ba, B:35:0x0185, B:27:0x013f, B:19:0x00ee, B:15:0x00b8, B:12:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x0221: PHI (r9v20 java.lang.Object) = 
      (r9v2 java.lang.Object)
      (r9v3 java.lang.Object)
      (r9v4 java.lang.Object)
      (r9v6 java.lang.Object)
      (r9v9 java.lang.Object)
      (r9v13 java.lang.Object)
      (r9v15 java.lang.Object)
      (r9v21 java.lang.Object)
     binds: [B:46:0x01fc, B:42:0x01dc, B:38:0x01ba, B:35:0x0185, B:27:0x013f, B:19:0x00ee, B:15:0x00b8, B:12:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x0221: PHI (r16v27 'c' android.graphics.Canvas) = 
      (r16v0 'c' android.graphics.Canvas)
      (r16v1 'c' android.graphics.Canvas)
      (r16v2 'c' android.graphics.Canvas)
      (r16v4 'c' android.graphics.Canvas)
      (r16v7 'c' android.graphics.Canvas)
      (r16v10 'c' android.graphics.Canvas)
      (r16v12 'c' android.graphics.Canvas)
      (r16v28 'c' android.graphics.Canvas)
     binds: [B:46:0x01fc, B:42:0x01dc, B:38:0x01ba, B:35:0x0185, B:27:0x013f, B:19:0x00ee, B:15:0x00b8, B:12:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x0221: PHI (r21v15 'accentFill' android.graphics.Paint) = 
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v3 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
      (r21v0 'accentFill' android.graphics.Paint)
     binds: [B:46:0x01fc, B:42:0x01dc, B:38:0x01ba, B:35:0x0185, B:27:0x013f, B:19:0x00ee, B:15:0x00b8, B:12:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x0221: PHI (r28v17 'softFill' android.graphics.Paint) = 
      (r28v0 'softFill' android.graphics.Paint)
      (r28v1 'softFill' android.graphics.Paint)
      (r28v2 'softFill' android.graphics.Paint)
      (r28v4 'softFill' android.graphics.Paint)
      (r28v7 'softFill' android.graphics.Paint)
      (r28v11 'softFill' android.graphics.Paint)
      (r28v13 'softFill' android.graphics.Paint)
      (r28v18 'softFill' android.graphics.Paint)
     binds: [B:46:0x01fc, B:42:0x01dc, B:38:0x01ba, B:35:0x0185, B:27:0x013f, B:19:0x00ee, B:15:0x00b8, B:12:0x00a8] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Type inference failed for: r0v5, types: [T, android.graphics.pdf.PdfDocument$Page] */
    /* JADX WARN: Type inference failed for: r0v8, types: [T, android.graphics.Canvas] */
    private static final void createBillPdf$startPage$135(Ref.IntRef pageNumber, Ref.ObjectRef<PdfDocument.Page> objectRef, PdfDocument document, int pageWidth, int pageHeight, Ref.ObjectRef<Canvas> objectRef2, boolean headerSolid, BillTheme theme, BillExportData $bill, float margin, float contentRight, Paint rulePaint, Bitmap logo, Ref.FloatRef y, Paint footerPaint, Typeface medium, Typeface regular, MainActivity this$0, Paint mutedPaint, boolean first) {
        int i;
        int i2;
        int i3;
        Canvas c;
        Object obj;
        Paint softFill;
        int i4;
        Canvas c2;
        Paint softFill2;
        Paint accentFill;
        int i5;
        float headerY;
        createBillPdf$finishPage$121(objectRef, objectRef2, margin, contentRight, rulePaint, $bill, pageNumber, footerPaint, document, medium, regular);
        pageNumber.element++;
        objectRef.element = document.startPage(new PdfDocument.PageInfo.Builder(pageWidth, pageHeight, pageNumber.element).create());
        PdfDocument.Page page = objectRef.element;
        Intrinsics.checkNotNull(page);
        objectRef2.element = page.getCanvas();
        Canvas canvas = objectRef2.element;
        Intrinsics.checkNotNull(canvas);
        Canvas c3 = canvas;
        c3.drawColor(-1);
        int headerText = headerSolid ? -1 : theme.getInk();
        if (headerSolid) {
            i = 242;
            i2 = 248;
            i3 = 236;
        } else {
            i = 103;
            i2 = 111;
            i3 = 95;
        }
        int smallHeader = Color.rgb(i3, i, i2);
        Paint paint = new Paint(1);
        paint.setColor(theme.getAccent());
        Paint accentFill2 = paint;
        Paint paint2 = new Paint(1);
        paint2.setColor(theme.getSoft());
        String templateId = $bill.getTemplateId();
        switch (templateId.hashCode()) {
            case -1905977571:
                c = c3;
                obj = "monochrome";
                softFill = paint2;
                i4 = -1;
                if (templateId.equals(obj)) {
                    c.drawRect(0.0f, 0.0f, pageWidth, 2.0f, accentFill2);
                    c.drawLine(margin, 111.0f, contentRight, 111.0f, accentFill2);
                    Unit unit = Unit.INSTANCE;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit2 = Unit.INSTANCE;
                }
                break;
            case -1634062812:
                c = c3;
                obj = "monochrome";
                softFill = paint2;
                i4 = -1;
                if (templateId.equals("emerald")) {
                    c.drawRect(0.0f, 0.0f, pageWidth, 112.0f, accentFill2);
                    Unit unit3 = Unit.INSTANCE;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit4 = Unit.INSTANCE;
                }
                break;
            case -1405039131:
                c = c3;
                obj = "monochrome";
                softFill = paint2;
                i4 = -1;
                if (templateId.equals("terracotta")) {
                    c.drawRect(0.0f, 0.0f, 10.0f, 112.0f, accentFill2);
                    Unit unit5 = Unit.INSTANCE;
                    c2 = c;
                } else {
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit6 = Unit.INSTANCE;
                }
                break;
            case -1268786147:
                c = c3;
                obj = "monochrome";
                softFill2 = paint2;
                i4 = -1;
                if (templateId.equals("forest")) {
                    c.drawRect(0.0f, 0.0f, pageWidth, 5.0f, accentFill2);
                    softFill = softFill2;
                    c.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit7 = Unit.INSTANCE;
                    c2 = c;
                } else {
                    softFill = softFill2;
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit8 = Unit.INSTANCE;
                }
                break;
            case -1184235822:
                c = c3;
                obj = "monochrome";
                softFill2 = paint2;
                i4 = -1;
                if (templateId.equals("indigo")) {
                    softFill = softFill2;
                    c.drawRect(0.0f, 0.0f, pageWidth, 112.0f, accentFill2);
                    Unit unit9 = Unit.INSTANCE;
                    c2 = c;
                }
                softFill = softFill2;
                c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                c2 = c;
                c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                Unit unit10 = Unit.INSTANCE;
                break;
            case -1177090378:
                c = c3;
                obj = "monochrome";
                accentFill = accentFill2;
                i4 = -1;
                if (templateId.equals("burgundy")) {
                    c.drawRect(0.0f, 0.0f, pageWidth, 112.0f, paint2);
                    c.drawRect(0.0f, 0.0f, 8.0f, 112.0f, accentFill);
                    Unit unit11 = Unit.INSTANCE;
                    softFill = paint2;
                    c2 = c;
                } else {
                    softFill = paint2;
                    accentFill2 = accentFill;
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit12 = Unit.INSTANCE;
                }
                break;
            case -5358617:
                c = c3;
                obj = "monochrome";
                accentFill = accentFill2;
                i4 = -1;
                if (templateId.equals("classic_blue")) {
                    softFill = paint2;
                    accentFill2 = accentFill;
                    c.drawRect(0.0f, 0.0f, pageWidth, 112.0f, accentFill2);
                    Unit unit13 = Unit.INSTANCE;
                    c2 = c;
                }
                softFill = paint2;
                accentFill2 = accentFill;
                c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                c2 = c;
                c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                Unit unit14 = Unit.INSTANCE;
                break;
            case 109519257:
                c = c3;
                if (templateId.equals("slate")) {
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    obj = "monochrome";
                    i4 = -1;
                    c.drawLine(margin, 111.0f, contentRight, 111.0f, rulePaint);
                    Unit unit15 = Unit.INSTANCE;
                    c2 = c;
                    softFill = paint2;
                } else {
                    obj = "monochrome";
                    softFill = paint2;
                    i4 = -1;
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit16 = Unit.INSTANCE;
                }
                break;
            case 956385452:
                if (templateId.equals("teal_ledger")) {
                    c3.drawRect(0.0f, 0.0f, pageWidth, 9.0f, accentFill2);
                    c3.drawRect(0.0f, 105.0f, pageWidth, 108.0f, accentFill2);
                    Unit unit17 = Unit.INSTANCE;
                    obj = "monochrome";
                    softFill = paint2;
                    i4 = -1;
                } else {
                    c = c3;
                    obj = "monochrome";
                    softFill = paint2;
                    i4 = -1;
                    c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                    c2 = c;
                    c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                    Unit unit18 = Unit.INSTANCE;
                }
                break;
            default:
                c = c3;
                obj = "monochrome";
                softFill = paint2;
                i4 = -1;
                c.drawRect(0.0f, 0.0f, pageWidth, 3.0f, accentFill2);
                c2 = c;
                c2.drawRect(margin, 108.0f, contentRight, 111.0f, accentFill2);
                Unit unit19 = Unit.INSTANCE;
                break;
        }
        if (logo != null) {
            c2 = c3;
            RectF logoBox = new RectF(38.0f, 20.0f, 103.0f, 85.0f);
            Paint paint3 = new Paint(1);
            paint3.setColor(i4);
            Unit unit20 = Unit.INSTANCE;
            c2.drawRoundRect(logoBox, 4.0f, 4.0f, paint3);
            i5 = 3;
            c2.drawBitmap(logo, (Rect) null, new RectF(logoBox.left + 3.0f, logoBox.top + 3.0f, logoBox.right - 3.0f, logoBox.bottom - 3.0f), new Paint(3));
        } else {
            c2 = c3;
            i5 = 3;
        }
        Canvas c4 = c2;
        Paint titlePaint = createBillPdf$paint$118(medium, regular, headerText, 15.2f, true, Paint.Align.CENTER);
        c4.drawText(StringsKt.take($bill.getSellerName(), 52), 337.0f, 35.0f, titlePaint);
        Paint addressPaint = createBillPdf$paint$118$default(medium, regular, smallHeader, 7.2f, false, Paint.Align.CENTER, 16, null);
        float headerY2 = 49.0f;
        Iterator it = CollectionsKt.take($bill.getSellerAddress(), i5).iterator();
        while (true) {
            headerY = headerY2;
            if (!it.hasNext()) {
                break;
            }
            Paint titlePaint2 = titlePaint;
            int i6 = 0;
            Iterator it2 = CollectionsKt.take(this$0.wrapExportText((String) it.next(), addressPaint, 452.0f), 1).iterator();
            headerY2 = headerY;
            while (it2.hasNext()) {
                c4.drawText((String) it2.next(), 337.0f, headerY2, addressPaint);
                headerY2 += 10.0f;
                i6 = i6;
            }
            titlePaint = titlePaint2;
        }
        Iterable iterableListOf = CollectionsKt.listOf((Object[]) new String[]{$bill.getSellerPhone(), $bill.getSellerEmail()});
        Collection arrayList = new ArrayList();
        for (Object obj2 : iterableListOf) {
            if (!StringsKt.isBlank((String) obj2)) {
                arrayList.add(obj2);
            }
        }
        String contacts = CollectionsKt.joinToString$default((List) arrayList, "  |  ", null, null, 0, null, null, 62, null);
        if (!StringsKt.isBlank(contacts)) {
            c4.drawText(StringsKt.take(contacts, 100), 337.0f, headerY + 1.0f, addressPaint);
        }
        if (!StringsKt.isBlank($bill.getSellerGstin())) {
            c4.drawText("GSTIN: " + $bill.getSellerGstin(), 337.0f, headerY + 12.0f, addressPaint);
        }
        if (!first) {
            y.element = 132.0f;
            c4.drawText($bill.getDocumentType() + " · continued", margin, y.element, createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 11.0f, true, null, 32, null));
            y.element += 17.0f;
            return;
        }
        y.element = 138.0f;
        Paint documentTitle = createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 17.0f, true, null, 32, null);
        String documentType = $bill.getDocumentType();
        Locale locale = Locale.getDefault();
        Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
        String upperCase = documentType.toUpperCase(locale);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        c4.drawText(upperCase, margin, y.element, documentTitle);
        String number = $bill.getNumber();
        String str = "—";
        if (StringsKt.isBlank(number)) {
            number = "—";
        }
        String date = $bill.getDate();
        if (StringsKt.isBlank(date)) {
            date = "Date not set";
        }
        c4.drawText(((Object) number) + "   ·   " + ((Object) date), contentRight, y.element, createBillPdf$paint$118(medium, regular, theme.getInk(), 9.5f, true, Paint.Align.RIGHT));
        y.element += 14.0f;
        c4.drawLine(margin, y.element, contentRight, y.element, rulePaint);
        RectF panel = new RectF(margin, y.element + 10.0f, contentRight, y.element + 89.0f);
        c4.drawRoundRect(panel, Intrinsics.areEqual($bill.getTemplateId(), obj) ? 0.0f : 7.0f, Intrinsics.areEqual($bill.getTemplateId(), obj) ? 0.0f : 7.0f, softFill);
        float f = 13.0f;
        c4.drawText("BILL TO", margin + 13.0f, y.element + 28.0f, createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 7.4f, true, null, 32, null));
        c4.drawText(StringsKt.take($bill.getAccountName(), 48), margin + 13.0f, y.element + 47.0f, createBillPdf$paint$118$default(medium, regular, theme.getInk(), 11.3f, true, null, 32, null));
        float partyY = y.element + 62.0f;
        Iterable iterableListOf2 = CollectionsKt.listOf((Object[]) new String[]{$bill.getAccountPhone(), $bill.getAccountAddress()});
        Collection arrayList2 = new ArrayList();
        for (Object obj3 : iterableListOf2) {
            float f2 = f;
            if (!StringsKt.isBlank((String) obj3)) {
                arrayList2.add(obj3);
            }
            f = f2;
        }
        float f3 = f;
        int i7 = 0;
        Iterator it3 = ((List) arrayList2).iterator();
        float partyY2 = partyY;
        while (it3.hasNext()) {
            int i8 = i7;
            Iterable iterableTake = CollectionsKt.take(this$0.wrapExportText((String) it3.next(), mutedPaint, 292.0f), 1);
            Iterator it4 = iterableTake.iterator();
            while (it4.hasNext()) {
                c4.drawText((String) it4.next(), margin + f3, partyY2, mutedPaint);
                partyY2 += 11.0f;
                iterableTake = iterableTake;
            }
            i7 = i8;
        }
        float dividerX = 326.0f + margin;
        c4.drawLine(dividerX, panel.top + 11.0f, dividerX, panel.bottom - 11.0f, rulePaint);
        c4.drawText("DOCUMENT NO.", dividerX + f3, y.element + 31.0f, createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 7.0f, true, null, 32, null));
        String number2 = $bill.getNumber();
        if (StringsKt.isBlank(number2)) {
            number2 = "—";
        }
        c4.drawText(StringsKt.take(number2, 30), contentRight - f3, y.element + 45.0f, createBillPdf$paint$118(medium, regular, theme.getInk(), 9.2f, true, Paint.Align.RIGHT));
        c4.drawText("DATE", dividerX + f3, y.element + 64.0f, createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 7.0f, true, null, 32, null));
        String date2 = $bill.getDate();
        if (!StringsKt.isBlank(date2)) {
            str = date2;
        }
        c4.drawText(StringsKt.take(str, 24), contentRight - f3, y.element + 64.0f, createBillPdf$paint$118(medium, regular, theme.getInk(), 8.7f, true, Paint.Align.RIGHT));
        y.element = panel.bottom + 18.0f;
    }

    private static final void createBillPdf$drawTableHeader$138(float contentWidth, BillExportData $bill, BillTheme theme, Ref.ObjectRef<Canvas> objectRef, float margin, Ref.FloatRef y, float contentRight, Typeface medium, Typeface regular) {
        Ref.ObjectRef<Canvas> objectRef2 = objectRef;
        int i = 2;
        float[] columnWidths = {27.0f, 196.0f, 55.0f, 57.0f, 87.0f, contentWidth - 422.0f};
        int fillColor = (Intrinsics.areEqual($bill.getTemplateId(), "monochrome") || Intrinsics.areEqual($bill.getTemplateId(), "slate")) ? theme.getSoft() : theme.getAccent();
        Paint paint = new Paint(1);
        paint.setColor(fillColor);
        Canvas canvas = objectRef2.element;
        Intrinsics.checkNotNull(canvas);
        float f = 25.0f;
        canvas.drawRect(margin, y.element, contentRight, y.element + 25.0f, paint);
        int labelColor = (fillColor != theme.getAccent() || SetsKt.setOf((Object[]) new String[]{"marble_gold", "slate"}).contains($bill.getTemplateId())) ? theme.getInk() : -1;
        Iterable headers = CollectionsKt.listOf((Object[]) new String[]{"#", "Item", "Qty", "Unit", "Rate", "Amount"});
        float x = margin;
        int i2 = 0;
        for (Object obj : headers) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            String str = (String) obj;
            float f2 = columnWidths[i2];
            Paint.Align align = i2 >= i ? Paint.Align.RIGHT : Paint.Align.LEFT;
            float f3 = f;
            float f4 = align == Paint.Align.RIGHT ? (x + f2) - 6.0f : x + 6.0f;
            int fillColor2 = fillColor;
            Canvas canvas2 = objectRef2.element;
            Intrinsics.checkNotNull(canvas2);
            canvas2.drawText(str, f4, y.element + 16.0f, createBillPdf$paint$118(medium, regular, labelColor, 7.5f, true, align));
            x += f2;
            objectRef2 = objectRef;
            i2 = i3;
            fillColor = fillColor2;
            f = f3;
            i = 2;
        }
        y.element += f;
    }

    private static final void createBillPdf$continueTable(Ref.IntRef pageNumber, Ref.ObjectRef<PdfDocument.Page> objectRef, PdfDocument document, int pageWidth, int pageHeight, Ref.ObjectRef<Canvas> objectRef2, boolean headerSolid, BillTheme theme, BillExportData $bill, float margin, float contentRight, Paint rulePaint, Bitmap logo, Ref.FloatRef y, Paint footerPaint, Typeface medium, Typeface regular, MainActivity this$0, Paint mutedPaint, float contentWidth) {
        createBillPdf$startPage$135(pageNumber, objectRef, document, pageWidth, pageHeight, objectRef2, headerSolid, theme, $bill, margin, contentRight, rulePaint, logo, y, footerPaint, medium, regular, this$0, mutedPaint, false);
        createBillPdf$drawTableHeader$138(contentWidth, $bill, theme, objectRef2, margin, y, contentRight, medium, regular);
    }

    private static final void createBillPdf$drawKeyValue(Ref.ObjectRef<Canvas> objectRef, float summaryLeft, Paint mutedPaint, float contentRight, BillTheme theme, Typeface medium, Typeface regular, String label, String value, float top) {
        Canvas canvas = objectRef.element;
        Intrinsics.checkNotNull(canvas);
        canvas.drawText(label, summaryLeft, top, mutedPaint);
        Canvas canvas2 = objectRef.element;
        Intrinsics.checkNotNull(canvas2);
        canvas2.drawText(StringsKt.take(value, 70), contentRight, top, createBillPdf$paint$118$default(medium, regular, theme.getInk(), 8.7f, false, Paint.Align.RIGHT, 16, null));
    }

    private static final void createBillPdf$drawExtra(MainActivity this$0, Paint inkPaint, float contentWidth, Ref.FloatRef y, Ref.ObjectRef<Canvas> objectRef, float margin, BillTheme theme, Paint smallBoldPaint, Ref.IntRef pageNumber, Ref.ObjectRef<PdfDocument.Page> objectRef2, PdfDocument document, int pageWidth, int pageHeight, boolean headerSolid, BillExportData $bill, float contentRight, Paint rulePaint, Bitmap logo, Paint footerPaint, Typeface medium, Typeface regular, Paint mutedPaint, String label, String value) {
        Ref.ObjectRef<Canvas> objectRef3;
        float f;
        if (StringsKt.isBlank(value)) {
            return;
        }
        List<String> listWrapExportText = this$0.wrapExportText(value, inkPaint, contentWidth - 94.0f);
        float needed = Math.max(17.0f, (listWrapExportText.size() * 11.0f) + 6.0f);
        if (y.element + needed <= 785.0f) {
            objectRef3 = objectRef;
            f = margin;
        } else {
            objectRef3 = objectRef;
            f = margin;
            createBillPdf$startPage$135(pageNumber, objectRef2, document, pageWidth, pageHeight, objectRef3, headerSolid, theme, $bill, f, contentRight, rulePaint, logo, y, footerPaint, medium, regular, this$0, mutedPaint, false);
            Canvas canvas = objectRef3.element;
            Intrinsics.checkNotNull(canvas);
            canvas.drawText("Additional details", f, y.element, createBillPdf$paint$118$default(medium, regular, theme.getAccent(), 10.0f, true, null, 32, null));
            y.element += 16.0f;
        }
        Canvas canvas2 = objectRef3.element;
        Intrinsics.checkNotNull(canvas2);
        float f2 = 9.0f;
        canvas2.drawText(label, f, y.element + 9.0f, smallBoldPaint);
        List<String> list = listWrapExportText;
        int i = 0;
        for (Object obj : list) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Canvas canvas3 = objectRef3.element;
            Intrinsics.checkNotNull(canvas3);
            float f3 = f2;
            canvas3.drawText((String) obj, f + 92.0f, y.element + f3 + (i * 11.0f), inkPaint);
            i = i2;
            list = list;
            f2 = f3;
        }
        y.element += needed;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final BillTheme billTheme(String templateId) {
        switch (templateId.hashCode()) {
            case -1905977571:
                if (templateId.equals("monochrome")) {
                    return new BillTheme(Color.parseColor("#30343a"), Color.parseColor("#f3f4f5"), Color.parseColor("#24272b"), "monochrome");
                }
                break;
            case -1634062812:
                if (templateId.equals("emerald")) {
                    return new BillTheme(Color.parseColor("#2f7d4a"), Color.parseColor("#edf7f0"), Color.parseColor("#203b2b"), "emerald");
                }
                break;
            case -1405039131:
                if (templateId.equals("terracotta")) {
                    return new BillTheme(Color.parseColor("#b95838"), Color.parseColor("#fcf0ea"), Color.parseColor("#492b21"), "terracotta");
                }
                break;
            case -1268786147:
                if (templateId.equals("forest")) {
                    return new BillTheme(Color.parseColor("#386c55"), Color.parseColor("#edf5ef"), Color.parseColor("#233b30"), "forest");
                }
                break;
            case -1184235822:
                if (templateId.equals("indigo")) {
                    return new BillTheme(Color.parseColor("#5144a0"), Color.parseColor("#f2f0ff"), Color.parseColor("#29234e"), "indigo");
                }
                break;
            case -1177090378:
                if (templateId.equals("burgundy")) {
                    return new BillTheme(Color.parseColor("#8b2f4a"), Color.parseColor("#faeff2"), Color.parseColor("#402330"), "burgundy");
                }
                break;
            case -5358617:
                if (templateId.equals("classic_blue")) {
                    return new BillTheme(Color.parseColor("#2162dc"), Color.parseColor("#eef4ff"), Color.parseColor("#203258"), "classic");
                }
                break;
            case 109519257:
                if (templateId.equals("slate")) {
                    return new BillTheme(Color.parseColor("#59636e"), Color.parseColor("#f1f3f5"), Color.parseColor("#303840"), "slate");
                }
                break;
            case 956385452:
                if (templateId.equals("teal_ledger")) {
                    return new BillTheme(Color.parseColor("#00838a"), Color.parseColor("#e9f7f6"), Color.parseColor("#17464a"), "ledger");
                }
                break;
        }
        return new BillTheme(Color.parseColor("#b78124"), Color.parseColor("#fbf4e6"), Color.parseColor("#483717"), "marble");
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0134 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:108:0x02c5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:24:0x014a A[Catch: all -> 0x02bc, TRY_ENTER, TRY_LEAVE, TryCatch #6 {all -> 0x02bc, blocks: (B:17:0x0134, B:24:0x014a), top: B:102:0x0134 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x0176  */
    /* JADX WARN: Code duplicated, block: B:31:0x0177 A[Catch: all -> 0x02b0, TRY_LEAVE, TryCatch #0 {all -> 0x02b0, blocks: (B:28:0x015b, B:47:0x01a0, B:48:0x01ac, B:50:0x01b2, B:54:0x01bd, B:31:0x0177), top: B:90:0x015b }] */
    /* JADX WARN: Code duplicated, block: B:34:0x0185 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:36:0x018a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:37:0x018c  */
    /* JADX WARN: Code duplicated, block: B:38:0x018e  */
    /* JADX WARN: Code duplicated, block: B:39:0x0190  */
    /* JADX WARN: Code duplicated, block: B:45:0x019e  */
    /* JADX WARN: Code duplicated, block: B:50:0x01b2 A[Catch: all -> 0x02b0, TRY_LEAVE, TryCatch #0 {all -> 0x02b0, blocks: (B:28:0x015b, B:47:0x01a0, B:48:0x01ac, B:50:0x01b2, B:54:0x01bd, B:31:0x0177), top: B:90:0x015b }] */
    /* JADX WARN: Code duplicated, block: B:58:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:59:0x01e9 A[Catch: all -> 0x02ef, TryCatch #8 {all -> 0x02ef, blocks: (B:56:0x01cf, B:63:0x01fd, B:69:0x021a, B:70:0x024d, B:59:0x01e9, B:72:0x028e, B:79:0x02c5), top: B:106:0x01cf }] */
    /* JADX WARN: Code duplicated, block: B:61:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:63:0x01fd A[Catch: all -> 0x02ef, TRY_LEAVE, TryCatch #8 {all -> 0x02ef, blocks: (B:56:0x01cf, B:63:0x01fd, B:69:0x021a, B:70:0x024d, B:59:0x01e9, B:72:0x028e, B:79:0x02c5), top: B:106:0x01cf }] */
    /* JADX WARN: Code duplicated, block: B:65:0x0206  */
    /* JADX WARN: Code duplicated, block: B:68:0x0218  */
    /* JADX WARN: Code duplicated, block: B:70:0x024d A[Catch: all -> 0x02ef, TryCatch #8 {all -> 0x02ef, blocks: (B:56:0x01cf, B:63:0x01fd, B:69:0x021a, B:70:0x024d, B:59:0x01e9, B:72:0x028e, B:79:0x02c5), top: B:106:0x01cf }] */
    /* JADX WARN: Code duplicated, block: B:92:0x013c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x01ba A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private final byte[] createXlsx(ExportDocument report) throws IOException {
        Throwable th;
        int size;
        StringBuilder sb;
        int i;
        Iterator it;
        BillTheme theme;
        Object next;
        int i2;
        int i3;
        int i4;
        Iterable iterable;
        int i5;
        String str;
        String str2;
        int i6;
        int i7;
        String str3;
        String str4;
        String exportNumber;
        String str5;
        MainActivity mainActivity = this;
        BillTheme theme2 = mainActivity.billTheme(report.getTemplateId());
        String accentHex = createXlsx$colorHex(theme2.getAccent());
        String softHex = createXlsx$colorHex(theme2.getSoft());
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        ZipOutputStream zipOutputStream = new ZipOutputStream(output, Charsets.UTF_8);
        try {
            ZipOutputStream zipOutputStream2 = zipOutputStream;
            int i8 = 0;
            createXlsx$lambda$153$entry(zipOutputStream2, "[Content_Types].xml", "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\">\n  <Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/>\n  <Default Extension=\"xml\" ContentType=\"application/xml\"/>\n  <Override PartName=\"/xl/workbook.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml\"/>\n  <Override PartName=\"/xl/worksheets/sheet1.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml\"/>\n  <Override PartName=\"/xl/styles.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml\"/>\n</Types>");
            createXlsx$lambda$153$entry(zipOutputStream2, "_rels/.rels", "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">\n  <Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument\" Target=\"xl/workbook.xml\"/>\n</Relationships>");
            String strTake = StringsKt.take(report.getTitle(), 31);
            if (StringsKt.isBlank(strTake)) {
                strTake = "Report";
            }
            createXlsx$lambda$153$entry(zipOutputStream2, "xl/workbook.xml", StringsKt.trimIndent("\n                <?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n                <workbook xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\" xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\">\n                  <sheets><sheet name=\"" + mainActivity.xmlEscape(strTake) + "\" sheetId=\"1\" r:id=\"rId1\"/></sheets>\n                </workbook>\n            "));
            createXlsx$lambda$153$entry(zipOutputStream2, "xl/_rels/workbook.xml.rels", "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">\n  <Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet\" Target=\"worksheets/sheet1.xml\"/>\n  <Relationship Id=\"rId2\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles\" Target=\"styles.xml\"/>\n</Relationships>");
            createXlsx$lambda$153$entry(zipOutputStream2, "xl/styles.xml", StringsKt.trimIndent("\n                <?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n                <styleSheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\">\n                  <fonts count=\"4\">\n                    <font><sz val=\"11\"/><name val=\"Calibri\"/></font>\n                    <font><b/><color rgb=\"FFFFFFFF\"/><sz val=\"11\"/><name val=\"Calibri\"/></font>\n                    <font><b/><color rgb=\"FF" + accentHex + "\"/><sz val=\"16\"/><name val=\"Calibri\"/></font>\n                    <font><color rgb=\"FF626B73\"/><sz val=\"10\"/><name val=\"Calibri\"/></font>\n                  </fonts>\n                  <fills count=\"4\">\n                    <fill><patternFill patternType=\"none\"/></fill>\n                    <fill><patternFill patternType=\"gray125\"/></fill>\n                    <fill><patternFill patternType=\"solid\"><fgColor rgb=\"FF" + accentHex + "\"/><bgColor indexed=\"64\"/></patternFill></fill>\n                    <fill><patternFill patternType=\"solid\"><fgColor rgb=\"FF" + softHex + "\"/><bgColor indexed=\"64\"/></patternFill></fill>\n                  </fills>\n                  <borders count=\"2\">\n                    <border><left/><right/><top/><bottom/><diagonal/></border>\n                    <border><left/><right/><top/><bottom style=\"thin\"><color rgb=\"FFD6DCE3\"/></bottom><diagonal/></border>\n                  </borders>\n                  <cellStyleXfs count=\"1\"><xf numFmtId=\"0\" fontId=\"0\" fillId=\"0\" borderId=\"0\"/></cellStyleXfs>\n                  <cellXfs count=\"5\">\n                    <xf numFmtId=\"0\" fontId=\"0\" fillId=\"0\" borderId=\"0\" xfId=\"0\"/>\n                    <xf numFmtId=\"0\" fontId=\"2\" fillId=\"0\" borderId=\"0\" xfId=\"0\" applyFont=\"1\"/>\n                    <xf numFmtId=\"0\" fontId=\"3\" fillId=\"0\" borderId=\"0\" xfId=\"0\" applyFont=\"1\"/>\n                    <xf numFmtId=\"0\" fontId=\"1\" fillId=\"2\" borderId=\"1\" xfId=\"0\" applyFont=\"1\" applyFill=\"1\" applyBorder=\"1\"/>\n                    <xf numFmtId=\"0\" fontId=\"0\" fillId=\"3\" borderId=\"1\" xfId=\"0\" applyFill=\"1\" applyBorder=\"1\"/>\n                  </cellXfs>\n                  <cellStyles count=\"1\"><cellStyle name=\"Normal\" xfId=\"0\" builtinId=\"0\"/></cellStyles>\n                </styleSheet>\n            "));
            List arrayList = new ArrayList();
            arrayList.add(CollectionsKt.listOf(report.getTitle()));
            if (StringsKt.isBlank(report.getSubtitle())) {
                size = arrayList.size();
                arrayList.add(report.getColumns());
                CollectionsKt.addAll(arrayList, report.getRows());
                sb = new StringBuilder();
                sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>");
                sb.append("<worksheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\"><sheetData>");
                i = 0;
                it = arrayList.iterator();
                while (true) {
                    theme = theme2;
                    if (it.hasNext()) {
                        ByteArrayOutputStream output2 = output;
                        sb.append("</sheetData></worksheet>");
                        createXlsx$lambda$153$entry(zipOutputStream2, "xl/worksheets/sheet1.xml", sb.toString());
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(zipOutputStream, null);
                        byte[] byteArray = output2.toByteArray();
                        Intrinsics.checkNotNullExpressionValue(byteArray, "toByteArray(...)");
                        return byteArray;
                    }
                    next = it.next();
                    i2 = i + 1;
                    if (i < 0) {
                        CollectionsKt.throwIndexOverflow();
                        Iterable iterable2 = (List) next;
                        i3 = i + 1;
                        String accentHex2 = accentHex;
                        String softHex2 = softHex;
                        sb.append("<row r=\"" + i3 + "\">");
                        i4 = 1;
                        if (i != 0) {
                            if (!StringsKt.isBlank(report.getSubtitle())) {
                                if (i == size) {
                                    i4 = 3;
                                } else if (i > size) {
                                    i4 = 0;
                                } else {
                                    i4 = 0;
                                }
                            } else if (i == size) {
                                i4 = 3;
                            } else if (i > size) {
                                i4 = 0;
                            } else {
                                i4 = 0;
                            }
                        }
                        iterable = iterable2;
                        i5 = 0;
                        for (Object obj : iterable) {
                            int i9 = i5 + 1;
                            if (i5 < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            str = (String) obj;
                            Iterable iterable3 = iterable;
                            ByteArrayOutputStream output3 = output;
                            str2 = mainActivity.excelColumn(i5 + 1) + i3;
                            if (i == size) {
                                i6 = i3;
                                i7 = i5;
                                str3 = str;
                            } else {
                                i6 = i3;
                                i7 = i5;
                                str3 = (String) CollectionsKt.getOrNull(report.getColumns(), i7);
                                if (str3 == null) {
                                    str3 = "";
                                }
                            }
                            if (i > size) {
                                str4 = str;
                                exportNumber = mainActivity.parseExportNumber(str4, str3);
                            } else {
                                str4 = str;
                                exportNumber = null;
                            }
                            str5 = exportNumber;
                            int i10 = i8;
                            if (str5 == null) {
                                sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\" t=\"inlineStr\"><is><t xml:space=\"preserve\">" + mainActivity.xmlEscape(str4) + "</t></is></c>");
                            } else {
                                sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\"><v>" + str5 + "</v></c>");
                            }
                            mainActivity = this;
                            i5 = i9;
                            iterable = iterable3;
                            output = output3;
                            i3 = i6;
                            i8 = i10;
                            arrayList = arrayList;
                        }
                        sb.append("</row>");
                        mainActivity = this;
                        theme2 = theme;
                        i = i2;
                        accentHex = accentHex2;
                        softHex = softHex2;
                        output = output;
                        i8 = i8;
                        arrayList = arrayList;
                    } else {
                        Iterable iterable4 = (List) next;
                        i3 = i + 1;
                        String accentHex3 = accentHex;
                        String softHex3 = softHex;
                        sb.append("<row r=\"" + i3 + "\">");
                        i4 = 1;
                        if (i != 0) {
                            if (!StringsKt.isBlank(report.getSubtitle())) {
                                if (i == size) {
                                    i4 = 3;
                                } else if (i > size) {
                                    i4 = 0;
                                } else {
                                    i4 = 0;
                                }
                            } else if (i == size) {
                                i4 = 3;
                            } else if (i > size) {
                                i4 = 0;
                            } else {
                                i4 = 0;
                            }
                        }
                        iterable = iterable4;
                        i5 = 0;
                        while (r26.hasNext()) {
                            int i11 = i5 + 1;
                            if (i5 < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            str = (String) obj;
                            Iterable iterable5 = iterable;
                            ByteArrayOutputStream output4 = output;
                            str2 = mainActivity.excelColumn(i5 + 1) + i3;
                            if (i == size) {
                                i6 = i3;
                                i7 = i5;
                                str3 = str;
                            } else {
                                i6 = i3;
                                i7 = i5;
                                str3 = (String) CollectionsKt.getOrNull(report.getColumns(), i7);
                                if (str3 == null) {
                                    str3 = "";
                                }
                            }
                            if (i > size) {
                                str4 = str;
                                exportNumber = mainActivity.parseExportNumber(str4, str3);
                            } else {
                                str4 = str;
                                exportNumber = null;
                            }
                            str5 = exportNumber;
                            int i12 = i8;
                            if (str5 == null) {
                                sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\" t=\"inlineStr\"><is><t xml:space=\"preserve\">" + mainActivity.xmlEscape(str4) + "</t></is></c>");
                            } else {
                                sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\"><v>" + str5 + "</v></c>");
                            }
                            mainActivity = this;
                            i5 = i11;
                            iterable = iterable5;
                            output = output4;
                            i3 = i6;
                            i8 = i12;
                            arrayList = arrayList;
                        }
                        sb.append("</row>");
                        mainActivity = this;
                        theme2 = theme;
                        i = i2;
                        accentHex = accentHex3;
                        softHex = softHex3;
                        output = output;
                        i8 = i8;
                        arrayList = arrayList;
                    }
                    th = th;
                }
            } else {
                try {
                    arrayList.add(CollectionsKt.listOf(report.getSubtitle()));
                    size = arrayList.size();
                    arrayList.add(report.getColumns());
                    CollectionsKt.addAll(arrayList, report.getRows());
                    sb = new StringBuilder();
                    sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>");
                    sb.append("<worksheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\"><sheetData>");
                    i = 0;
                    it = arrayList.iterator();
                    while (true) {
                        theme = theme2;
                        if (it.hasNext()) {
                            ByteArrayOutputStream output5 = output;
                            sb.append("</sheetData></worksheet>");
                            createXlsx$lambda$153$entry(zipOutputStream2, "xl/worksheets/sheet1.xml", sb.toString());
                            Unit unit2 = Unit.INSTANCE;
                            CloseableKt.closeFinally(zipOutputStream, null);
                            byte[] byteArray2 = output5.toByteArray();
                            Intrinsics.checkNotNullExpressionValue(byteArray2, "toByteArray(...)");
                            return byteArray2;
                        }
                        try {
                            next = it.next();
                            i2 = i + 1;
                            if (i < 0) {
                                try {
                                    CollectionsKt.throwIndexOverflow();
                                    Iterable iterable6 = (List) next;
                                    i3 = i + 1;
                                    String accentHex4 = accentHex;
                                    try {
                                        String softHex4 = softHex;
                                        try {
                                            sb.append("<row r=\"" + i3 + "\">");
                                            i4 = 1;
                                            if (i != 0) {
                                                if (!StringsKt.isBlank(report.getSubtitle()) && i == 1) {
                                                    i4 = 2;
                                                } else if (i == size) {
                                                    i4 = 3;
                                                } else if (i > size || (i - size) % 2 != 0) {
                                                    i4 = 0;
                                                } else {
                                                    i4 = 4;
                                                }
                                            }
                                            iterable = iterable6;
                                            i5 = 0;
                                            while (r26.hasNext()) {
                                                int i13 = i5 + 1;
                                                if (i5 < 0) {
                                                    try {
                                                        CollectionsKt.throwIndexOverflow();
                                                    } catch (Throwable th2) {
                                                        th = th2;
                                                    }
                                                }
                                                str = (String) obj;
                                                Iterable iterable7 = iterable;
                                                ByteArrayOutputStream output6 = output;
                                                try {
                                                    str2 = mainActivity.excelColumn(i5 + 1) + i3;
                                                    if (i == size) {
                                                        i6 = i3;
                                                        i7 = i5;
                                                        str3 = str;
                                                    } else {
                                                        i6 = i3;
                                                        i7 = i5;
                                                        str3 = (String) CollectionsKt.getOrNull(report.getColumns(), i7);
                                                        if (str3 == null) {
                                                            str3 = "";
                                                        }
                                                    }
                                                    if (i > size) {
                                                        str4 = str;
                                                        exportNumber = mainActivity.parseExportNumber(str4, str3);
                                                    } else {
                                                        str4 = str;
                                                        exportNumber = null;
                                                    }
                                                    str5 = exportNumber;
                                                    int i14 = i8;
                                                    if (str5 == null) {
                                                        sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\" t=\"inlineStr\"><is><t xml:space=\"preserve\">" + mainActivity.xmlEscape(str4) + "</t></is></c>");
                                                    } else {
                                                        sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\"><v>" + str5 + "</v></c>");
                                                    }
                                                    mainActivity = this;
                                                    i5 = i13;
                                                    iterable = iterable7;
                                                    output = output6;
                                                    i3 = i6;
                                                    i8 = i14;
                                                    arrayList = arrayList;
                                                } catch (Throwable th3) {
                                                    th = th3;
                                                }
                                            }
                                            sb.append("</row>");
                                            mainActivity = this;
                                            theme2 = theme;
                                            i = i2;
                                            accentHex = accentHex4;
                                            softHex = softHex4;
                                            output = output;
                                            i8 = i8;
                                            arrayList = arrayList;
                                        } catch (Throwable th4) {
                                            th = th4;
                                        }
                                    } catch (Throwable th5) {
                                        th = th5;
                                    }
                                } catch (Throwable th6) {
                                    th = th6;
                                }
                            } else {
                                Iterable iterable8 = (List) next;
                                i3 = i + 1;
                                String accentHex5 = accentHex;
                                String softHex5 = softHex;
                                sb.append("<row r=\"" + i3 + "\">");
                                i4 = 1;
                                if (i != 0) {
                                    if (!StringsKt.isBlank(report.getSubtitle())) {
                                        if (i == size) {
                                            i4 = 3;
                                        } else if (i > size) {
                                            i4 = 0;
                                        } else {
                                            i4 = 0;
                                        }
                                    } else if (i == size) {
                                        i4 = 3;
                                    } else if (i > size) {
                                        i4 = 0;
                                    } else {
                                        i4 = 0;
                                    }
                                }
                                iterable = iterable8;
                                i5 = 0;
                                while (r26.hasNext()) {
                                    int i15 = i5 + 1;
                                    if (i5 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    str = (String) obj;
                                    Iterable iterable9 = iterable;
                                    ByteArrayOutputStream output7 = output;
                                    str2 = mainActivity.excelColumn(i5 + 1) + i3;
                                    if (i == size) {
                                        i6 = i3;
                                        i7 = i5;
                                        str3 = str;
                                    } else {
                                        i6 = i3;
                                        i7 = i5;
                                        str3 = (String) CollectionsKt.getOrNull(report.getColumns(), i7);
                                        if (str3 == null) {
                                            str3 = "";
                                        }
                                    }
                                    if (i > size) {
                                        str4 = str;
                                        exportNumber = mainActivity.parseExportNumber(str4, str3);
                                    } else {
                                        str4 = str;
                                        exportNumber = null;
                                    }
                                    str5 = exportNumber;
                                    int i16 = i8;
                                    if (str5 == null) {
                                        sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\" t=\"inlineStr\"><is><t xml:space=\"preserve\">" + mainActivity.xmlEscape(str4) + "</t></is></c>");
                                    } else {
                                        sb.append("<c r=\"" + str2 + "\" s=\"" + i4 + "\"><v>" + str5 + "</v></c>");
                                    }
                                    mainActivity = this;
                                    i5 = i15;
                                    iterable = iterable9;
                                    output = output7;
                                    i3 = i6;
                                    i8 = i16;
                                    arrayList = arrayList;
                                }
                                sb.append("</row>");
                                mainActivity = this;
                                theme2 = theme;
                                i = i2;
                                accentHex = accentHex5;
                                softHex = softHex5;
                                output = output;
                                i8 = i8;
                                arrayList = arrayList;
                            }
                        } catch (Throwable th7) {
                            th = th7;
                        }
                        th = th3;
                    }
                } catch (Throwable th8) {
                    th = th8;
                }
            }
        } catch (Throwable th9) {
            th = th9;
        }
        try {
            throw th;
        } catch (Throwable th10) {
            CloseableKt.closeFinally(zipOutputStream, th);
            throw th10;
        }
    }

    private static final String createXlsx$colorHex(int value) {
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.ROOT, "%06X", Arrays.copyOf(new Object[]{Integer.valueOf(16777215 & value)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private static final void createXlsx$lambda$153$entry(ZipOutputStream $zip, String name, String content) throws IOException {
        $zip.putNextEntry(new ZipEntry(name));
        byte[] bytes = content.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        $zip.write(bytes);
        $zip.closeEntry();
    }

    private final byte[] createJpeg(ExportDocument report) {
        return createPdfPreviewJpeg(createPdf(report));
    }

    private final byte[] createPdfPreviewJpeg(byte[] pdfBytes) throws Throwable {
        Throwable th;
        Throwable th2;
        File pdfFile = new File(getCacheDir(), "bill-preview-" + UUID.randomUUID() + ".pdf");
        try {
            try {
                FilesKt.writeBytes(pdfFile, pdfBytes);
                ParcelFileDescriptor parcelFileDescriptorOpen = ParcelFileDescriptor.open(pdfFile, 268435456);
                try {
                    try {
                        PdfRenderer pdfRenderer = new PdfRenderer(parcelFileDescriptorOpen);
                        try {
                            PdfRenderer pdfRenderer2 = pdfRenderer;
                            PdfRenderer.Page pageOpenPage = pdfRenderer2.openPage(0);
                            Intrinsics.checkNotNullExpressionValue(pageOpenPage, "openPage(...)");
                            try {
                                try {
                                    int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((1080 * pageOpenPage.getHeight()) / pageOpenPage.getWidth()), 1);
                                    Bitmap bitmapCreateBitmap = Bitmap.createBitmap(1080, iCoerceAtLeast, Bitmap.Config.ARGB_8888);
                                    Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
                                    pageOpenPage.render(bitmapCreateBitmap, null, null, 1);
                                    if (pdfRenderer2.getPageCount() > 1) {
                                        Canvas canvas = new Canvas(bitmapCreateBitmap);
                                        Paint paint = new Paint(1);
                                        paint.setColor(-1);
                                        canvas.drawRect(0.0f, iCoerceAtLeast - 45.0f, 1080, iCoerceAtLeast, paint);
                                        String str = "Page 1 preview · Full PDF has " + pdfRenderer2.getPageCount() + " pages";
                                        float f = iCoerceAtLeast - 16.0f;
                                        try {
                                            Paint paint2 = new Paint(1);
                                            paint2.setColor(-12303292);
                                            paint2.setTextSize(24.0f);
                                            Unit unit = Unit.INSTANCE;
                                            canvas.drawText(str, 34.0f, f, paint2);
                                        } catch (Throwable th3) {
                                            th = th3;
                                            pageOpenPage.close();
                                            throw th;
                                        }
                                    }
                                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                    try {
                                        ByteArrayOutputStream byteArrayOutputStream2 = byteArrayOutputStream;
                                        bitmapCreateBitmap.compress(Bitmap.CompressFormat.JPEG, 90, byteArrayOutputStream2);
                                        bitmapCreateBitmap.recycle();
                                        byte[] byteArray = byteArrayOutputStream2.toByteArray();
                                        CloseableKt.closeFinally(byteArrayOutputStream, null);
                                        Intrinsics.checkNotNullExpressionValue(byteArray, "use(...)");
                                        pageOpenPage.close();
                                        AutoCloseableKt.closeFinally(pdfRenderer, null);
                                        CloseableKt.closeFinally(parcelFileDescriptorOpen, null);
                                        pdfFile.delete();
                                        return byteArray;
                                    } catch (Throwable th4) {
                                        try {
                                            throw th4;
                                        } catch (Throwable th5) {
                                            CloseableKt.closeFinally(byteArrayOutputStream, th4);
                                            throw th5;
                                        }
                                    }
                                } catch (Throwable th6) {
                                    th = th6;
                                }
                            } catch (Throwable th7) {
                                th2 = th7;
                                try {
                                    throw th2;
                                } catch (Throwable th8) {
                                    AutoCloseableKt.closeFinally(pdfRenderer, th2);
                                    throw th8;
                                }
                            }
                        } catch (Throwable th9) {
                            th2 = th9;
                        }
                    } catch (Throwable th10) {
                        th = th10;
                        try {
                            throw th;
                        } catch (Throwable th11) {
                            CloseableKt.closeFinally(parcelFileDescriptorOpen, th);
                            throw th11;
                        }
                    }
                } catch (Throwable th12) {
                    th = th12;
                    throw th;
                }
            } catch (Throwable th13) {
                th = th13;
                pdfFile.delete();
                throw th;
            }
        } catch (Throwable th14) {
            th = th14;
            pdfFile = pdfFile;
            pdfFile.delete();
            throw th;
        }
    }

    private final List<String> wrapExportText(String value, Paint paint, float maxWidth) {
        if (StringsKt.isBlank(value)) {
            return CollectionsKt.emptyList();
        }
        Iterable iterableSplit = new Regex("\\s+").split(value, 0);
        Collection arrayList = new ArrayList();
        Iterator it = iterableSplit.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((String) next).length() > 0) {
                arrayList.add(next);
            }
        }
        Iterable<String> words = (List) arrayList;
        List lines = new ArrayList();
        StringBuilder sb = new StringBuilder();
        for (String str : words) {
            String str2 = sb.length() == 0 ? str : ((Object) sb) + " " + str;
            if (paint.measureText(str2) > maxWidth) {
                if (!(sb.length() == 0)) {
                    lines.add(sb.toString());
                    sb = new StringBuilder(str);
                }
            }
            sb = new StringBuilder(str2);
        }
        if (sb.length() > 0) {
            lines.add(sb.toString());
        }
        List listListOf = lines;
        if (listListOf.isEmpty()) {
            listListOf = CollectionsKt.listOf(value);
        }
        return listListOf;
    }

    private final String xmlEscape(String value) {
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(value, "&", "&amp;", false, 4, (Object) null), "<", "&lt;", false, 4, (Object) null), ">", "&gt;", false, 4, (Object) null);
    }

    private final String excelColumn(int index) {
        StringBuilder result = new StringBuilder();
        for (int number = index; number > 0; number = (number - 1) / 26) {
            int remainder = (number - 1) % 26;
            result.insert(0, (char) (remainder + 65));
        }
        String string = result.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private final String parseExportNumber(String value, String columnName) {
        Double doubleOrNull;
        boolean numericColumn = new Regex("amount|quantity|qty|price|value|balance|tax|total|profit|stock|sales|cost|purchase|revenue|receivable|payable|due", RegexOption.IGNORE_CASE).containsMatchIn(columnName);
        if (!numericColumn) {
            return null;
        }
        String normalized = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.removePrefix(StringsKt.trim((CharSequence) value).toString(), (CharSequence) "₹"), ",", "", false, 4, (Object) null)).toString();
        if (!new Regex("-?\\d+(\\.\\d+)?([eE][+-]?\\d+)?").matches(normalized) || (doubleOrNull = StringsKt.toDoubleOrNull(normalized)) == null) {
            return null;
        }
        if (!(Math.abs(doubleOrNull.doubleValue()) <= Double.MAX_VALUE)) {
            doubleOrNull = null;
        }
        if (doubleOrNull != null) {
            return doubleOrNull.toString();
        }
        return null;
    }
}
