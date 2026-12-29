package com.unnatimarble.inventory;

import android.webkit.JavascriptInterface;
import com.unnatimarble.inventory.backend.Backend;
import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b'\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0003\b\u0002\u0018\u00002\u00020\u0001:\u0001TB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0007J(\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\fH\u0007J\b\u0010\u0013\u001a\u00020\nH\u0007J\b\u0010\u0014\u001a\u00020\nH\u0007J\u0010\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\fH\u0007J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\fH\u0007J\u0010\u0010\u0018\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\fH\u0007J\u0018\u0010\u0019\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\f2\u0006\u0010\u001a\u001a\u00020\fH\u0007J,\u0010\u001b\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\f2\u0006\u0010\u001c\u001a\u00020\f2\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001eH\u0002J\u0010\u0010!\u001a\u00020\n2\u0006\u0010\"\u001a\u00020\fH\u0007J\u0010\u0010#\u001a\u00020\n2\u0006\u0010$\u001a\u00020\fH\u0007J\b\u0010%\u001a\u00020\nH\u0007J\u0010\u0010&\u001a\u00020\n2\u0006\u0010'\u001a\u00020(H\u0007J\u0010\u0010)\u001a\u00020\n2\u0006\u0010*\u001a\u00020\u0011H\u0007J\u0010\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\fH\u0007J \u0010-\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010.\u001a\u00020\fH\u0007J \u0010/\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u00100\u001a\u00020\fH\u0007J0\u00101\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u00102\u001a\u00020\f2\u0006\u00103\u001a\u00020\f2\u0006\u00104\u001a\u00020\fH\u0007J\b\u00105\u001a\u00020\fH\u0007J\u0010\u00106\u001a\u00020\n2\u0006\u00107\u001a\u00020\fH\u0007J\b\u00108\u001a\u00020\nH\u0007J\u0010\u00109\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\fH\u0007J\u0010\u0010:\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\fH\u0007J\u0010\u0010;\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\fH\u0007J\u0018\u0010<\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010=\u001a\u00020(H\u0007J\u0018\u0010>\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u00103\u001a\u00020\fH\u0007J \u0010?\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010=\u001a\u00020(2\u0006\u00103\u001a\u00020\fH\u0007J\u0018\u0010@\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010=\u001a\u00020(H\u0007J\u0010\u0010A\u001a\u00020\n2\u0006\u0010B\u001a\u00020\fH\u0007J\u0010\u0010C\u001a\u00020\n2\u0006\u0010B\u001a\u00020\fH\u0007J\b\u0010D\u001a\u00020\nH\u0007J\b\u0010E\u001a\u00020\nH\u0007J\b\u0010F\u001a\u00020\nH\u0007J \u0010G\u001a\u00020\n2\u0006\u0010H\u001a\u00020\f2\u0006\u0010I\u001a\u00020\f2\u0006\u0010J\u001a\u00020\fH\u0007J\u0018\u0010K\u001a\u00020\n2\u0006\u0010I\u001a\u00020\f2\u0006\u0010J\u001a\u00020\fH\u0007J*\u0010L\u001a\u00020\n2\b\u0010H\u001a\u0004\u0018\u00010\f2\u0006\u0010I\u001a\u00020\f2\u0006\u0010J\u001a\u00020\f2\u0006\u0010M\u001a\u00020\u0011H\u0002J\u0010\u0010N\u001a\u00020\f2\u0006\u0010O\u001a\u00020PH\u0002J\u0018\u0010Q\u001a\u00020R2\u0006\u0010S\u001a\u00020R2\u0006\u0010\u0012\u001a\u00020RH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006U"}, d2 = {"Lcom/unnatimarble/inventory/NativeAuthBridge;", "", "activity", "Lcom/unnatimarble/inventory/MainActivity;", "<init>", "(Lcom/unnatimarble/inventory/MainActivity;)V", "cloudSyncQueue", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "notifySalesOrder", "", "json", "", "salesOrderApprovalResult", "orderId", "branchId", "success", "", "message", "openPrivacyPolicy", "openAccountDeletion", "deleteAccount", "userId", "loadWorkspace", "createWorkspaceInvite", "joinWorkspace", "code", "workspaceRequest", "operation", "request", "Lkotlin/Function1;", "Lcom/unnatimarble/inventory/backend/Backend;", "Lorg/json/JSONObject;", "shareText", "text", "openExportMenu", "reportJson", "pickSalesOrderAttachment", "pickItemPhotos", "maxCount", "", "setProductFormMode", "enabled", "deleteSalesOrderAttachment", "id", "loadBranchCloudData", "localSnapshotJson", "checkBranchCloudData", "knownRevisionsJson", "saveCloudData", "dataKey", "jsonText", "token", "getStartupState", "saveRole", "role", "markQuickSetupOffered", "verifyAdminAccessCode", "loadBranchProducts", "loadBranchStock", "loadBranchProductPhotos", "productId", "createBranchProduct", "updateBranchProduct", "deleteBranchProduct", "savePasscode", QuickLogin.METHOD_PASSCODE, "verifyPasscode", "enableFingerprint", "unlockFingerprint", "useAccountPassword", "registerPassword", "name", "identifier", "password", "loginPassword", "performPasswordAuth", "created", "passwordError", "error", "", "hmac", "", "key", "PasswordAuthResult", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final class NativeAuthBridge {
    private final MainActivity activity;
    private final ExecutorService cloudSyncQueue;

    public NativeAuthBridge(MainActivity activity) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        this.activity = activity;
        this.cloudSyncQueue = Executors.newSingleThreadExecutor();
    }

    @JavascriptInterface
    public final void notifySalesOrder(String json) {
        Intrinsics.checkNotNullParameter(json, "json");
        this.activity.requestSalesOrderNotification$app(json);
    }

    @JavascriptInterface
    public final void salesOrderApprovalResult(String orderId, String branchId, boolean success, String message) {
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(message, "message");
        this.activity.salesOrderApprovalResult$app(orderId, branchId, success, message);
    }

    @JavascriptInterface
    public final void openPrivacyPolicy() {
        this.activity.openPrivacyPolicy$app();
    }

    @JavascriptInterface
    public final void openAccountDeletion() {
        this.activity.openAccountDeletion$app();
    }

    @JavascriptInterface
    public final void deleteAccount(String userId) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Backend backend = Backend.INSTANCE.get(this.activity);
        if (!StringsKt.isBlank(userId)) {
            Backend.User user = backend.getUser();
            if (Intrinsics.areEqual(user != null ? Long.valueOf(user.getId()).toString() : null, userId)) {
                backend.deleteAccount(new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda26
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return NativeAuthBridge.deleteAccount$lambda$1(this.f$0, (Result) obj);
                    }
                });
                return;
            }
        }
        this.activity.accountDeletionResult$app(false, "Log in again to delete this account.");
    }

    static final Unit deleteAccount$lambda$1(NativeAuthBridge this$0, Result result) {
        String message;
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result.getValue());
        if (thM11exceptionOrNullimpl == null) {
            message = null;
        } else if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
            message = "Connect to the internet to delete this account.";
        } else {
            message = thM11exceptionOrNullimpl instanceof Backend.SignInRequired ? "Log in again to delete this account." : "Couldn't delete this account. Try again.";
        }
        if (message == null) {
            message = "";
        }
        this$0.activity.accountDeletionResult$app(Result.m15isSuccessimpl(result.getValue()), message);
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void loadWorkspace(String userId) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        workspaceRequest(userId, "load", new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return NativeAuthBridge.loadWorkspace$lambda$2((Backend) obj);
            }
        });
    }

    static final JSONObject loadWorkspace$lambda$2(Backend backend) {
        Intrinsics.checkNotNullParameter(backend, "backend");
        Object obj = backend.get("/api/workspace");
        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) obj;
    }

    @JavascriptInterface
    public final void createWorkspaceInvite(String userId) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        workspaceRequest(userId, "invite", new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda10
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return NativeAuthBridge.createWorkspaceInvite$lambda$3((Backend) obj);
            }
        });
    }

    static final JSONObject createWorkspaceInvite$lambda$3(Backend backend) {
        Intrinsics.checkNotNullParameter(backend, "backend");
        Object objPost = backend.post("/api/workspace/invite", new JSONObject());
        Intrinsics.checkNotNull(objPost, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) objPost;
    }

    @JavascriptInterface
    public final void joinWorkspace(String userId, final String code) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(code, "code");
        if (code.length() > 80) {
            this.activity.workspaceResult$app(userId, "join", "{}", "Enter the 20-character join code.");
        } else {
            workspaceRequest(userId, "join", new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.joinWorkspace$lambda$4(code, (Backend) obj);
                }
            });
        }
    }

    static final JSONObject joinWorkspace$lambda$4(String $code, Backend backend) {
        Intrinsics.checkNotNullParameter(backend, "backend");
        Object objPost = backend.post("/api/workspace/join", new JSONObject().put("code", $code));
        Intrinsics.checkNotNull(objPost, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) objPost;
    }

    private final void workspaceRequest(final String userId, final String operation, final Function1<? super Backend, ? extends JSONObject> request) {
        if (StringsKt.isBlank(userId)) {
            this.activity.workspaceResult$app(userId, operation, "{}", "Log in again to manage the shared workspace.");
        } else {
            this.cloudSyncQueue.execute(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    NativeAuthBridge.workspaceRequest$lambda$7(this.f$0, userId, operation, request);
                }
            });
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:50:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:53:0x00c9  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    static final void workspaceRequest$lambda$7(NativeAuthBridge this$0, String $userId, String $operation, Function1 $request) {
        Object result;
        String str;
        Backend backend = Backend.INSTANCE.get(this$0.activity);
        String message = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            Backend.User user = backend.getUser();
            if (!Intrinsics.areEqual(user != null ? Long.valueOf(user.getId()).toString() : null, $userId)) {
                throw new Backend.SignInRequired();
            }
            result = Result.m8constructorimpl(((JSONObject) $request.invoke(backend)).toString());
            Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
            if (thM11exceptionOrNullimpl != null) {
                if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                    str = "Connect to the internet to manage the shared workspace.";
                } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                    str = "Log in again to manage the shared workspace.";
                } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
                    String error = ((Backend.ServerError) thM11exceptionOrNullimpl).getError();
                    switch (error.hashCode()) {
                        case -2109107419:
                            if (error.equals("workspace_data_too_large")) {
                                str = "The saved data is too large to combine with this workspace.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        case -1990989420:
                            if (error.equals("workspace_data_unreadable")) {
                                str = "Some saved data couldn't be combined. No changes were made.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        case -1151476790:
                            if (error.equals("workspace_has_members")) {
                                str = "This workspace already has members and can't be moved.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        case -971533694:
                            if (error.equals("already_in_workspace")) {
                                str = "This account is already linked to another workspace.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        case -251625825:
                            if (error.equals("invalid_workspace_code")) {
                                str = "That join code is incorrect or expired. Check it and try again.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        case 422701205:
                            if (error.equals("workspace_owner_required")) {
                                str = "Only the workspace owner can create a join code.";
                            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                        default:
                            if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() != 404) {
                                str = "Couldn't update the shared workspace. Try again.";
                            } else {
                                str = "Shared workspaces need a server update. Tap Update server in AppMama.";
                            }
                            break;
                    }
                } else {
                    str = "Couldn't connect to the shared workspace. Try again.";
                }
                message = str;
            }
            if (message == null) {
                message = "";
            }
            MainActivity mainActivity = this$0.activity;
            Object obj = Result.m14isFailureimpl(result) ? "{}" : result;
            Intrinsics.checkNotNullExpressionValue(obj, "getOrDefault(...)");
            mainActivity.workspaceResult$app($userId, $operation, (String) obj, message);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            result = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
    }

    @JavascriptInterface
    public final void shareText(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        this.activity.shareText$app(text);
    }

    @JavascriptInterface
    public final void openExportMenu(String reportJson) {
        Intrinsics.checkNotNullParameter(reportJson, "reportJson");
        this.activity.openExportMenu$app(reportJson);
    }

    @JavascriptInterface
    public final void pickSalesOrderAttachment() {
        this.activity.openSalesOrderAttachmentPicker$app();
    }

    @JavascriptInterface
    public final void pickItemPhotos(int maxCount) {
        boolean z = false;
        if (1 <= maxCount && maxCount < 4) {
            z = true;
        }
        MainActivity mainActivity = this.activity;
        if (!z) {
            mainActivity.itemPhotosPicked$app("[]", "You can add up to 3 item photos.");
        } else {
            mainActivity.openItemPhotoPicker$app(maxCount);
        }
    }

    @JavascriptInterface
    public final void setProductFormMode(boolean enabled) {
        this.activity.setProductFormMode$app(enabled);
    }

    @JavascriptInterface
    public final void deleteSalesOrderAttachment(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        this.activity.deleteSalesOrderAttachment$app(id);
    }

    @JavascriptInterface
    public final void loadBranchCloudData(final String userId, final String branchId, final String localSnapshotJson) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(localSnapshotJson, "localSnapshotJson");
        Set allowedBranches = SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"});
        final Set allowedKeys = SetsKt.setOf((Object[]) new String[]{"salesOrders", "invoices", "quotations", "bills", "customers", "vendors", "chartOfAccounts", "accountGroups", "transporters", "bankCash", "receivables", "payables", "customItemUnits", "itemCategories"});
        if (!allowedBranches.contains(branchId) || StringsKt.isBlank(userId) || localSnapshotJson.length() > 6000000) {
            this.activity.cloudDataLoadResult$app(userId, branchId, "{}", "This branch's saved data couldn't be prepared for Cloudflare.");
        } else {
            this.cloudSyncQueue.execute(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    NativeAuthBridge.loadBranchCloudData$lambda$10(this.f$0, userId, branchId, localSnapshotJson, allowedKeys);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:52:0x015f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0165  */
    /* JADX WARN: Code duplicated, block: B:55:0x0168  */
    /* JADX WARN: Code duplicated, block: B:57:0x016c  */
    /* JADX WARN: Code duplicated, block: B:58:0x016f  */
    /* JADX WARN: Code duplicated, block: B:60:0x0173  */
    /* JADX WARN: Code duplicated, block: B:62:0x017e  */
    /* JADX WARN: Code duplicated, block: B:63:0x0181  */
    /* JADX WARN: Code duplicated, block: B:65:0x0190  */
    /* JADX WARN: Code duplicated, block: B:66:0x0193  */
    /* JADX WARN: Code duplicated, block: B:67:0x0196  */
    /* JADX WARN: Code duplicated, block: B:69:0x019a  */
    /* JADX WARN: Code duplicated, block: B:71:0x019d  */
    /* JADX WARN: Code duplicated, block: B:74:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:75:0x01ab  */
    static final void loadBranchCloudData$lambda$10(NativeAuthBridge this$0, String $userId, String $branchId, String $localSnapshotJson, Set $allowedKeys) {
        Object result;
        Throwable thM11exceptionOrNullimpl;
        String message;
        Object obj;
        JSONArray jSONArrayOptJSONArray;
        String str = "null cannot be cast to non-null type org.json.JSONObject";
        Backend backend = Backend.INSTANCE.get(this$0.activity);
        try {
            Result.Companion companion = Result.INSTANCE;
            NativeAuthBridge nativeAuthBridge = this$0;
            int i = 0;
            Backend.User user = backend.getUser();
            try {
                if (!Intrinsics.areEqual(user != null ? Long.valueOf(user.getId()).toString() : null, $userId)) {
                    throw new Backend.SignInRequired();
                }
                Object objNextValue = new JSONTokener($localSnapshotJson).nextValue();
                JSONObject jSONObject = objNextValue instanceof JSONObject ? (JSONObject) objNextValue : null;
                if (jSONObject == null) {
                    throw new IllegalArgumentException("The saved data isn't a list.");
                }
                Object obj2 = backend.get("/api/data?branch_id=" + $branchId);
                Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type org.json.JSONObject");
                JSONObject jSONObject2 = (JSONObject) obj2;
                JSONObject jSONObjectOptJSONObject = jSONObject2.optJSONObject("data");
                if (jSONObjectOptJSONObject == null) {
                    jSONObjectOptJSONObject = new JSONObject();
                }
                JSONObject jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("revisions");
                if (jSONObjectOptJSONObject2 == null) {
                    jSONObjectOptJSONObject2 = new JSONObject();
                }
                Iterator it = $allowedKeys.iterator();
                while (it.hasNext()) {
                    String str2 = (String) it.next();
                    if (!jSONObjectOptJSONObject.has(str2) && (jSONArrayOptJSONArray = jSONObject.optJSONArray(str2)) != null) {
                        Backend.User user2 = backend.getUser();
                        if (!Intrinsics.areEqual(user2 != null ? Long.valueOf(user2.getId()).toString() : null, $userId)) {
                            throw new Backend.SignInRequired();
                        }
                        Object objPost = backend.post("/api/data", new JSONObject().put("branch_id", $branchId).put("data_key", str2).put("data", jSONArrayOptJSONArray));
                        Intrinsics.checkNotNull(objPost, str);
                        jSONObjectOptJSONObject.put(str2, jSONArrayOptJSONArray);
                        jSONObjectOptJSONObject2.put(str2, ((JSONObject) objPost).optInt("revision", 1));
                        nativeAuthBridge = nativeAuthBridge;
                        str = str;
                        i = i;
                        jSONObject = jSONObject;
                    }
                }
                result = Result.m8constructorimpl(new JSONObject().put("data", jSONObjectOptJSONObject).put("revisions", jSONObjectOptJSONObject2).toString());
                thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
                if (thM11exceptionOrNullimpl != null) {
                    message = null;
                } else if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                    message = "Cloudflare server isn't online yet. Your data is still on this phone.";
                } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                    message = "Log in again to sync your Cloudflare data.";
                } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
                    if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                        message = "Cloud sync needs a server update. Tap Update server in AppMama.";
                    } else if (Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "data_too_large")) {
                        message = "This saved list is too large to sync. Your data is still on this phone.";
                    } else {
                        message = "Cloudflare couldn't load this branch. Your data is still on this phone.";
                    }
                } else {
                    message = "Couldn't connect to Cloudflare. Your data is still on this phone.";
                }
                if (message == null) {
                    message = "";
                }
                MainActivity mainActivity = this$0.activity;
                if (Result.m14isFailureimpl(result)) {
                    obj = "{}";
                } else {
                    obj = result;
                }
                Intrinsics.checkNotNullExpressionValue(obj, "getOrDefault(...)");
                mainActivity.cloudDataLoadResult$app($userId, $branchId, (String) obj, message);
            } catch (Throwable th) {
                th = th;
                Result.Companion companion2 = Result.INSTANCE;
                result = Result.m8constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th2) {
            th = th2;
        }
        Result.Companion companion3 = Result.INSTANCE;
        result = Result.m8constructorimpl(ResultKt.createFailure(th));
        thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
        if (thM11exceptionOrNullimpl != null) {
            message = null;
        } else if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
            message = "Cloudflare server isn't online yet. Your data is still on this phone.";
        } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
            message = "Log in again to sync your Cloudflare data.";
        } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
            if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                message = "Cloud sync needs a server update. Tap Update server in AppMama.";
            } else if (Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "data_too_large")) {
                message = "This saved list is too large to sync. Your data is still on this phone.";
            } else {
                message = "Cloudflare couldn't load this branch. Your data is still on this phone.";
            }
        } else {
            message = "Couldn't connect to Cloudflare. Your data is still on this phone.";
        }
        if (message == null) {
            message = "";
        }
        MainActivity mainActivity2 = this$0.activity;
        if (Result.m14isFailureimpl(result)) {
            obj = "{}";
        } else {
            obj = result;
        }
        Intrinsics.checkNotNullExpressionValue(obj, "getOrDefault(...)");
        mainActivity2.cloudDataLoadResult$app($userId, $branchId, (String) obj, message);
    }

    @JavascriptInterface
    public final void checkBranchCloudData(final String userId, final String branchId, final String knownRevisionsJson) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(knownRevisionsJson, "knownRevisionsJson");
        Set allowedBranches = SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"});
        if (!allowedBranches.contains(branchId) || StringsKt.isBlank(userId) || knownRevisionsJson.length() > 20000) {
            this.activity.cloudDataChecked$app(userId, branchId, "{}", "Couldn't check Cloudflare for updates.");
        } else {
            this.cloudSyncQueue.execute(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    NativeAuthBridge.checkBranchCloudData$lambda$17(this.f$0, userId, knownRevisionsJson, branchId);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:84:0x023d  */
    /* JADX WARN: Code duplicated, block: B:86:0x025a  */
    /* JADX WARN: Code duplicated, block: B:87:0x0260  */
    /* JADX WARN: Code duplicated, block: B:89:0x0267  */
    /* JADX WARN: Code duplicated, block: B:91:0x026d  */
    /* JADX WARN: Code duplicated, block: B:92:0x0270  */
    /* JADX WARN: Code duplicated, block: B:94:0x0274  */
    /* JADX WARN: Code duplicated, block: B:95:0x0277  */
    static final void checkBranchCloudData$lambda$17(NativeAuthBridge this$0, String $userId, String $knownRevisionsJson, String $branchId) {
        Object result;
        Throwable thM11exceptionOrNullimpl;
        String str;
        boolean zBooleanValue;
        String str2;
        boolean z;
        Pair pair;
        Backend backend = Backend.INSTANCE.get(this$0.activity);
        try {
            Result.Companion companion = Result.INSTANCE;
            NativeAuthBridge nativeAuthBridge = this$0;
            int i = 0;
            Backend.User user = backend.getUser();
            try {
                if (!Intrinsics.areEqual(user != null ? Long.valueOf(user.getId()).toString() : null, $userId)) {
                    throw new Backend.SignInRequired();
                }
                Object objNextValue = new JSONTokener($knownRevisionsJson).nextValue();
                JSONObject jSONObject = objNextValue instanceof JSONObject ? (JSONObject) objNextValue : null;
                if (jSONObject == null) {
                    throw new IllegalArgumentException("Invalid sync revisions.");
                }
                Object obj = backend.get("/api/data/revisions?branch_id=" + $branchId);
                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type org.json.JSONObject");
                JSONObject jSONObjectOptJSONObject = ((JSONObject) obj).optJSONObject("revisions");
                if (jSONObjectOptJSONObject == null) {
                    jSONObjectOptJSONObject = new JSONObject();
                }
                Set linkedHashSet = new LinkedHashSet();
                Iterator<String> itKeys = jSONObject.keys();
                Intrinsics.checkNotNullExpressionValue(itKeys, "keys(...)");
                while (itKeys.hasNext()) {
                    String str3 = (String) itKeys.next();
                    Intrinsics.checkNotNull(str3);
                    NativeAuthBridge nativeAuthBridge2 = nativeAuthBridge;
                    Set set = linkedHashSet;
                    set.add(str3);
                    i = i;
                    linkedHashSet = set;
                    nativeAuthBridge = nativeAuthBridge2;
                }
                Set set2 = linkedHashSet;
                Iterator<String> itKeys2 = jSONObjectOptJSONObject.keys();
                Intrinsics.checkNotNullExpressionValue(itKeys2, "keys(...)");
                int i2 = 0;
                while (itKeys2.hasNext()) {
                    String str4 = (String) itKeys2.next();
                    Intrinsics.checkNotNull(str4);
                    set2.add(str4);
                    i2 = i2;
                }
                Set set3 = set2;
                int i3 = 0;
                if (!(set3 instanceof Collection) || !set3.isEmpty()) {
                    Iterator it = set3.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            z = false;
                            break;
                        }
                        String str5 = (String) it.next();
                        Set set4 = set2;
                        int i4 = i3;
                        Iterator it2 = it;
                        if (jSONObject.optInt(str5, 0) != jSONObjectOptJSONObject.optInt(str5, 0)) {
                            z = true;
                            break;
                        } else {
                            i3 = i4;
                            set2 = set4;
                            it = it2;
                        }
                    }
                } else {
                    z = false;
                }
                if (!z) {
                    pair = new Pair(false, jSONObjectOptJSONObject.toString());
                } else {
                    Backend.User user2 = backend.getUser();
                    if (!Intrinsics.areEqual(user2 != null ? Long.valueOf(user2.getId()).toString() : null, $userId)) {
                        throw new Backend.SignInRequired();
                    }
                    Object obj2 = backend.get("/api/data?branch_id=" + $branchId);
                    Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type org.json.JSONObject");
                    JSONObject jSONObject2 = (JSONObject) obj2;
                    JSONObject jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("revisions");
                    if (jSONObjectOptJSONObject2 == null) {
                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject;
                    }
                    JSONObject jSONObject3 = new JSONObject();
                    JSONObject jSONObjectOptJSONObject3 = jSONObject2.optJSONObject("data");
                    if (jSONObjectOptJSONObject3 == null) {
                        jSONObjectOptJSONObject3 = new JSONObject();
                    }
                    JSONObject jSONObjectPut = jSONObject3.put("data", jSONObjectOptJSONObject3).put("revisions", jSONObjectOptJSONObject2);
                    if (jSONObjectOptJSONObject2.optInt("products", 0) != jSONObject.optInt("products", 0)) {
                        Backend.User user3 = backend.getUser();
                        if (!Intrinsics.areEqual(user3 != null ? Long.valueOf(user3.getId()).toString() : null, $userId)) {
                            throw new Backend.SignInRequired();
                        }
                        Object obj3 = backend.get("/api/branches/" + $branchId + "/products");
                        Intrinsics.checkNotNull(obj3, "null cannot be cast to non-null type org.json.JSONArray");
                        jSONObjectPut.put("products", (JSONArray) obj3);
                    }
                    pair = new Pair(true, jSONObjectPut.toString());
                }
                result = Result.m8constructorimpl(pair);
                thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
                if (thM11exceptionOrNullimpl != null) {
                    Pair pair2 = (Pair) result;
                    zBooleanValue = ((Boolean) pair2.component1()).booleanValue();
                    Object objComponent2 = pair2.component2();
                    Intrinsics.checkNotNullExpressionValue(objComponent2, "component2(...)");
                    str2 = (String) objComponent2;
                    if (zBooleanValue) {
                        this$0.activity.cloudDataLoadResult$app($userId, $branchId, str2, "");
                    } else {
                        this$0.activity.cloudDataChecked$app($userId, $branchId, str2, "");
                    }
                }
                if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                    str = "Cloudflare isn't online yet. Your phone's saved copy is still available.";
                } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                    str = "Log in again to sync your Cloudflare data.";
                } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError) && ((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                    str = "Cloud sync needs a server update. Tap Update server in AppMama.";
                } else {
                    str = "Couldn't check Cloudflare for updates.";
                }
                this$0.activity.cloudDataChecked$app($userId, $branchId, "{}", str);
                return;
            } catch (Throwable th) {
                th = th;
                Result.Companion companion2 = Result.INSTANCE;
                result = Result.m8constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th2) {
            th = th2;
        }
        Result.Companion companion3 = Result.INSTANCE;
        result = Result.m8constructorimpl(ResultKt.createFailure(th));
        thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
        if (thM11exceptionOrNullimpl != null) {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Cloudflare isn't online yet. Your phone's saved copy is still available.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to sync your Cloudflare data.";
            } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError)) {
                str = "Couldn't check Cloudflare for updates.";
            } else {
                str = "Couldn't check Cloudflare for updates.";
            }
            this$0.activity.cloudDataChecked$app($userId, $branchId, "{}", str);
            return;
        }
        Pair pair3 = (Pair) result;
        zBooleanValue = ((Boolean) pair3.component1()).booleanValue();
        Object objComponent3 = pair3.component2();
        Intrinsics.checkNotNullExpressionValue(objComponent3, "component2(...)");
        str2 = (String) objComponent3;
        if (zBooleanValue) {
            this$0.activity.cloudDataLoadResult$app($userId, $branchId, str2, "");
        } else {
            this$0.activity.cloudDataChecked$app($userId, $branchId, str2, "");
        }
    }

    @JavascriptInterface
    public final void saveCloudData(final String userId, final String branchId, final String dataKey, final String jsonText, final String token) {
        Intrinsics.checkNotNullParameter(userId, "userId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(dataKey, "dataKey");
        Intrinsics.checkNotNullParameter(jsonText, "jsonText");
        Intrinsics.checkNotNullParameter(token, "token");
        Set allowedBranches = SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"});
        Set allowedKeys = SetsKt.setOf((Object[]) new String[]{"salesOrders", "invoices", "quotations", "bills", "customers", "vendors", "chartOfAccounts", "accountGroups", "transporters", "bankCash", "receivables", "payables", "customItemUnits", "itemCategories"});
        if (!allowedBranches.contains(branchId) || !allowedKeys.contains(dataKey) || StringsKt.isBlank(userId) || jsonText.length() > 1200000) {
            this.activity.cloudDataSaveResult$app(userId, branchId, dataKey, token, 0, false, "This saved list couldn't be prepared for Cloudflare.");
        } else {
            this.cloudSyncQueue.execute(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda16
                @Override // java.lang.Runnable
                public final void run() {
                    NativeAuthBridge.saveCloudData$lambda$20(this.f$0, userId, branchId, dataKey, token, jsonText);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:42:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:44:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:45:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:50:0x00be  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:53:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:55:0x00db  */
    /* JADX WARN: Code duplicated, block: B:56:0x00de  */
    /* JADX WARN: Code duplicated, block: B:57:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:59:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:61:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:65:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f9  */
    static final void saveCloudData$lambda$20(NativeAuthBridge this$0, String $userId, String $branchId, String $dataKey, String $token, String $jsonText) {
        String str;
        String str2;
        Object result;
        Throwable thM11exceptionOrNullimpl;
        String str3;
        Backend backend = Backend.INSTANCE.get(this$0.activity);
        try {
            Result.Companion companion = Result.INSTANCE;
            Backend.User user = backend.getUser();
            str = $userId;
            try {
                try {
                    if (!Intrinsics.areEqual(user != null ? Long.valueOf(user.getId()).toString() : null, $userId)) {
                        throw new Backend.SignInRequired();
                    }
                    try {
                        Object objNextValue = new JSONTokener($jsonText).nextValue();
                        JSONArray jSONArray = objNextValue instanceof JSONArray ? (JSONArray) objNextValue : null;
                        if (jSONArray == null) {
                            throw new IllegalArgumentException("The saved data isn't a list.");
                        }
                        str2 = $branchId;
                        try {
                            $dataKey = $dataKey;
                            Object objPost = backend.post("/api/data", new JSONObject().put("branch_id", str2).put("data_key", $dataKey).put("data", jSONArray));
                            Intrinsics.checkNotNull(objPost, "null cannot be cast to non-null type org.json.JSONObject");
                            result = Result.m8constructorimpl((JSONObject) objPost);
                        } catch (Throwable th) {
                            th = th;
                            Result.Companion companion2 = Result.INSTANCE;
                            result = Result.m8constructorimpl(ResultKt.createFailure(th));
                        }
                        thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
                        if (thM11exceptionOrNullimpl != null) {
                            str3 = null;
                        } else if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                            str3 = "Cloudflare isn't reachable. This change will retry when the phone is online.";
                        } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                            str3 = "Log in again to sync your Cloudflare data.";
                        } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
                            str3 = "Couldn't connect to Cloudflare. This change will retry automatically when the phone is online.";
                        } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                            str3 = "Cloud sync needs a server update. Tap Update server in AppMama.";
                        } else if (Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "data_too_large")) {
                            str3 = "This saved list is too large to sync. Your data is still on this phone.";
                        } else {
                            str3 = "Cloudflare couldn't save this change. It will retry automatically when the phone is online.";
                        }
                        if (str3 == null) {
                            str3 = "";
                        }
                        String message = str3;
                        JSONObject jSONObject = (JSONObject) (Result.m14isFailureimpl(result) ? null : result);
                        int revision = jSONObject != null ? jSONObject.optInt("revision", 0) : 0;
                        this$0.activity.cloudDataSaveResult$app(str, str2, $dataKey, $token, revision, Result.m15isSuccessimpl(result), message);
                    } catch (Throwable th2) {
                        th = th2;
                        str2 = $branchId;
                    }
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (Throwable th4) {
                th = th4;
                str2 = $branchId;
            }
        } catch (Throwable th5) {
            th = th5;
            str = $userId;
        }
        Result.Companion companion3 = Result.INSTANCE;
        result = Result.m8constructorimpl(ResultKt.createFailure(th));
        thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(result);
        if (thM11exceptionOrNullimpl != null) {
            str3 = null;
        } else if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
            str3 = "Cloudflare isn't reachable. This change will retry when the phone is online.";
        } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
            str3 = "Log in again to sync your Cloudflare data.";
        } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
            str3 = "Couldn't connect to Cloudflare. This change will retry automatically when the phone is online.";
        } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
            str3 = "Cloud sync needs a server update. Tap Update server in AppMama.";
        } else if (Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "data_too_large")) {
            str3 = "This saved list is too large to sync. Your data is still on this phone.";
        } else {
            str3 = "Cloudflare couldn't save this change. It will retry automatically when the phone is online.";
        }
        if (str3 == null) {
            str3 = "";
        }
        String message2 = str3;
        JSONObject jSONObject2 = (JSONObject) (Result.m14isFailureimpl(result) ? null : result);
        if (jSONObject2 != null) {
        }
        this$0.activity.cloudDataSaveResult$app(str, str2, $dataKey, $token, revision, Result.m15isSuccessimpl(result), message2);
    }

    @JavascriptInterface
    public final String getStartupState() {
        return this.activity.startupStateJson$app();
    }

    @JavascriptInterface
    public final void saveRole(String role) {
        Intrinsics.checkNotNullParameter(role, "role");
        this.activity.getQuickLogin$app().saveRole(role);
    }

    @JavascriptInterface
    public final void markQuickSetupOffered() {
        this.activity.getQuickLogin$app().markSetupOffered();
    }

    @JavascriptInterface
    public final void verifyAdminAccessCode(String code) {
        Intrinsics.checkNotNullParameter(code, "code");
        AdminCodeCheck check = this.activity.getQuickLogin$app().verifyAdminCode(code);
        if (!check.getLockedOut()) {
            boolean accepted = check.getAccepted();
            MainActivity mainActivity = this.activity;
            if (!accepted) {
                mainActivity.adminCodeResult$app(false, "Incorrect code. " + check.getAttemptsLeft() + " tries left.");
                return;
            } else {
                mainActivity.adminCodeResult$app(true, "");
                return;
            }
        }
        this.activity.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.activity.requirePasswordLogin$app("Admin access is locked after six incorrect codes. Log in with your account password to try again.");
            }
        });
    }

    @JavascriptInterface
    public final void loadBranchProducts(final String branchId) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId)) {
            this.activity.branchProductsResult$app(branchId, "[]", "Choose a valid branch.");
        } else {
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda6
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.loadBranchProducts$lambda$22(backend, branchId);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.loadBranchProducts$lambda$25(this.f$0, branchId, (Result) obj);
                }
            });
        }
    }

    static final String loadBranchProducts$lambda$22(Backend $backend, String $branchId) {
        Object obj = $backend.get("/api/branches/" + $branchId + "/products");
        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type org.json.JSONArray");
        return ((JSONArray) obj).toString();
    }

    static final Unit loadBranchProducts$lambda$25(NativeAuthBridge this$0, String $branchId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            String str2 = (String) value;
            MainActivity mainActivity = this$0.activity;
            Intrinsics.checkNotNull(str2);
            mainActivity.branchProductsResult$app($branchId, str2, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Branch inventory server isn't online yet.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to load branch inventory.";
            } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError)) {
                str = "Couldn't connect to this branch's inventory. Check the connection.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                str = "Branch inventory needs a server update. Tap Update server in AppMama.";
            } else {
                str = "Couldn't load this branch's inventory. Try again.";
            }
            this$0.activity.branchProductsResult$app($branchId, "[]", str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void loadBranchStock(final String branchId) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId)) {
            this.activity.branchStockResult$app(branchId, "{}", "Choose a valid branch.");
        } else {
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.loadBranchStock$lambda$26(backend, branchId);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda9
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.loadBranchStock$lambda$29(this.f$0, branchId, (Result) obj);
                }
            });
        }
    }

    static final String loadBranchStock$lambda$26(Backend $backend, String $branchId) throws JSONException {
        Object obj = $backend.get("/api/branches/" + $branchId + "/products");
        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type org.json.JSONArray");
        JSONArray products = (JSONArray) obj;
        Object obj2 = $backend.get("/api/data?branch_id=" + $branchId);
        Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type org.json.JSONObject");
        JSONObject branchData = (JSONObject) obj2;
        JSONObject jSONObjectPut = new JSONObject().put("products", products);
        JSONObject jSONObjectOptJSONObject = branchData.optJSONObject("data");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        return jSONObjectPut.put("branchData", jSONObjectOptJSONObject).toString();
    }

    static final Unit loadBranchStock$lambda$29(NativeAuthBridge this$0, String $branchId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            String str2 = (String) value;
            MainActivity mainActivity = this$0.activity;
            Intrinsics.checkNotNull(str2);
            mainActivity.branchStockResult$app($branchId, str2, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Stock server isn't online yet. Connect to the internet and try again.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to sync this branch's stock.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.ServerError) {
                str = ((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404 ? "Stock sync needs a server update. Tap Update server in AppMama." : "Couldn't sync this branch's stock. Try again.";
            } else {
                str = "Couldn't connect to the stock server. Check the connection and try again.";
            }
            this$0.activity.branchStockResult$app($branchId, "{}", str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void loadBranchProductPhotos(final String branchId, final int productId) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId) || productId <= 0) {
            this.activity.branchProductPhotosResult$app(branchId, productId, "[]", "Choose a valid item.");
        } else {
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.loadBranchProductPhotos$lambda$30(backend, branchId, productId);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.loadBranchProductPhotos$lambda$33(this.f$0, branchId, productId, (Result) obj);
                }
            });
        }
    }

    static final String loadBranchProductPhotos$lambda$30(Backend $backend, String $branchId, int $productId) {
        Object obj = $backend.get("/api/branches/" + $branchId + "/products/" + $productId + "/photos");
        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type org.json.JSONObject");
        JSONObject response = (JSONObject) obj;
        JSONArray jSONArrayOptJSONArray = response.optJSONArray("photos");
        if (jSONArrayOptJSONArray == null) {
            jSONArrayOptJSONArray = new JSONArray();
        }
        return jSONArrayOptJSONArray.toString();
    }

    static final Unit loadBranchProductPhotos$lambda$33(NativeAuthBridge this$0, String $branchId, int $productId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            String str2 = (String) value;
            MainActivity mainActivity = this$0.activity;
            Intrinsics.checkNotNull(str2);
            mainActivity.branchProductPhotosResult$app($branchId, $productId, str2, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Connect to the internet to load this item's photos.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to load this item's photos.";
            } else if ((thM11exceptionOrNullimpl instanceof Backend.ServerError) && ((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                str = "Saved item photos need a server update. Tap Update server in AppMama.";
            } else {
                str = "Couldn't load the item's photos. Try again.";
            }
            this$0.activity.branchProductPhotosResult$app($branchId, $productId, "[]", str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void createBranchProduct(final String branchId, String jsonText) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(jsonText, "jsonText");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId)) {
            this.activity.branchProductCreateResult$app(branchId, "{}", "Choose a valid branch.");
            return;
        }
        if (jsonText.length() > 1600000) {
            this.activity.branchProductCreateResult$app(branchId, "{}", "The item photos are too large. Remove a photo or choose a smaller image.");
            return;
        }
        try {
            final JSONObject body = new JSONObject(jsonText);
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda27
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.createBranchProduct$lambda$34(backend, branchId, body);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda28
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.createBranchProduct$lambda$37(this.f$0, branchId, (Result) obj);
                }
            });
        } catch (Throwable th) {
            this.activity.branchProductCreateResult$app(branchId, "{}", "Check the item details and try again.");
        }
    }

    static final JSONObject createBranchProduct$lambda$34(Backend $backend, String $branchId, JSONObject $body) {
        Object objPost = $backend.post("/api/branches/" + $branchId + "/products", $body);
        Intrinsics.checkNotNull(objPost, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) objPost;
    }

    static final Unit createBranchProduct$lambda$37(NativeAuthBridge this$0, String $branchId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            MainActivity mainActivity = this$0.activity;
            String string = ((JSONObject) value).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            mainActivity.branchProductCreateResult$app($branchId, string, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Item server isn't online yet.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to save this item.";
            } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError)) {
                str = "Couldn't save this item. Check the connection and try again.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 409 && Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "duplicate_product")) {
                str = "An item with this name is already added. Open it from the item list to edit it.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                str = "Branch item saving needs a server update. Tap Update server in AppMama.";
            } else {
                str = "Item details weren't accepted. Check the name, category, unit and price.";
            }
            this$0.activity.branchProductCreateResult$app($branchId, "{}", str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void updateBranchProduct(final String branchId, final int productId, String jsonText) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(jsonText, "jsonText");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId) || productId <= 0) {
            this.activity.branchProductUpdateResult$app(branchId, "{}", "Choose a valid item.");
            return;
        }
        if (jsonText.length() > 1600000) {
            this.activity.branchProductUpdateResult$app(branchId, "{}", "The item photos are too large. Remove a photo or choose a smaller image.");
            return;
        }
        try {
            final JSONObject body = new JSONObject(jsonText);
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda22
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.updateBranchProduct$lambda$38(backend, branchId, productId, body);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda23
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.updateBranchProduct$lambda$41(this.f$0, branchId, (Result) obj);
                }
            });
        } catch (Throwable th) {
            this.activity.branchProductUpdateResult$app(branchId, "{}", "Check the item details and try again.");
        }
    }

    static final JSONObject updateBranchProduct$lambda$38(Backend $backend, String $branchId, int $productId, JSONObject $body) {
        Object objPatch = $backend.patch("/api/branches/" + $branchId + "/products/" + $productId, $body);
        Intrinsics.checkNotNull(objPatch, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) objPatch;
    }

    static final Unit updateBranchProduct$lambda$41(NativeAuthBridge this$0, String $branchId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            MainActivity mainActivity = this$0.activity;
            String string = ((JSONObject) value).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            mainActivity.branchProductUpdateResult$app($branchId, string, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Item server isn't online yet.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to update this item.";
            } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError)) {
                str = "Couldn't update this item. Check the connection and try again.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 409 && Intrinsics.areEqual(((Backend.ServerError) thM11exceptionOrNullimpl).getError(), "duplicate_product")) {
                str = "Another item already has this name. Choose a different name.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                str = "Item updates need a server update. Tap Update server in AppMama.";
            } else {
                str = "Item details weren't accepted. Check the name, category, unit and price.";
            }
            this$0.activity.branchProductUpdateResult$app($branchId, "{}", str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void deleteBranchProduct(final String branchId, final int productId) {
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        if (!SetsKt.setOf((Object[]) new String[]{"chhatarpur", "hariarganj", "japla"}).contains(branchId) || productId <= 0) {
            this.activity.branchProductDeleteResult$app(branchId, productId, "Choose a valid item.");
        } else {
            final Backend backend = Backend.INSTANCE.get(this.activity);
            backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda24
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return NativeAuthBridge.deleteBranchProduct$lambda$42(backend, branchId, productId);
                }
            }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda25
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return NativeAuthBridge.deleteBranchProduct$lambda$45(this.f$0, branchId, productId, (Result) obj);
                }
            });
        }
    }

    static final JSONObject deleteBranchProduct$lambda$42(Backend $backend, String $branchId, int $productId) {
        Object objDelete = $backend.delete("/api/branches/" + $branchId + "/products/" + $productId);
        Intrinsics.checkNotNull(objDelete, "null cannot be cast to non-null type org.json.JSONObject");
        return (JSONObject) objDelete;
    }

    static final Unit deleteBranchProduct$lambda$45(NativeAuthBridge this$0, String $branchId, int $productId, Result result) {
        String str;
        Object value = result.getValue();
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl == null) {
            this$0.activity.branchProductDeleteResult$app($branchId, $productId, "");
        } else {
            if (thM11exceptionOrNullimpl instanceof Backend.NotOnline) {
                str = "Connect to the internet to delete this item.";
            } else if (thM11exceptionOrNullimpl instanceof Backend.SignInRequired) {
                str = "Log in again to delete this item.";
            } else if (!(thM11exceptionOrNullimpl instanceof Backend.ServerError)) {
                str = "Couldn't delete this item. Check the connection and try again.";
            } else if (((Backend.ServerError) thM11exceptionOrNullimpl).getStatus() == 404) {
                str = "This item could not be found on the server. Refresh the item list and try again.";
            } else {
                str = "Couldn't delete this item. Try again.";
            }
            this$0.activity.branchProductDeleteResult$app($branchId, $productId, str);
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void savePasscode(final String passcode) {
        Intrinsics.checkNotNullParameter(passcode, "passcode");
        Backend.INSTANCE.get(this.activity).run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(this.f$0.activity.getQuickLogin$app().savePasscode(passcode));
            }
        }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return NativeAuthBridge.savePasscode$lambda$49(this.f$0, (Result) obj);
            }
        });
    }

    static final Unit savePasscode$lambda$49(NativeAuthBridge this$0, Result result) {
        Object value = result.getValue();
        if (Result.m11exceptionOrNullimpl(value) == null) {
            boolean zBooleanValue = ((Boolean) value).booleanValue();
            this$0.activity.quickLoginSetupResult$app(QuickLogin.METHOD_PASSCODE, zBooleanValue, zBooleanValue ? "Passcode login is ready." : "Use a 6-digit passcode.");
        } else {
            this$0.activity.quickLoginSetupResult$app(QuickLogin.METHOD_PASSCODE, false, "Couldn't save the passcode. Try again.");
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void verifyPasscode(final String passcode) {
        Intrinsics.checkNotNullParameter(passcode, "passcode");
        Backend.INSTANCE.get(this.activity).run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda14
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return this.f$0.activity.getQuickLogin$app().verifyPasscode(passcode);
            }
        }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda15
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return NativeAuthBridge.verifyPasscode$lambda$53(this.f$0, (Result) obj);
            }
        });
    }

    static final Unit verifyPasscode$lambda$53(NativeAuthBridge this$0, Result result) {
        Object value = result.getValue();
        if (Result.m11exceptionOrNullimpl(value) == null) {
            PasscodeCheck passcodeCheck = (PasscodeCheck) value;
            if (passcodeCheck.getLockedOut()) {
                this$0.activity.requirePasswordLogin$app("Too many incorrect passcodes. Log in with your account password.");
            } else if (passcodeCheck.getAccepted()) {
                this$0.activity.quickLoginUnlockResult$app(true, "");
            } else {
                this$0.activity.quickLoginUnlockResult$app(false, "Passcode didn't match. " + passcodeCheck.getAttemptsLeft() + " tries left.");
            }
        } else {
            this$0.activity.quickLoginUnlockResult$app(false, "Couldn't check the passcode. Try again.");
        }
        return Unit.INSTANCE;
    }

    @JavascriptInterface
    public final void enableFingerprint() {
        this.activity.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.activity.authenticateFingerprint$app(true);
            }
        });
    }

    @JavascriptInterface
    public final void unlockFingerprint() {
        this.activity.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.activity.authenticateFingerprint$app(false);
            }
        });
    }

    @JavascriptInterface
    public final void useAccountPassword() {
        this.activity.runOnUiThread(new Runnable() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.activity.requirePasswordLogin$app("Log in with your account password to continue.");
            }
        });
    }

    @JavascriptInterface
    public final void registerPassword(String name, String identifier, String password) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(identifier, "identifier");
        Intrinsics.checkNotNullParameter(password, "password");
        performPasswordAuth(name, identifier, password, true);
    }

    @JavascriptInterface
    public final void loginPassword(String identifier, String password) {
        Intrinsics.checkNotNullParameter(identifier, "identifier");
        Intrinsics.checkNotNullParameter(password, "password");
        performPasswordAuth(null, identifier, password, false);
    }

    private final void performPasswordAuth(final String name, final String identifier, final String password, final boolean created) {
        final Backend backend = Backend.INSTANCE.get(this.activity);
        backend.run(new Function0() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda17
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return NativeAuthBridge.performPasswordAuth$lambda$57(identifier, password, created, backend, name, this);
            }
        }, new Function1() { // from class: com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda18
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return NativeAuthBridge.performPasswordAuth$lambda$60(this.f$0, created, (Result) obj);
            }
        });
    }

    static final PasswordAuthResult performPasswordAuth$lambda$57(String $identifier, String $password, boolean $created, Backend $backend, String $name, NativeAuthBridge this$0) throws JSONException, NoSuchAlgorithmException, IOException, InvalidKeyException {
        JSONObject answer;
        String loginId = PasswordProof.INSTANCE.normalizeIdentifier($identifier);
        if (loginId != null) {
            byte[] passwordBytes = $password.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(passwordBytes, "getBytes(...)");
            int length = passwordBytes.length;
            if (!(8 <= length && length < 129)) {
                throw new IllegalArgumentException("invalid_input");
            }
            ArraysKt.fill$default(passwordBytes, (byte) 0, 0, 0, 6, (Object) null);
            String challengePath = $created ? "/auth/password/register/challenge" : "/auth/password/login/challenge";
            Object objSend$default = Backend.send$default($backend, "POST", challengePath, new JSONObject().put("identifier", loginId), false, null, 16, null);
            Intrinsics.checkNotNull(objSend$default, "null cannot be cast to non-null type org.json.JSONObject");
            JSONObject challenge = (JSONObject) objSend$default;
            String challengeId = challenge.getString("challenge_id");
            String nonce = challenge.getString("nonce");
            PasswordProof passwordProof = PasswordProof.INSTANCE;
            String string = challenge.getString("salt");
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            byte[] salt = passwordProof.decodeBase64Url(string);
            int iterations = challenge.getInt("iterations");
            PasswordProof.Keys keys = PasswordProof.INSTANCE.deriveKeys($password, salt, iterations);
            try {
                if ($created) {
                    Object objSend$default2 = Backend.send$default($backend, "POST", "/auth/password/register", new JSONObject().put("name", StringsKt.trim((CharSequence) ($name == null ? "" : $name)).toString()).put("identifier", loginId).put("challenge_id", challengeId).put("iterations", iterations).put("stored_key", PasswordProof.INSTANCE.base64Url(keys.getStoredKey())).put("server_key", PasswordProof.INSTANCE.base64Url(keys.getServerKey())), false, null, 16, null);
                    Intrinsics.checkNotNull(objSend$default2, "null cannot be cast to non-null type org.json.JSONObject");
                    answer = (JSONObject) objSend$default2;
                } else {
                    PasswordProof passwordProof2 = PasswordProof.INSTANCE;
                    Intrinsics.checkNotNull(challengeId);
                    Intrinsics.checkNotNull(nonce);
                    byte[] proof = passwordProof2.proof(keys, challengeId, nonce);
                    Object objSend$default3 = Backend.send$default($backend, "POST", "/auth/password/login", new JSONObject().put("challenge_id", challengeId).put("proof", PasswordProof.INSTANCE.base64Url(proof)), false, null, 16, null);
                    Intrinsics.checkNotNull(objSend$default3, "null cannot be cast to non-null type org.json.JSONObject");
                    answer = (JSONObject) objSend$default3;
                    PasswordProof passwordProof3 = PasswordProof.INSTANCE;
                    String string2 = answer.getString("server_signature");
                    Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                    byte[] serverSignature = passwordProof3.decodeBase64Url(string2);
                    byte[] serverKey = keys.getServerKey();
                    byte[] bytes = (challengeId + ":" + nonce).getBytes(Charsets.UTF_8);
                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                    byte[] expected = this$0.hmac(serverKey, bytes);
                    if (!MessageDigest.isEqual(serverSignature, expected)) {
                        throw new IOException("invalid_credentials");
                    }
                }
                ArraysKt.fill$default(keys.getClientKey(), (byte) 0, 0, 0, 6, (Object) null);
                ArraysKt.fill$default(keys.getStoredKey(), (byte) 0, 0, 0, 6, (Object) null);
                ArraysKt.fill$default(keys.getServerKey(), (byte) 0, 0, 0, 6, (Object) null);
                JSONObject userJson = answer.getJSONObject("user");
                if (!$created) {
                    this$0.activity.getSharedPreferences("backend_session", 0).edit().putString("token", answer.getString("token")).putLong("expires_at", answer.optLong("expires_at")).putString("user", userJson.toString()).apply();
                }
                Backend.User.Companion companion = Backend.User.INSTANCE;
                Intrinsics.checkNotNull(userJson);
                Backend.User user = companion.from(userJson);
                String strOptString = answer.optString("login_id", loginId);
                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                return new PasswordAuthResult(user, strOptString);
            } catch (Throwable th) {
                ArraysKt.fill$default(keys.getClientKey(), (byte) 0, 0, 0, 6, (Object) null);
                ArraysKt.fill$default(keys.getStoredKey(), (byte) 0, 0, 0, 6, (Object) null);
                ArraysKt.fill$default(keys.getServerKey(), (byte) 0, 0, 0, 6, (Object) null);
                throw th;
            }
        }
        throw new IllegalArgumentException("invalid_input");
    }

    static final Unit performPasswordAuth$lambda$60(NativeAuthBridge this$0, boolean $created, Result result) {
        Object value = result.getValue();
        if (Result.m15isSuccessimpl(value)) {
            PasswordAuthResult passwordAuthResult = (PasswordAuthResult) value;
            this$0.activity.passwordAuthSucceeded$app(passwordAuthResult.getUser(), passwordAuthResult.getLoginId(), $created);
        }
        Throwable thM11exceptionOrNullimpl = Result.m11exceptionOrNullimpl(value);
        if (thM11exceptionOrNullimpl != null) {
            this$0.activity.passwordAuthFailed$app(this$0.passwordError(thM11exceptionOrNullimpl));
        }
        return Unit.INSTANCE;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:30:0x0057 A[RETURN, SYNTHETIC] */
    private final String passwordError(Throwable error) {
        if (error instanceof Backend.NotOnline) {
            return "The server isn't online yet.";
        }
        if (!(error instanceof Backend.ServerError)) {
            return error instanceof IllegalArgumentException ? "Enter a valid email or mobile number and a password with at least 8 characters." : "Couldn't reach the server. Check the connection and try again.";
        }
        switch (((Backend.ServerError) error).getError()) {
            case "invalid_input":
                return "Check your details and password, then try again.";
            case "invalid_credentials":
                return "Mobile/email or password didn't match.";
            case "too_many_attempts":
                return "Too many attempts. Wait 15 minutes and try again.";
            case "google_account_exists":
                return "This email already has an account. Use its password or a different email.";
            case "identifier_already_registered":
                return "An account already uses these details. Log in instead.";
            default:
                return "The server couldn't complete login. Try again.";
        }
    }

    private final byte[] hmac(byte[] key, byte[] message) throws NoSuchAlgorithmException, InvalidKeyException {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(key, "HmacSHA256"));
        byte[] bArrDoFinal = mac.doFinal(message);
        Intrinsics.checkNotNullExpressionValue(bArrDoFinal, "doFinal(...)");
        return bArrDoFinal;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;", "", "user", "Lcom/unnatimarble/inventory/backend/Backend$User;", "loginId", "", "<init>", "(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)V", "getUser", "()Lcom/unnatimarble/inventory/backend/Backend$User;", "getLoginId", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class PasswordAuthResult {
        private final String loginId;
        private final Backend.User user;

        public static /* synthetic */ PasswordAuthResult copy$default(PasswordAuthResult passwordAuthResult, Backend.User user, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                user = passwordAuthResult.user;
            }
            if ((i & 2) != 0) {
                str = passwordAuthResult.loginId;
            }
            return passwordAuthResult.copy(user, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Backend.User getUser() {
            return this.user;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLoginId() {
            return this.loginId;
        }

        public final PasswordAuthResult copy(Backend.User user, String loginId) {
            Intrinsics.checkNotNullParameter(user, "user");
            Intrinsics.checkNotNullParameter(loginId, "loginId");
            return new PasswordAuthResult(user, loginId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PasswordAuthResult)) {
                return false;
            }
            PasswordAuthResult passwordAuthResult = (PasswordAuthResult) other;
            return Intrinsics.areEqual(this.user, passwordAuthResult.user) && Intrinsics.areEqual(this.loginId, passwordAuthResult.loginId);
        }

        public int hashCode() {
            return (this.user.hashCode() * 31) + this.loginId.hashCode();
        }

        public String toString() {
            return "PasswordAuthResult(user=" + this.user + ", loginId=" + this.loginId + ")";
        }

        public PasswordAuthResult(Backend.User user, String loginId) {
            Intrinsics.checkNotNullParameter(user, "user");
            Intrinsics.checkNotNullParameter(loginId, "loginId");
            this.user = user;
            this.loginId = loginId;
        }

        public final String getLoginId() {
            return this.loginId;
        }

        public final Backend.User getUser() {
            return this.user;
        }
    }
}
