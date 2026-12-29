###### Class com.unnatimarble.inventory.NativeAuthBridge (com.unnatimarble.inventory.NativeAuthBridge)
.class final Lcom/unnatimarble/inventory/NativeAuthBridge;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/unnatimarble/inventory/NativeAuthBridge\n+ 2 Iterators.kt\nkotlin/collections/CollectionsKt__IteratorsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,2512:1\n32#2,2:2513\n32#2,2:2515\n1761#3,3:2517\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/unnatimarble/inventory/NativeAuthBridge\n*L\n2041#1:2513,2\n2042#1:2515,2\n2043#1:2517,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\'\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001:\u0001TB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0007J(\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000cH\u0007J\u0008\u0010\u0013\u001a\u00020\nH\u0007J\u0008\u0010\u0014\u001a\u00020\nH\u0007J\u0010\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000cH\u0007J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000cH\u0007J\u0010\u0010\u0018\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000cH\u0007J\u0018\u0010\u0019\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u001a\u001a\u00020\u000cH\u0007J,\u0010\u001b\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u001c\u001a\u00020\u000c2\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001eH\u0002J\u0010\u0010!\u001a\u00020\n2\u0006\u0010\"\u001a\u00020\u000cH\u0007J\u0010\u0010#\u001a\u00020\n2\u0006\u0010$\u001a\u00020\u000cH\u0007J\u0008\u0010%\u001a\u00020\nH\u0007J\u0010\u0010&\u001a\u00020\n2\u0006\u0010\'\u001a\u00020(H\u0007J\u0010\u0010)\u001a\u00020\n2\u0006\u0010*\u001a\u00020\u0011H\u0007J\u0010\u0010+\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u000cH\u0007J \u0010-\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010.\u001a\u00020\u000cH\u0007J \u0010/\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u00100\u001a\u00020\u000cH\u0007J0\u00101\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u00102\u001a\u00020\u000c2\u0006\u00103\u001a\u00020\u000c2\u0006\u00104\u001a\u00020\u000cH\u0007J\u0008\u00105\u001a\u00020\u000cH\u0007J\u0010\u00106\u001a\u00020\n2\u0006\u00107\u001a\u00020\u000cH\u0007J\u0008\u00108\u001a\u00020\nH\u0007J\u0010\u00109\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u000cH\u0007J\u0010\u0010:\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000cH\u0007J\u0010\u0010;\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000cH\u0007J\u0018\u0010<\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010=\u001a\u00020(H\u0007J\u0018\u0010>\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u00103\u001a\u00020\u000cH\u0007J \u0010?\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010=\u001a\u00020(2\u0006\u00103\u001a\u00020\u000cH\u0007J\u0018\u0010@\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000c2\u0006\u0010=\u001a\u00020(H\u0007J\u0010\u0010A\u001a\u00020\n2\u0006\u0010B\u001a\u00020\u000cH\u0007J\u0010\u0010C\u001a\u00020\n2\u0006\u0010B\u001a\u00020\u000cH\u0007J\u0008\u0010D\u001a\u00020\nH\u0007J\u0008\u0010E\u001a\u00020\nH\u0007J\u0008\u0010F\u001a\u00020\nH\u0007J \u0010G\u001a\u00020\n2\u0006\u0010H\u001a\u00020\u000c2\u0006\u0010I\u001a\u00020\u000c2\u0006\u0010J\u001a\u00020\u000cH\u0007J\u0018\u0010K\u001a\u00020\n2\u0006\u0010I\u001a\u00020\u000c2\u0006\u0010J\u001a\u00020\u000cH\u0007J*\u0010L\u001a\u00020\n2\u0008\u0010H\u001a\u0004\u0018\u00010\u000c2\u0006\u0010I\u001a\u00020\u000c2\u0006\u0010J\u001a\u00020\u000c2\u0006\u0010M\u001a\u00020\u0011H\u0002J\u0010\u0010N\u001a\u00020\u000c2\u0006\u0010O\u001a\u00020PH\u0002J\u0018\u0010Q\u001a\u00020R2\u0006\u0010S\u001a\u00020R2\u0006\u0010\u0012\u001a\u00020RH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006U"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/NativeAuthBridge;",
        "",
        "activity",
        "Lcom/unnatimarble/inventory/MainActivity;",
        "<init>",
        "(Lcom/unnatimarble/inventory/MainActivity;)V",
        "cloudSyncQueue",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "notifySalesOrder",
        "",
        "json",
        "",
        "salesOrderApprovalResult",
        "orderId",
        "branchId",
        "success",
        "",
        "message",
        "openPrivacyPolicy",
        "openAccountDeletion",
        "deleteAccount",
        "userId",
        "loadWorkspace",
        "createWorkspaceInvite",
        "joinWorkspace",
        "code",
        "workspaceRequest",
        "operation",
        "request",
        "Lkotlin/Function1;",
        "Lcom/unnatimarble/inventory/backend/Backend;",
        "Lorg/json/JSONObject;",
        "shareText",
        "text",
        "openExportMenu",
        "reportJson",
        "pickSalesOrderAttachment",
        "pickItemPhotos",
        "maxCount",
        "",
        "setProductFormMode",
        "enabled",
        "deleteSalesOrderAttachment",
        "id",
        "loadBranchCloudData",
        "localSnapshotJson",
        "checkBranchCloudData",
        "knownRevisionsJson",
        "saveCloudData",
        "dataKey",
        "jsonText",
        "token",
        "getStartupState",
        "saveRole",
        "role",
        "markQuickSetupOffered",
        "verifyAdminAccessCode",
        "loadBranchProducts",
        "loadBranchStock",
        "loadBranchProductPhotos",
        "productId",
        "createBranchProduct",
        "updateBranchProduct",
        "deleteBranchProduct",
        "savePasscode",
        "passcode",
        "verifyPasscode",
        "enableFingerprint",
        "unlockFingerprint",
        "useAccountPassword",
        "registerPassword",
        "name",
        "identifier",
        "password",
        "loginPassword",
        "performPasswordAuth",
        "created",
        "passwordError",
        "error",
        "",
        "hmac",
        "",
        "key",
        "PasswordAuthResult",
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
.field private final activity:Lcom/unnatimarble/inventory/MainActivity;

.field private final cloudSyncQueue:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Lcom/unnatimarble/inventory/MainActivity;)V
    .registers 3
    .param p1, "activity"    # Lcom/unnatimarble/inventory/MainActivity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    .line 1845
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->cloudSyncQueue:Ljava/util/concurrent/ExecutorService;

    .line 1844
    return-void
.end method

.method static final checkBranchCloudData$lambda$17(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 30
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$userId"    # Ljava/lang/String;
    .param p2, "$knownRevisionsJson"    # Ljava/lang/String;
    .param p3, "$branchId"    # Ljava/lang/String;

    .line 2033
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    const-string v0, "data"

    const-string v4, "keys(...)"

    const-string v5, "null cannot be cast to non-null type org.json.JSONObject"

    const-string v6, "products"

    const-string v7, "revisions"

    sget-object v8, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v9, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v8, v9}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v8

    .line 2034
    .local v8, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :try_start_1a
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v9, p0

    .local v9, "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    const/4 v10, 0x0

    .line 2035
    .local v10, "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    invoke-virtual {v8}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v11

    if-eqz v11, :cond_32

    invoke-virtual {v11}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_33

    :cond_32
    const/4 v11, 0x0

    :goto_33
    invoke-static {v11, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_21c

    .line 2036
    new-instance v11, Lorg/json/JSONTokener;
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_22a

    move-object/from16 v13, p2

    :try_start_3d
    invoke-direct {v11, v13}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v11

    instance-of v14, v11, Lorg/json/JSONObject;

    if-eqz v14, :cond_4b

    check-cast v11, Lorg/json/JSONObject;

    goto :goto_4c

    :cond_4b
    const/4 v11, 0x0

    :goto_4c
    if-eqz v11, :cond_210

    .line 2038
    .local v11, "known\\1":Lorg/json/JSONObject;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "/api/data/revisions?branch_id="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lorg/json/JSONObject;

    .line 2039
    .local v14, "revisionResponse\\1":Lorg/json/JSONObject;
    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_75

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 2040
    .local v15, "revisions\\1":Lorg/json/JSONObject;
    :cond_75
    new-instance v16, Ljava/util/LinkedHashSet;

    invoke-direct/range {v16 .. v16}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v16, Ljava/util/Set;

    move-object/from16 v17, v16

    .line 2041
    .local v17, "keys\\1":Ljava/util/Set;
    invoke-virtual {v11}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v12, "$this$forEach\\2":Ljava/util/Iterator;
    const/16 v18, 0x0

    .line 2513
    .local v18, "$i$f$forEach\\2\\2041":I
    nop

    :goto_88
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_b0

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element\\2":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Ljava/lang/String;

    move-object/from16 v21, v20

    .local v21, "it\\3":Ljava/lang/String;
    const/16 v20, 0x0

    .line 2041
    .local v20, "$i$a$-forEach-NativeAuthBridge$checkBranchCloudData$1$result$1$1\\3\\2513\\1":I
    invoke-static/range {v21 .. v21}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v22, v9

    move-object/from16 v9, v17

    move/from16 v17, v10

    move-object/from16 v10, v21

    .end local v21    # "it\\3":Ljava/lang/String;
    .local v9, "keys\\1":Ljava/util/Set;
    .local v10, "it\\3":Ljava/lang/String;
    .local v17, "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .local v22, "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    invoke-interface {v9, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2513
    nop

    .end local v10    # "it\\3":Ljava/lang/String;
    .end local v20    # "$i$a$-forEach-NativeAuthBridge$checkBranchCloudData$1$result$1$1\\3\\2513\\1":I
    move/from16 v10, v17

    move-object/from16 v17, v9

    move-object/from16 v9, v22

    .end local v19    # "element\\2":Ljava/lang/Object;
    goto :goto_88

    .line 2514
    .end local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .local v9, "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .local v10, "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .local v17, "keys\\1":Ljava/util/Set;
    :cond_b0
    move-object/from16 v22, v9

    move-object/from16 v9, v17

    move/from16 v17, v10

    .line 2042
    .end local v10    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .end local v12    # "$this$forEach\\2":Ljava/util/Iterator;
    .end local v18    # "$i$f$forEach\\2\\2041":I
    .local v9, "keys\\1":Ljava/util/Set;
    .local v17, "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    invoke-virtual {v15}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v10

    invoke-static {v10, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v10, "$this$forEach\\4":Ljava/util/Iterator;
    const/4 v4, 0x0

    .line 2515
    .local v4, "$i$f$forEach\\4\\2042":I
    nop

    :goto_bf
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_df

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\4":Ljava/lang/Object;
    move-object/from16 v18, v12

    check-cast v18, Ljava/lang/String;

    move-object/from16 v19, v18

    .local v19, "it\\5":Ljava/lang/String;
    const/16 v18, 0x0

    .line 2042
    .local v18, "$i$a$-forEach-NativeAuthBridge$checkBranchCloudData$1$result$1$2\\5\\2515\\1":I
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move/from16 v20, v4

    move-object/from16 v4, v19

    .end local v19    # "it\\5":Ljava/lang/String;
    .local v4, "it\\5":Ljava/lang/String;
    .local v20, "$i$f$forEach\\4\\2042":I
    invoke-interface {v9, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2515
    nop

    .end local v4    # "it\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-forEach-NativeAuthBridge$checkBranchCloudData$1$result$1$2\\5\\2515\\1":I
    move/from16 v4, v20

    .end local v12    # "element\\4":Ljava/lang/Object;
    goto :goto_bf

    .line 2516
    .end local v20    # "$i$f$forEach\\4\\2042":I
    .local v4, "$i$f$forEach\\4\\2042":I
    :cond_df
    move/from16 v20, v4

    .line 2043
    .end local v4    # "$i$f$forEach\\4\\2042":I
    .end local v10    # "$this$forEach\\4":Ljava/util/Iterator;
    move-object v4, v9

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$any\\6":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 2517
    .local v10, "$i$f$any\\6\\2043":I
    instance-of v12, v4, Ljava/util/Collection;

    const/16 v18, 0x1

    move-object/from16 v19, v4

    .end local v4    # "$this$any\\6":Ljava/lang/Iterable;
    .local v19, "$this$any\\6":Ljava/lang/Iterable;
    const/4 v4, 0x0

    if-eqz v12, :cond_fc

    move-object/from16 v12, v19

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_fc

    move-object/from16 v24, v9

    move v9, v4

    goto :goto_139

    .line 2518
    :cond_fc
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_100
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_134

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element\\6":Ljava/lang/Object;
    move-object/from16 v21, v20

    check-cast v21, Ljava/lang/String;

    move-object/from16 v23, v21

    .local v23, "key\\7":Ljava/lang/String;
    const/16 v21, 0x0

    .line 2043
    .local v21, "$i$a$-any-NativeAuthBridge$checkBranchCloudData$1$result$1$changed$1\\7\\2518\\1":I
    move-object/from16 v24, v9

    move-object/from16 v9, v23

    move/from16 v23, v10

    .end local v10    # "$i$f$any\\6\\2043":I
    .local v9, "key\\7":Ljava/lang/String;
    .local v23, "$i$f$any\\6\\2043":I
    .local v24, "keys\\1":Ljava/util/Set;
    invoke-virtual {v11, v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    move-object/from16 v25, v12

    invoke-virtual {v15, v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    if-eq v10, v12, :cond_127

    move/from16 v9, v18

    goto :goto_128

    :cond_127
    move v9, v4

    .line 2518
    .end local v9    # "key\\7":Ljava/lang/String;
    .end local v21    # "$i$a$-any-NativeAuthBridge$checkBranchCloudData$1$result$1$changed$1\\7\\2518\\1":I
    :goto_128
    if-eqz v9, :cond_12d

    move/from16 v9, v18

    goto :goto_139

    :cond_12d
    move/from16 v10, v23

    move-object/from16 v9, v24

    move-object/from16 v12, v25

    goto :goto_100

    .line 2519
    .end local v20    # "element\\6":Ljava/lang/Object;
    .end local v23    # "$i$f$any\\6\\2043":I
    .end local v24    # "keys\\1":Ljava/util/Set;
    .local v9, "keys\\1":Ljava/util/Set;
    .restart local v10    # "$i$f$any\\6\\2043":I
    :cond_134
    move-object/from16 v24, v9

    move/from16 v23, v10

    .end local v9    # "keys\\1":Ljava/util/Set;
    .end local v10    # "$i$f$any\\6\\2043":I
    .restart local v23    # "$i$f$any\\6\\2043":I
    .restart local v24    # "keys\\1":Ljava/util/Set;
    move v9, v4

    .line 2043
    .end local v19    # "$this$any\\6":Ljava/lang/Iterable;
    .end local v23    # "$i$f$any\\6\\2043":I
    :goto_139
    nop

    .line 2044
    .local v9, "changed\\1":Z
    if-nez v9, :cond_14b

    .line 2045
    new-instance v0, Lkotlin/Pair;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v15}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_204

    .line 2047
    :cond_14b
    invoke-virtual {v8}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v10

    if-eqz v10, :cond_15e

    invoke-virtual {v10}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_15f

    :cond_15e
    const/4 v10, 0x0

    :goto_15f
    invoke-static {v10, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_20a

    .line 2048
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/api/data?branch_id="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Lorg/json/JSONObject;

    .line 2049
    .local v10, "response\\1":Lorg/json/JSONObject;
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_188

    move-object v5, v15

    .line 2050
    .local v5, "fullRevisions\\1":Lorg/json/JSONObject;
    :cond_188
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 2051
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v19

    if-nez v19, :cond_198

    new-instance v19, Lorg/json/JSONObject;

    invoke-direct/range {v19 .. v19}, Lorg/json/JSONObject;-><init>()V

    :cond_198
    move-object/from16 v4, v19

    invoke-virtual {v12, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2052
    invoke-virtual {v0, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2050
    nop

    .line 2053
    .local v0, "payload\\1":Lorg/json/JSONObject;
    const/4 v4, 0x0

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v11, v6, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-eq v7, v4, :cond_1f6

    .line 2054
    invoke-virtual {v8}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v4

    if-eqz v4, :cond_1c1

    invoke-virtual {v4}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_1c2

    :cond_1c1
    const/4 v12, 0x0

    :goto_1c2
    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f0

    .line 2055
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/api/branches/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/products"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v7, "null cannot be cast to non-null type org.json.JSONArray"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lorg/json/JSONArray;

    invoke-virtual {v0, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1f6

    .line 2054
    :cond_1f0
    new-instance v4, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v4}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .end local p3    # "$branchId":Ljava/lang/String;
    throw v4

    .line 2057
    .restart local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .restart local p3    # "$branchId":Ljava/lang/String;
    :cond_1f6
    :goto_1f6
    new-instance v4, Lkotlin/Pair;

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v6, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v4

    .line 2058
    .end local v0    # "payload\\1":Lorg/json/JSONObject;
    .end local v5    # "fullRevisions\\1":Lorg/json/JSONObject;
    .end local v10    # "response\\1":Lorg/json/JSONObject;
    :goto_204
    nop

    .line 2034
    .end local v9    # "changed\\1":Z
    .end local v11    # "known\\1":Lorg/json/JSONObject;
    .end local v14    # "revisionResponse\\1":Lorg/json/JSONObject;
    .end local v15    # "revisions\\1":Lorg/json/JSONObject;
    .end local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .end local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v24    # "keys\\1":Ljava/util/Set;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_237

    .line 2047
    .restart local v9    # "changed\\1":Z
    .restart local v11    # "known\\1":Lorg/json/JSONObject;
    .restart local v14    # "revisionResponse\\1":Lorg/json/JSONObject;
    .restart local v15    # "revisions\\1":Lorg/json/JSONObject;
    .restart local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v24    # "keys\\1":Ljava/util/Set;
    :cond_20a
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .end local p3    # "$branchId":Ljava/lang/String;
    throw v0

    .line 2037
    .end local v11    # "known\\1":Lorg/json/JSONObject;
    .end local v14    # "revisionResponse\\1":Lorg/json/JSONObject;
    .end local v15    # "revisions\\1":Lorg/json/JSONObject;
    .end local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .end local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v24    # "keys\\1":Ljava/util/Set;
    .restart local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .local v9, "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .local v10, "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .restart local p3    # "$branchId":Ljava/lang/String;
    :cond_210
    move-object/from16 v22, v9

    move/from16 v17, v10

    .end local v9    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v10    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "Invalid sync revisions."

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .end local p3    # "$branchId":Ljava/lang/String;
    throw v0

    .line 2035
    .end local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .end local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local v9    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v10    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .restart local p3    # "$branchId":Ljava/lang/String;
    :cond_21c
    move-object/from16 v13, p2

    move-object/from16 v22, v9

    move/from16 v17, v10

    .end local v9    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v10    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .restart local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .end local p3    # "$branchId":Ljava/lang/String;
    throw v0
    :try_end_228
    .catchall {:try_start_3d .. :try_end_228} :catchall_228

    .line 2034
    .end local v17    # "$i$a$-runCatching-NativeAuthBridge$checkBranchCloudData$1$result$1\\1\\2034\\0":I
    .end local v22    # "$this$checkBranchCloudData_u24lambda_u2417_u24lambda_u2414\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v8    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$knownRevisionsJson":Ljava/lang/String;
    .restart local p3    # "$branchId":Ljava/lang/String;
    :catchall_228
    move-exception v0

    goto :goto_22d

    :catchall_22a
    move-exception v0

    move-object/from16 v13, p2

    :goto_22d
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2060
    .local v0, "result":Ljava/lang/Object;
    :goto_237
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    if-nez v4, :cond_267

    move-object v4, v0

    check-cast v4, Lkotlin/Pair;

    const/4 v5, 0x0

    .local v5, "$i$a$-fold-NativeAuthBridge$checkBranchCloudData$1$1\\8\\2060\\0":I
    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .local v6, "changed\\8":Z
    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    const-string v7, "component2(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    .line 2062
    .local v4, "payload\\8":Ljava/lang/String;
    const-string v7, ""

    if-eqz v6, :cond_260

    iget-object v9, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v9, v2, v3, v4, v7}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataLoadResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_265

    .line 2063
    :cond_260
    iget-object v9, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v9, v2, v3, v4, v7}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataChecked$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2064
    :goto_265
    nop

    .end local v4    # "payload\\8":Ljava/lang/String;
    .end local v5    # "$i$a$-fold-NativeAuthBridge$checkBranchCloudData$1$1\\8\\2060\\0":I
    .end local v6    # "changed\\8":Z
    goto :goto_297

    .line 2060
    .local v4, "error\\9":Ljava/lang/Throwable;
    :cond_267
    const/4 v5, 0x0

    .line 2066
    .local v5, "$i$a$-fold-NativeAuthBridge$checkBranchCloudData$1$2\\9\\2060\\0":I
    nop

    .line 2067
    instance-of v6, v4, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v6, :cond_270

    const-string v6, "Cloudflare isn\'t online yet. Your phone\'s saved copy is still available."

    goto :goto_28e

    .line 2068
    :cond_270
    instance-of v6, v4, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v6, :cond_277

    const-string v6, "Log in again to sync your Cloudflare data."

    goto :goto_28e

    .line 2069
    :cond_277
    instance-of v6, v4, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    const-string v7, "Couldn\'t check Cloudflare for updates."

    if-eqz v6, :cond_28d

    move-object v6, v4

    check-cast v6, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v6}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v6

    const/16 v9, 0x194

    if-ne v6, v9, :cond_28b

    .line 2070
    const-string v6, "Cloud sync needs a server update. Tap Update server in AppMama."

    goto :goto_28e

    .line 2072
    :cond_28b
    move-object v6, v7

    goto :goto_28e

    .line 2074
    :cond_28d
    move-object v6, v7

    .line 2066
    :goto_28e
    nop

    .line 2076
    .local v6, "message\\9":Ljava/lang/String;
    iget-object v7, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v9, "{}"

    invoke-virtual {v7, v2, v3, v9, v6}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataChecked$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2077
    nop

    .line 2060
    .end local v4    # "error\\9":Ljava/lang/Throwable;
    .end local v5    # "$i$a$-fold-NativeAuthBridge$checkBranchCloudData$1$2\\9\\2060\\0":I
    .end local v6    # "message\\9":Ljava/lang/String;
    :goto_297
    nop

    .line 2079
    return-void
.end method

.method static final createBranchProduct$lambda$34(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 5
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$body"    # Lorg/json/JSONObject;

    .line 2253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method static final createBranchProduct$lambda$37(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "result"    # Lkotlin/Result;

    .line 2255
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_1f

    check-cast v0, Lorg/json/JSONObject;

    .local v0, "product\\1":Lorg/json/JSONObject;
    const/4 v1, 0x0

    .line 2257
    .local v1, "$i$a$-fold-NativeAuthBridge$createBranchProduct$2$1\\1\\2255\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, ""

    invoke-virtual {v2, p1, v3, v4}, Lcom/unnatimarble/inventory/MainActivity;->branchProductCreateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2258
    nop

    .line 2255
    .end local v0    # "product\\1":Lorg/json/JSONObject;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$createBranchProduct$2$1\\1\\2255\\0":I
    :goto_1e
    goto :goto_6d

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_1f
    const/4 v0, 0x0

    .line 2260
    .local v0, "$i$a$-fold-NativeAuthBridge$createBranchProduct$2$2\\2\\2255\\0":I
    nop

    .line 2261
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_28

    const-string v2, "Item server isn\'t online yet."

    goto :goto_63

    .line 2262
    :cond_28
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_2f

    const-string v2, "Log in again to save this item."

    goto :goto_63

    .line 2263
    :cond_2f
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v2, :cond_61

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x199

    if-ne v2, v3, :cond_50

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v2

    const-string v3, "duplicate_product"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 2264
    const-string v2, "An item with this name is already added. Open it from the item list to edit it."

    goto :goto_63

    .line 2265
    :cond_50
    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_5e

    .line 2266
    const-string v2, "Branch item saving needs a server update. Tap Update server in AppMama."

    goto :goto_63

    .line 2268
    :cond_5e
    const-string v2, "Item details weren\'t accepted. Check the name, category, unit and price."

    goto :goto_63

    .line 2270
    :cond_61
    const-string v2, "Couldn\'t save this item. Check the connection and try again."

    .line 2260
    :goto_63
    nop

    .line 2272
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "{}"

    invoke-virtual {v3, p1, v4, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductCreateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2273
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$createBranchProduct$2$2\\2\\2255\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_1e

    .line 2275
    :goto_6d
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final createWorkspaceInvite$lambda$3(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;
    .registers 3
    .param p0, "backend"    # Lcom/unnatimarble/inventory/backend/Backend;

    const-string v0, "backend"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1893
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "/api/workspace/invite"

    invoke-virtual {p0, v1, v0}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method static final deleteAccount$lambda$1(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;
    .registers 5
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "result"    # Lkotlin/Result;

    .line 1875
    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1e

    .local v0, "error\\1":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 1876
    .local v1, "$i$a$-let-NativeAuthBridge$deleteAccount$1$message$1\\1\\1875\\0":I
    nop

    .line 1877
    instance-of v2, v0, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_13

    const-string v2, "Connect to the internet to delete this account."

    goto :goto_1c

    .line 1878
    :cond_13
    instance-of v2, v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_1a

    const-string v2, "Log in again to delete this account."

    goto :goto_1c

    .line 1879
    :cond_1a
    const-string v2, "Couldn\'t delete this account. Try again."

    .line 1880
    :goto_1c
    nop

    .line 1875
    .end local v0    # "error\\1":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-let-NativeAuthBridge$deleteAccount$1$message$1\\1\\1875\\0":I
    goto :goto_1f

    :cond_1e
    const/4 v2, 0x0

    .line 1881
    :goto_1f
    if-nez v2, :cond_23

    const-string v2, ""

    .line 1875
    :cond_23
    nop

    .line 1882
    .local v2, "message":Ljava/lang/String;
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->accountDeletionResult$app(ZLjava/lang/String;)V

    .line 1883
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final deleteBranchProduct$lambda$42(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Lorg/json/JSONObject;
    .registers 5
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$productId"    # I

    .line 2327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/backend/Backend;->delete(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method static final deleteBranchProduct$lambda$45(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$productId"    # I
    .param p3, "result"    # Lkotlin/Result;

    .line 2329
    invoke-virtual {p3}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_15

    check-cast v0, Lorg/json/JSONObject;

    .local v0, "it\\1":Lorg/json/JSONObject;
    const/4 v1, 0x0

    .line 2330
    .local v1, "$i$a$-fold-NativeAuthBridge$deleteBranchProduct$2$1\\1\\2329\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v3, ""

    invoke-virtual {v2, p1, p2, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchProductDeleteResult$app(Ljava/lang/String;ILjava/lang/String;)V

    .line 2329
    .end local v0    # "it\\1":Lorg/json/JSONObject;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$deleteBranchProduct$2$1\\1\\2329\\0":I
    :goto_14
    goto :goto_44

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_15
    const/4 v0, 0x0

    .line 2332
    .local v0, "$i$a$-fold-NativeAuthBridge$deleteBranchProduct$2$2\\2\\2329\\0":I
    nop

    .line 2333
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_1e

    const-string v2, "Connect to the internet to delete this item."

    goto :goto_3c

    .line 2334
    :cond_1e
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_25

    const-string v2, "Log in again to delete this item."

    goto :goto_3c

    .line 2335
    :cond_25
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v2, :cond_3a

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_37

    .line 2336
    const-string v2, "This item could not be found on the server. Refresh the item list and try again."

    goto :goto_3c

    .line 2338
    :cond_37
    const-string v2, "Couldn\'t delete this item. Try again."

    goto :goto_3c

    .line 2340
    :cond_3a
    const-string v2, "Couldn\'t delete this item. Check the connection and try again."

    .line 2332
    :goto_3c
    nop

    .line 2342
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v3, p1, p2, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductDeleteResult$app(Ljava/lang/String;ILjava/lang/String;)V

    .line 2343
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$deleteBranchProduct$2$2\\2\\2329\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_14

    .line 2345
    :goto_44
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final enableFingerprint$lambda$54(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;

    .line 2389
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->authenticateFingerprint$app(Z)V

    return-void
.end method

.method private final hmac([B[B)[B
    .registers 6
    .param p1, "key"    # [B
    .param p2, "message"    # [B

    .line 2505
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 2506
    .local v1, "mac":Ljavax/crypto/Mac;
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v2, Ljava/security/Key;

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 2507
    invoke-virtual {v1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v0

    const-string v2, "doFinal(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method static final joinWorkspace$lambda$4(Ljava/lang/String;Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;
    .registers 4
    .param p0, "$code"    # Ljava/lang/String;
    .param p1, "backend"    # Lcom/unnatimarble/inventory/backend/Backend;

    const-string v0, "backend"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1903
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "code"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "/api/workspace/join"

    invoke-virtual {p1, v1, v0}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method static final loadBranchCloudData$lambda$10(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 27
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$userId"    # Ljava/lang/String;
    .param p2, "$branchId"    # Ljava/lang/String;
    .param p3, "$localSnapshotJson"    # Ljava/lang/String;
    .param p4, "$allowedKeys"    # Ljava/util/Set;

    .line 1985
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "revisions"

    const-string v4, "null cannot be cast to non-null type org.json.JSONObject"

    const-string v5, "data"

    sget-object v6, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v7, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v6, v7}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v6

    .line 1986
    .local v6, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :try_start_16
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v8, p0

    .local v8, "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    const/4 v9, 0x0

    .line 1987
    .local v9, "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    invoke-virtual {v6}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v10

    if-eqz v10, :cond_2e

    invoke-virtual {v10}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2f

    :cond_2e
    const/4 v10, 0x0

    :goto_2f
    invoke-static {v10, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_13e

    .line 1988
    new-instance v10, Lorg/json/JSONTokener;
    :try_end_37
    .catchall {:try_start_16 .. :try_end_37} :catchall_14c

    move-object/from16 v11, p3

    :try_start_39
    invoke-direct {v10, v11}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v10

    instance-of v12, v10, Lorg/json/JSONObject;

    if-eqz v12, :cond_47

    check-cast v10, Lorg/json/JSONObject;

    goto :goto_48

    :cond_47
    const/4 v10, 0x0

    :goto_48
    if-eqz v10, :cond_132

    .line 1990
    .local v10, "local\\1":Lorg/json/JSONObject;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "/api/data?branch_id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Lorg/json/JSONObject;

    .line 1991
    .local v12, "response\\1":Lorg/json/JSONObject;
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_71

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 1992
    .local v13, "data\\1":Lorg/json/JSONObject;
    :cond_71
    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v14, :cond_7c

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 1993
    .local v14, "revisions\\1":Lorg/json/JSONObject;
    :cond_7c
    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_80
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_116

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    move-object/from16 v17, v16

    .line 1994
    .local v17, "dataKey\\1":Ljava/lang/String;
    move-object/from16 v7, v17

    .end local v17    # "dataKey\\1":Ljava/lang/String;
    .local v7, "dataKey\\1":Ljava/lang/String;
    invoke-virtual {v13, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_10c

    .line 1995
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v17

    if-nez v17, :cond_9d

    goto :goto_80

    :cond_9d
    move-object/from16 v18, v17

    .line 1996
    .local v18, "localData\\1":Lorg/json/JSONArray;
    invoke-virtual {v6}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v17

    if-eqz v17, :cond_b8

    invoke-virtual/range {v17 .. v17}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v21, v17

    move-object/from16 v17, v8

    move-object/from16 v8, v21

    goto :goto_bb

    :cond_b8
    move-object/from16 v17, v8

    const/4 v8, 0x0

    .end local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .local v17, "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    :goto_bb
    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_100

    .line 1997
    nop

    .line 1998
    const-string v8, "/api/data"

    .line 1999
    move/from16 v19, v9

    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .local v19, "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 2000
    move-object/from16 v20, v10

    .end local v10    # "local\\1":Lorg/json/JSONObject;
    .local v20, "local\\1":Lorg/json/JSONObject;
    const-string v10, "branch_id"

    invoke-virtual {v9, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    .line 2001
    const-string v10, "data_key"

    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    .line 2002
    move-object/from16 v10, v18

    .end local v18    # "localData\\1":Lorg/json/JSONArray;
    .local v10, "localData\\1":Lorg/json/JSONArray;
    invoke-virtual {v9, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    .line 1997
    invoke-virtual {v6, v8, v9}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lorg/json/JSONObject;

    .line 2004
    .local v8, "saved\\1":Lorg/json/JSONObject;
    invoke-virtual {v13, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2005
    const-string v9, "revision"

    move-object/from16 v18, v4

    const/4 v4, 0x1

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v14, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object/from16 v8, v17

    move-object/from16 v4, v18

    move/from16 v9, v19

    move-object/from16 v10, v20

    .end local v8    # "saved\\1":Lorg/json/JSONObject;
    .end local v10    # "localData\\1":Lorg/json/JSONArray;
    goto :goto_80

    .line 1996
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v20    # "local\\1":Lorg/json/JSONObject;
    .restart local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .local v10, "local\\1":Lorg/json/JSONObject;
    .restart local v18    # "localData\\1":Lorg/json/JSONArray;
    :cond_100
    move/from16 v19, v9

    move-object/from16 v20, v10

    move-object/from16 v10, v18

    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v18    # "localData\\1":Lorg/json/JSONArray;
    .local v10, "localData\\1":Lorg/json/JSONArray;
    .restart local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v20    # "local\\1":Lorg/json/JSONObject;
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$branchId":Ljava/lang/String;
    .end local p3    # "$localSnapshotJson":Ljava/lang/String;
    .end local p4    # "$allowedKeys":Ljava/util/Set;
    throw v0

    .line 1994
    .end local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v20    # "local\\1":Lorg/json/JSONObject;
    .restart local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .local v8, "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .local v10, "local\\1":Lorg/json/JSONObject;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$branchId":Ljava/lang/String;
    .restart local p3    # "$localSnapshotJson":Ljava/lang/String;
    .restart local p4    # "$allowedKeys":Ljava/util/Set;
    :cond_10c
    move-object/from16 v18, v4

    move-object/from16 v17, v8

    move/from16 v19, v9

    move-object/from16 v20, v10

    .end local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v10    # "local\\1":Lorg/json/JSONObject;
    .restart local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v20    # "local\\1":Lorg/json/JSONObject;
    goto/16 :goto_80

    .line 2007
    .end local v7    # "dataKey\\1":Ljava/lang/String;
    .end local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v20    # "local\\1":Lorg/json/JSONObject;
    .restart local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v10    # "local\\1":Lorg/json/JSONObject;
    :cond_116
    move-object/from16 v17, v8

    move/from16 v19, v9

    move-object/from16 v20, v10

    .end local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v10    # "local\\1":Lorg/json/JSONObject;
    .restart local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v20    # "local\\1":Lorg/json/JSONObject;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1986
    .end local v12    # "response\\1":Lorg/json/JSONObject;
    .end local v13    # "data\\1":Lorg/json/JSONObject;
    .end local v14    # "revisions\\1":Lorg/json/JSONObject;
    .end local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .end local v20    # "local\\1":Lorg/json/JSONObject;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_159

    .line 1989
    .restart local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    :cond_132
    move-object/from16 v17, v8

    move/from16 v19, v9

    .end local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "The saved data isn\'t a list."

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$branchId":Ljava/lang/String;
    .end local p3    # "$localSnapshotJson":Ljava/lang/String;
    .end local p4    # "$allowedKeys":Ljava/util/Set;
    throw v0

    .line 1987
    .end local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$branchId":Ljava/lang/String;
    .restart local p3    # "$localSnapshotJson":Ljava/lang/String;
    .restart local p4    # "$allowedKeys":Ljava/util/Set;
    :cond_13e
    move-object/from16 v11, p3

    move-object/from16 v17, v8

    move/from16 v19, v9

    .end local v8    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v9    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    new-instance v0, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$branchId":Ljava/lang/String;
    .end local p3    # "$localSnapshotJson":Ljava/lang/String;
    .end local p4    # "$allowedKeys":Ljava/util/Set;
    throw v0
    :try_end_14a
    .catchall {:try_start_39 .. :try_end_14a} :catchall_14a

    .line 1986
    .end local v17    # "$this$loadBranchCloudData_u24lambda_u2410_u24lambda_u248\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v19    # "$i$a$-runCatching-NativeAuthBridge$loadBranchCloudData$1$result$1\\1\\1986\\0":I
    .restart local v6    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$branchId":Ljava/lang/String;
    .restart local p3    # "$localSnapshotJson":Ljava/lang/String;
    .restart local p4    # "$allowedKeys":Ljava/util/Set;
    :catchall_14a
    move-exception v0

    goto :goto_14f

    :catchall_14c
    move-exception v0

    move-object/from16 v11, p3

    :goto_14f
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2009
    .local v0, "result":Ljava/lang/Object;
    :goto_159
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    if-eqz v4, :cond_19a

    .local v4, "error\\2":Ljava/lang/Throwable;
    const/4 v5, 0x0

    .line 2010
    .local v5, "$i$a$-let-NativeAuthBridge$loadBranchCloudData$1$message$1\\2\\2009\\0":I
    nop

    .line 2011
    instance-of v7, v4, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v7, :cond_168

    const-string v7, "Cloudflare server isn\'t online yet. Your data is still on this phone."

    goto :goto_198

    .line 2012
    :cond_168
    instance-of v7, v4, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v7, :cond_16f

    const-string v7, "Log in again to sync your Cloudflare data."

    goto :goto_198

    .line 2013
    :cond_16f
    instance-of v7, v4, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v7, :cond_196

    .line 2014
    move-object v7, v4

    check-cast v7, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v7}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v7

    const/16 v8, 0x194

    if-ne v7, v8, :cond_181

    const-string v7, "Cloud sync needs a server update. Tap Update server in AppMama."

    goto :goto_198

    .line 2015
    :cond_181
    move-object v7, v4

    check-cast v7, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v7}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v7

    const-string v8, "data_too_large"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_193

    const-string v7, "This saved list is too large to sync. Your data is still on this phone."

    goto :goto_198

    .line 2016
    :cond_193
    const-string v7, "Cloudflare couldn\'t load this branch. Your data is still on this phone."

    goto :goto_198

    .line 2018
    :cond_196
    const-string v7, "Couldn\'t connect to Cloudflare. Your data is still on this phone."

    .line 2019
    :goto_198
    nop

    .line 2009
    .end local v4    # "error\\2":Ljava/lang/Throwable;
    .end local v5    # "$i$a$-let-NativeAuthBridge$loadBranchCloudData$1$message$1\\2\\2009\\0":I
    goto :goto_19b

    :cond_19a
    const/4 v7, 0x0

    .line 2020
    :goto_19b
    if-nez v7, :cond_19f

    const-string v7, ""

    .line 2009
    :cond_19f
    nop

    .line 2021
    .local v7, "message":Ljava/lang/String;
    iget-object v4, v1, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ab

    const-string v5, "{}"

    goto :goto_1ac

    :cond_1ab
    move-object v5, v0

    :goto_1ac
    const-string v8, "getOrDefault(...)"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v2, v3, v5, v7}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataLoadResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2022
    return-void
.end method

.method static final loadBranchProductPhotos$lambda$30(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$productId"    # I

    .line 2213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/photos"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    .line 2214
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "photos"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_3b

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    :cond_3b
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static final loadBranchProductPhotos$lambda$33(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;
    .registers 9
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$productId"    # I
    .param p3, "result"    # Lkotlin/Result;

    .line 2216
    invoke-virtual {p3}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_18

    check-cast v0, Ljava/lang/String;

    .local v0, "photos\\1":Ljava/lang/String;
    const/4 v1, 0x0

    .line 2217
    .local v1, "$i$a$-fold-NativeAuthBridge$loadBranchProductPhotos$2$1\\1\\2216\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, ""

    invoke-virtual {v2, p1, p2, v0, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchProductPhotosResult$app(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 2216
    .end local v0    # "photos\\1":Ljava/lang/String;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$loadBranchProductPhotos$2$1\\1\\2216\\0":I
    :goto_17
    goto :goto_49

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_18
    const/4 v0, 0x0

    .line 2219
    .local v0, "$i$a$-fold-NativeAuthBridge$loadBranchProductPhotos$2$2\\2\\2216\\0":I
    nop

    .line 2220
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_21

    const-string v2, "Connect to the internet to load this item\'s photos."

    goto :goto_3f

    .line 2221
    :cond_21
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_28

    const-string v2, "Log in again to load this item\'s photos."

    goto :goto_3f

    .line 2222
    :cond_28
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    const-string v3, "Couldn\'t load the item\'s photos. Try again."

    if-eqz v2, :cond_3e

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v4, 0x194

    if-ne v2, v4, :cond_3c

    .line 2223
    const-string v2, "Saved item photos need a server update. Tap Update server in AppMama."

    goto :goto_3f

    .line 2225
    :cond_3c
    move-object v2, v3

    goto :goto_3f

    .line 2227
    :cond_3e
    move-object v2, v3

    .line 2219
    :goto_3f
    nop

    .line 2229
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "[]"

    invoke-virtual {v3, p1, p2, v4, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductPhotosResult$app(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 2230
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$loadBranchProductPhotos$2$2\\2\\2216\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_17

    .line 2232
    :goto_49
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final loadBranchProducts$lambda$22(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;

    .line 2154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONArray"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static final loadBranchProducts$lambda$25(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "result"    # Lkotlin/Result;

    .line 2156
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_19

    check-cast v0, Ljava/lang/String;

    .local v0, "products\\1":Ljava/lang/String;
    const/4 v1, 0x0

    .line 2158
    .local v1, "$i$a$-fold-NativeAuthBridge$loadBranchProducts$2$1\\1\\2156\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, ""

    invoke-virtual {v2, p1, v0, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchProductsResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2159
    nop

    .line 2156
    .end local v0    # "products\\1":Ljava/lang/String;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$loadBranchProducts$2$1\\1\\2156\\0":I
    :goto_18
    goto :goto_4a

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_19
    const/4 v0, 0x0

    .line 2161
    .local v0, "$i$a$-fold-NativeAuthBridge$loadBranchProducts$2$2\\2\\2156\\0":I
    nop

    .line 2162
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_22

    const-string v2, "Branch inventory server isn\'t online yet."

    goto :goto_40

    .line 2163
    :cond_22
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_29

    const-string v2, "Log in again to load branch inventory."

    goto :goto_40

    .line 2164
    :cond_29
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v2, :cond_3e

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_3b

    .line 2165
    const-string v2, "Branch inventory needs a server update. Tap Update server in AppMama."

    goto :goto_40

    .line 2167
    :cond_3b
    const-string v2, "Couldn\'t load this branch\'s inventory. Try again."

    goto :goto_40

    .line 2169
    :cond_3e
    const-string v2, "Couldn\'t connect to this branch\'s inventory. Check the connection."

    .line 2161
    :goto_40
    nop

    .line 2171
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "[]"

    invoke-virtual {v3, p1, v4, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductsResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2172
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$loadBranchProducts$2$2\\2\\2156\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_18

    .line 2174
    :goto_4a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final loadBranchStock$lambda$26(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;

    .line 2185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONArray"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONArray;

    .line 2186
    .local v0, "products":Lorg/json/JSONArray;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/api/data?branch_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lorg/json/JSONObject;

    .line 2187
    .local v1, "branchData":Lorg/json/JSONObject;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "products"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "data"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_5a

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :cond_5a
    const-string v4, "branchData"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method static final loadBranchStock$lambda$29(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "result"    # Lkotlin/Result;

    .line 2189
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_18

    check-cast v0, Ljava/lang/String;

    .local v0, "payload\\1":Ljava/lang/String;
    const/4 v1, 0x0

    .line 2190
    .local v1, "$i$a$-fold-NativeAuthBridge$loadBranchStock$2$1\\1\\2189\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, ""

    invoke-virtual {v2, p1, v0, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchStockResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2189
    .end local v0    # "payload\\1":Ljava/lang/String;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$loadBranchStock$2$1\\1\\2189\\0":I
    :goto_17
    goto :goto_49

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_18
    const/4 v0, 0x0

    .line 2192
    .local v0, "$i$a$-fold-NativeAuthBridge$loadBranchStock$2$2\\2\\2189\\0":I
    nop

    .line 2193
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_21

    const-string v2, "Stock server isn\'t online yet. Connect to the internet and try again."

    goto :goto_3f

    .line 2194
    :cond_21
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_28

    const-string v2, "Log in again to sync this branch\'s stock."

    goto :goto_3f

    .line 2195
    :cond_28
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v2, :cond_3d

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_3a

    const-string v2, "Stock sync needs a server update. Tap Update server in AppMama."

    goto :goto_3f

    .line 2196
    :cond_3a
    const-string v2, "Couldn\'t sync this branch\'s stock. Try again."

    goto :goto_3f

    .line 2197
    :cond_3d
    const-string v2, "Couldn\'t connect to the stock server. Check the connection and try again."

    .line 2192
    :goto_3f
    nop

    .line 2199
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "{}"

    invoke-virtual {v3, p1, v4, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchStockResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2200
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$loadBranchStock$2$2\\2\\2189\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_17

    .line 2202
    :goto_49
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final loadWorkspace$lambda$2(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;
    .registers 3
    .param p0, "backend"    # Lcom/unnatimarble/inventory/backend/Backend;

    const-string v0, "backend"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1888
    const-string v0, "/api/workspace"

    invoke-virtual {p0, v0}, Lcom/unnatimarble/inventory/backend/Backend;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final passwordError(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 2490
    nop

    .line 2491
    instance-of v0, p1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v0, :cond_8

    const-string v0, "The server isn\'t online yet."

    goto :goto_63

    .line 2492
    :cond_8
    instance-of v0, p1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v0, :cond_5a

    move-object v0, p1

    check-cast v0, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_64

    :goto_1a
    goto :goto_57

    :sswitch_1b
    const-string v1, "identifier_already_registered"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_1a

    .line 2493
    :cond_24
    const-string v0, "An account already uses these details. Log in instead."

    goto :goto_63

    .line 2492
    :sswitch_27
    const-string v1, "google_account_exists"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_1a

    .line 2494
    :cond_30
    const-string v0, "This email already has an account. Use its password or a different email."

    goto :goto_63

    .line 2492
    :sswitch_33
    const-string v1, "too_many_attempts"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_1a

    .line 2496
    :cond_3c
    const-string v0, "Too many attempts. Wait 15 minutes and try again."

    goto :goto_63

    .line 2492
    :sswitch_3f
    const-string v1, "invalid_credentials"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto :goto_1a

    .line 2495
    :cond_48
    const-string v0, "Mobile/email or password didn\'t match."

    goto :goto_63

    .line 2492
    :sswitch_4b
    const-string v1, "invalid_input"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    goto :goto_1a

    .line 2497
    :cond_54
    const-string v0, "Check your details and password, then try again."

    goto :goto_63

    .line 2498
    :goto_57
    const-string v0, "The server couldn\'t complete login. Try again."

    goto :goto_63

    .line 2500
    :cond_5a
    instance-of v0, p1, Ljava/lang/IllegalArgumentException;

    if-eqz v0, :cond_61

    const-string v0, "Enter a valid email or mobile number and a password with at least 8 characters."

    goto :goto_63

    .line 2501
    :cond_61
    const-string v0, "Couldn\'t reach the server. Check the connection and try again."

    .line 2502
    :goto_63
    return-object v0

    :sswitch_data_64
    .sparse-switch
        -0x326de87e -> :sswitch_4b
        0x1bff38b4 -> :sswitch_3f
        0x317c1d7b -> :sswitch_33
        0x3f13c174 -> :sswitch_27
        0x799f3c1f -> :sswitch_1b
    .end sparse-switch
.end method

.method private final performPasswordAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "identifier"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "created"    # Z

    .line 2415
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v6

    .line 2416
    .local v6, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;

    move-object v8, p0

    move-object v7, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "identifier":Ljava/lang/String;
    .end local p3    # "password":Ljava/lang/String;
    .end local p4    # "created":Z
    .local v3, "identifier":Ljava/lang/String;
    .local v4, "password":Ljava/lang/String;
    .local v5, "created":Z
    .local v7, "name":Ljava/lang/String;
    invoke-direct/range {v2 .. v8}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    new-instance p1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0, v5}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Z)V

    invoke-virtual {v6, v2, p1}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2488
    return-void
.end method

.method static final performPasswordAuth$lambda$57(Ljava/lang/String;Ljava/lang/String;ZLcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lcom/unnatimarble/inventory/NativeAuthBridge;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    .registers 38
    .param p0, "$identifier"    # Ljava/lang/String;
    .param p1, "$password"    # Ljava/lang/String;
    .param p2, "$created"    # Z
    .param p3, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p4, "$name"    # Ljava/lang/String;
    .param p5, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;

    .line 2417
    move-object/from16 v1, p1

    move-object/from16 v2, p5

    sget-object v0, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    move-object/from16 v3, p0

    invoke-virtual {v0, v3}, Lcom/unnatimarble/inventory/PasswordProof;->normalizeIdentifier(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "invalid_input"

    if-eqz v0, :cond_21b

    move-object v5, v0

    .line 2418
    .local v5, "loginId":Ljava/lang/String;
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v6, "getBytes(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v0

    .line 2419
    .local v7, "passwordBytes":[B
    array-length v0, v7

    const/16 v8, 0x8

    if-gt v8, v0, :cond_28

    const/16 v8, 0x81

    if-ge v0, v8, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    if-eqz v0, :cond_215

    .line 2420
    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2422
    if-eqz p2, :cond_38

    const-string v0, "/auth/password/register/challenge"

    goto :goto_3a

    :cond_38
    const-string v0, "/auth/password/login/challenge"

    :goto_3a
    move-object/from16 v16, v0

    .line 2423
    .local v16, "challengePath":Ljava/lang/String;
    nop

    .line 2424
    nop

    .line 2425
    nop

    .line 2426
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "identifier"

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v17

    .line 2427
    nop

    .line 2423
    const/16 v20, 0x10

    const/16 v21, 0x0

    const-string v15, "POST"

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v14, p3

    invoke-static/range {v14 .. v21}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v8, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v0

    check-cast v9, Lorg/json/JSONObject;

    .line 2429
    .local v9, "challenge":Lorg/json/JSONObject;
    const-string v0, "challenge_id"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2430
    .local v10, "challengeId":Ljava/lang/String;
    const-string v11, "nonce"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2431
    .local v11, "nonce":Ljava/lang/String;
    sget-object v12, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    const-string v14, "salt"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "getString(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Lcom/unnatimarble/inventory/PasswordProof;->decodeBase64Url(Ljava/lang/String;)[B

    move-result-object v12

    .line 2432
    .local v12, "salt":[B
    const-string v14, "iterations"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 2433
    .local v13, "iterations":I
    sget-object v3, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    invoke-virtual {v3, v1, v12, v13}, Lcom/unnatimarble/inventory/PasswordProof;->deriveKeys(Ljava/lang/String;[BI)Lcom/unnatimarble/inventory/PasswordProof$Keys;

    move-result-object v3

    .line 2435
    .local v3, "keys":Lcom/unnatimarble/inventory/PasswordProof$Keys;
    nop

    .line 2436
    if-eqz p2, :cond_f1

    .line 2437
    nop

    .line 2438
    :try_start_90
    const-string v18, "POST"

    .line 2439
    const-string v19, "/auth/password/register"

    .line 2440
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 2441
    const-string v15, "name"

    if-nez p4, :cond_a0

    const-string v17, ""

    goto :goto_a2

    :cond_a0
    move-object/from16 v17, p4

    :goto_a2
    check-cast v17, Ljava/lang/CharSequence;

    invoke-static/range {v17 .. v17}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v15, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 2442
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 2443
    invoke-virtual {v1, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2444
    invoke-virtual {v0, v14, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 2445
    const-string v1, "stored_key"

    sget-object v4, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getStoredKey()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/unnatimarble/inventory/PasswordProof;->base64Url([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2446
    const-string v1, "server_key"

    sget-object v4, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getServerKey()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/unnatimarble/inventory/PasswordProof;->base64Url([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v20

    .line 2447
    nop

    .line 2437
    const/16 v23, 0x10

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, p3

    invoke-static/range {v17 .. v24}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    goto :goto_169

    .line 2450
    :cond_f1
    sget-object v1, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v3, v10, v11}, Lcom/unnatimarble/inventory/PasswordProof;->proof(Lcom/unnatimarble/inventory/PasswordProof$Keys;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    .line 2451
    .local v1, "proof":[B
    nop

    .line 2452
    const-string v18, "POST"

    .line 2453
    const-string v19, "/auth/password/login"

    .line 2454
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 2455
    invoke-virtual {v4, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2456
    const-string v4, "proof"

    sget-object v14, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    invoke-virtual {v14, v1}, Lcom/unnatimarble/inventory/PasswordProof;->base64Url([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v20

    .line 2457
    nop

    .line 2451
    const/16 v23, 0x10

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, p3

    invoke-static/range {v17 .. v24}, Lcom/unnatimarble/inventory/backend/Backend;->send$default(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLjava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    .line 2459
    .local v0, "answer":Lorg/json/JSONObject;
    sget-object v4, Lcom/unnatimarble/inventory/PasswordProof;->INSTANCE:Lcom/unnatimarble/inventory/PasswordProof;

    const-string v8, "server_signature"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Lcom/unnatimarble/inventory/PasswordProof;->decodeBase64Url(Ljava/lang/String;)[B

    move-result-object v4

    .line 2460
    .local v4, "serverSignature":[B
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getServerKey()[B

    move-result-object v8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ":"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v14, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v14

    invoke-static {v14, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v8, v14}, Lcom/unnatimarble/inventory/NativeAuthBridge;->hmac([B[B)[B

    move-result-object v6

    .line 2461
    .local v6, "expected":[B
    invoke-static {v4, v6}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v8
    :try_end_166
    .catchall {:try_start_90 .. :try_end_166} :catchall_1ea

    if-eqz v8, :cond_1e2

    .line 2462
    nop

    .line 2465
    .end local v0    # "answer":Lorg/json/JSONObject;
    .end local v1    # "proof":[B
    .end local v4    # "serverSignature":[B
    .end local v6    # "expected":[B
    :goto_169
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getClientKey()[B

    move-result-object v17

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2466
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getStoredKey()[B

    move-result-object v26

    const/16 v30, 0x6

    const/16 v31, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v26 .. v31}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2467
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getServerKey()[B

    move-result-object v17

    invoke-static/range {v17 .. v22}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2468
    nop

    .line 2435
    nop

    .line 2470
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "user"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 2471
    .local v4, "userJson":Lorg/json/JSONObject;
    if-nez p2, :cond_1c8

    .line 2472
    iget-object v6, v2, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v8, "backend_session"

    const/4 v14, 0x0

    invoke-virtual {v6, v8, v14}, Lcom/unnatimarble/inventory/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 2473
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 2474
    const-string v8, "token"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v8, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 2475
    const-string v8, "expires_at"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    invoke-interface {v6, v8, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 2476
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v1, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2477
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2479
    :cond_1c8
    sget-object v1, Lcom/unnatimarble/inventory/backend/Backend$User;->Companion:Lcom/unnatimarble/inventory/backend/Backend$User$Companion;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v4}, Lcom/unnatimarble/inventory/backend/Backend$User$Companion;->from(Lorg/json/JSONObject;)Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v1

    .line 2480
    .local v1, "user":Lcom/unnatimarble/inventory/backend/Backend$User;
    new-instance v6, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    const-string v8, "login_id"

    invoke-virtual {v0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v14, "optString(...)"

    invoke-static {v8, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v6, v1, v8}, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;-><init>(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)V

    return-object v6

    .line 2461
    .local v0, "answer":Lorg/json/JSONObject;
    .local v1, "proof":[B
    .local v4, "serverSignature":[B
    .restart local v6    # "expected":[B
    :cond_1e2
    :try_start_1e2
    new-instance v8, Ljava/io/IOException;

    const-string v14, "invalid_credentials"

    invoke-direct {v8, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "keys":Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .end local v5    # "loginId":Ljava/lang/String;
    .end local v7    # "passwordBytes":[B
    .end local v9    # "challenge":Lorg/json/JSONObject;
    .end local v10    # "challengeId":Ljava/lang/String;
    .end local v11    # "nonce":Ljava/lang/String;
    .end local v12    # "salt":[B
    .end local v13    # "iterations":I
    .end local v16    # "challengePath":Ljava/lang/String;
    .end local p0    # "$identifier":Ljava/lang/String;
    .end local p1    # "$password":Ljava/lang/String;
    .end local p2    # "$created":Z
    .end local p3    # "$backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p4    # "$name":Ljava/lang/String;
    .end local p5    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    throw v8
    :try_end_1ea
    .catchall {:try_start_1e2 .. :try_end_1ea} :catchall_1ea

    .line 2465
    .end local v0    # "answer":Lorg/json/JSONObject;
    .end local v1    # "proof":[B
    .end local v4    # "serverSignature":[B
    .end local v6    # "expected":[B
    .restart local v3    # "keys":Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .restart local v5    # "loginId":Ljava/lang/String;
    .restart local v7    # "passwordBytes":[B
    .restart local v9    # "challenge":Lorg/json/JSONObject;
    .restart local v10    # "challengeId":Ljava/lang/String;
    .restart local v11    # "nonce":Ljava/lang/String;
    .restart local v12    # "salt":[B
    .restart local v13    # "iterations":I
    .restart local v16    # "challengePath":Ljava/lang/String;
    .restart local p0    # "$identifier":Ljava/lang/String;
    .restart local p1    # "$password":Ljava/lang/String;
    .restart local p2    # "$created":Z
    .restart local p3    # "$backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p4    # "$name":Ljava/lang/String;
    .restart local p5    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    :catchall_1ea
    move-exception v0

    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getClientKey()[B

    move-result-object v17

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2466
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getStoredKey()[B

    move-result-object v23

    const/16 v27, 0x6

    const/16 v28, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v23 .. v28}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 2467
    invoke-virtual {v3}, Lcom/unnatimarble/inventory/PasswordProof$Keys;->getServerKey()[B

    move-result-object v17

    invoke-static/range {v17 .. v22}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    throw v0

    .line 2419
    .end local v3    # "keys":Lcom/unnatimarble/inventory/PasswordProof$Keys;
    .end local v9    # "challenge":Lorg/json/JSONObject;
    .end local v10    # "challengeId":Ljava/lang/String;
    .end local v11    # "nonce":Ljava/lang/String;
    .end local v12    # "salt":[B
    .end local v13    # "iterations":I
    .end local v16    # "challengePath":Ljava/lang/String;
    :cond_215
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2417
    .end local v5    # "loginId":Ljava/lang/String;
    .end local v7    # "passwordBytes":[B
    :cond_21b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static final performPasswordAuth$lambda$60(Lcom/unnatimarble/inventory/NativeAuthBridge;ZLkotlin/Result;)Lkotlin/Unit;
    .registers 9
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$created"    # Z
    .param p2, "result"    # Lkotlin/Result;

    .line 2482
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    move-object v1, v0

    check-cast v1, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    .local v1, "outcome\\1":Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    const/4 v2, 0x0

    .line 2483
    .local v2, "$i$a$-onSuccess-NativeAuthBridge$performPasswordAuth$2$1\\1\\2482\\0":I
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v1}, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v4

    invoke-virtual {v1}, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->getLoginId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, p1}, Lcom/unnatimarble/inventory/MainActivity;->passwordAuthSucceeded$app(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;Z)V

    .line 2484
    nop

    .line 2482
    .end local v1    # "outcome\\1":Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    .end local v2    # "$i$a$-onSuccess-NativeAuthBridge$performPasswordAuth$2$1\\1\\2482\\0":I
    :cond_1c
    nop

    .line 2484
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_2f

    .local v0, "error\\3":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 2485
    .local v1, "$i$a$-onFailure-NativeAuthBridge$performPasswordAuth$2$2\\3\\2484\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-direct {p0, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->passwordError(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/unnatimarble/inventory/MainActivity;->passwordAuthFailed$app(Ljava/lang/String;)V

    .line 2486
    nop

    .line 2484
    .end local v0    # "error\\3":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-onFailure-NativeAuthBridge$performPasswordAuth$2$2\\3\\2484\\0":I
    nop

    .line 2487
    :cond_2f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final saveCloudData$lambda$20(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 20
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$userId"    # Ljava/lang/String;
    .param p2, "$branchId"    # Ljava/lang/String;
    .param p3, "$dataKey"    # Ljava/lang/String;
    .param p4, "$token"    # Ljava/lang/String;
    .param p5, "$jsonText"    # Ljava/lang/String;

    .line 2094
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v1

    .line 2095
    .local v1, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v2, 0x0

    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    .local v0, "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    const/4 v3, 0x0

    .line 2096
    .local v3, "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    invoke-virtual {v1}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v4

    if-eqz v4, :cond_22

    invoke-virtual {v4}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_92

    goto :goto_23

    :cond_22
    move-object v4, v2

    :goto_23
    move-object v6, p1

    :try_start_24
    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_82

    .line 2097
    new-instance v4, Lorg/json/JSONTokener;
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_90

    move-object/from16 v13, p5

    :try_start_2e
    invoke-direct {v4, v13}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lorg/json/JSONArray;

    if-eqz v5, :cond_3c

    check-cast v4, Lorg/json/JSONArray;

    goto :goto_3d

    :cond_3c
    move-object v4, v2

    :goto_3d
    if-eqz v4, :cond_70

    .line 2099
    .local v4, "data\\1":Lorg/json/JSONArray;
    nop

    .line 2100
    const-string v5, "/api/data"

    .line 2101
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "branch_id"
    :try_end_49
    .catchall {:try_start_2e .. :try_end_49} :catchall_7c

    move-object/from16 v9, p2

    :try_start_4b
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "data_key"
    :try_end_51
    .catchall {:try_start_4b .. :try_end_51} :catchall_6e

    move-object/from16 v10, p3

    :try_start_53
    invoke-virtual {v7, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "data"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    .line 2099
    invoke-virtual {v1, v5, v7}, Lcom/unnatimarble/inventory/backend/Backend;->post(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v7, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lorg/json/JSONObject;

    .line 2102
    nop

    .line 2095
    .end local v0    # "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v3    # "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    .end local v4    # "data\\1":Lorg/json/JSONArray;
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_a4

    :catchall_6e
    move-exception v0

    goto :goto_7f

    .line 2098
    .restart local v0    # "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v3    # "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    :cond_70
    move-object/from16 v9, p2

    move-object/from16 v10, p3

    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "The saved data isn\'t a list."

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$branchId":Ljava/lang/String;
    .end local p3    # "$dataKey":Ljava/lang/String;
    .end local p4    # "$token":Ljava/lang/String;
    .end local p5    # "$jsonText":Ljava/lang/String;
    throw v4

    .line 2095
    .end local v0    # "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v3    # "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    .restart local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$branchId":Ljava/lang/String;
    .restart local p3    # "$dataKey":Ljava/lang/String;
    .restart local p4    # "$token":Ljava/lang/String;
    .restart local p5    # "$jsonText":Ljava/lang/String;
    :catchall_7c
    move-exception v0

    move-object/from16 v9, p2

    :goto_7f
    move-object/from16 v10, p3

    goto :goto_9a

    .line 2096
    .restart local v0    # "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v3    # "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    :cond_82
    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v13, p5

    new-instance v4, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v4}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$branchId":Ljava/lang/String;
    .end local p3    # "$dataKey":Ljava/lang/String;
    .end local p4    # "$token":Ljava/lang/String;
    .end local p5    # "$jsonText":Ljava/lang/String;
    throw v4
    :try_end_8e
    .catchall {:try_start_53 .. :try_end_8e} :catchall_8e

    .line 2095
    .end local v0    # "$this$saveCloudData_u24lambda_u2420_u24lambda_u2418\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v3    # "$i$a$-runCatching-NativeAuthBridge$saveCloudData$1$result$1\\1\\2095\\0":I
    .restart local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$branchId":Ljava/lang/String;
    .restart local p3    # "$dataKey":Ljava/lang/String;
    .restart local p4    # "$token":Ljava/lang/String;
    .restart local p5    # "$jsonText":Ljava/lang/String;
    :catchall_8e
    move-exception v0

    goto :goto_9a

    :catchall_90
    move-exception v0

    goto :goto_94

    :catchall_92
    move-exception v0

    move-object v6, p1

    :goto_94
    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v13, p5

    :goto_9a
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2104
    .local v0, "result":Ljava/lang/Object;
    :goto_a4
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_e5

    .local v3, "error\\2":Ljava/lang/Throwable;
    const/4 v4, 0x0

    .line 2105
    .local v4, "$i$a$-let-NativeAuthBridge$saveCloudData$1$message$1\\2\\2104\\0":I
    nop

    .line 2106
    instance-of v5, v3, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v5, :cond_b3

    const-string v5, "Cloudflare isn\'t reachable. This change will retry when the phone is online."

    goto :goto_e3

    .line 2107
    :cond_b3
    instance-of v5, v3, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v5, :cond_ba

    const-string v5, "Log in again to sync your Cloudflare data."

    goto :goto_e3

    .line 2108
    :cond_ba
    instance-of v5, v3, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v5, :cond_e1

    .line 2109
    move-object v5, v3

    check-cast v5, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v5}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v5

    const/16 v7, 0x194

    if-ne v5, v7, :cond_cc

    const-string v5, "Cloud sync needs a server update. Tap Update server in AppMama."

    goto :goto_e3

    .line 2110
    :cond_cc
    move-object v5, v3

    check-cast v5, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v5}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v5

    const-string v7, "data_too_large"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_de

    const-string v5, "This saved list is too large to sync. Your data is still on this phone."

    goto :goto_e3

    .line 2111
    :cond_de
    const-string v5, "Cloudflare couldn\'t save this change. It will retry automatically when the phone is online."

    goto :goto_e3

    .line 2113
    :cond_e1
    const-string v5, "Couldn\'t connect to Cloudflare. This change will retry automatically when the phone is online."

    .line 2114
    :goto_e3
    nop

    .line 2104
    .end local v3    # "error\\2":Ljava/lang/Throwable;
    .end local v4    # "$i$a$-let-NativeAuthBridge$saveCloudData$1$message$1\\2\\2104\\0":I
    goto :goto_e6

    :cond_e5
    move-object v5, v2

    .line 2115
    :goto_e6
    if-nez v5, :cond_ea

    const-string v5, ""

    :cond_ea
    move-object v12, v5

    .line 2104
    nop

    .line 2116
    .local v12, "message":Ljava/lang/String;
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f3

    goto :goto_f4

    :cond_f3
    move-object v2, v0

    :goto_f4
    check-cast v2, Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-eqz v2, :cond_ff

    const-string v4, "revision"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 2117
    .local v3, "revision":I
    :cond_ff
    iget-object v5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v11

    move-object v7, v9

    move-object v8, v10

    move-object/from16 v9, p4

    move v10, v3

    .end local v3    # "revision":I
    .local v10, "revision":I
    invoke-virtual/range {v5 .. v12}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataSaveResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V

    .line 2118
    return-void
.end method

.method static final savePasscode$lambda$46(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Z
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$passcode"    # Ljava/lang/String;

    .line 2350
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->getQuickLogin$app()Lcom/unnatimarble/inventory/QuickLogin;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/QuickLogin;->savePasscode(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static final savePasscode$lambda$49(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "result"    # Lkotlin/Result;

    .line 2351
    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    const-string v2, "passcode"

    if-nez v1, :cond_23

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .local v0, "saved\\1":Z
    const/4 v1, 0x0

    .line 2353
    .local v1, "$i$a$-fold-NativeAuthBridge$savePasscode$2$1\\1\\2351\\0":I
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    .line 2354
    nop

    .line 2355
    nop

    .line 2356
    if-eqz v0, :cond_1c

    const-string v4, "Passcode login is ready."

    goto :goto_1e

    :cond_1c
    const-string v4, "Use a 6-digit passcode."

    .line 2353
    :goto_1e
    invoke-virtual {v3, v2, v0, v4}, Lcom/unnatimarble/inventory/MainActivity;->quickLoginSetupResult$app(Ljava/lang/String;ZLjava/lang/String;)V

    .line 2358
    nop

    .end local v0    # "saved\\1":Z
    .end local v1    # "$i$a$-fold-NativeAuthBridge$savePasscode$2$1\\1\\2351\\0":I
    goto :goto_2d

    .line 2351
    .local v1, "it\\2":Ljava/lang/Throwable;
    :cond_23
    const/4 v0, 0x0

    .line 2360
    .local v0, "$i$a$-fold-NativeAuthBridge$savePasscode$2$2\\2\\2351\\0":I
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v4, 0x0

    const-string v5, "Couldn\'t save the passcode. Try again."

    invoke-virtual {v3, v2, v4, v5}, Lcom/unnatimarble/inventory/MainActivity;->quickLoginSetupResult$app(Ljava/lang/String;ZLjava/lang/String;)V

    .line 2361
    nop

    .line 2351
    .end local v0    # "$i$a$-fold-NativeAuthBridge$savePasscode$2$2\\2\\2351\\0":I
    .end local v1    # "it\\2":Ljava/lang/Throwable;
    :goto_2d
    nop

    .line 2363
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final unlockFingerprint$lambda$55(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;

    .line 2394
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->authenticateFingerprint$app(Z)V

    return-void
.end method

.method static final updateBranchProduct$lambda$38(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;ILorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 6
    .param p0, "$backend"    # Lcom/unnatimarble/inventory/backend/Backend;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "$productId"    # I
    .param p3, "$body"    # Lorg/json/JSONObject;

    .line 2296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/api/branches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/products/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p3}, Lcom/unnatimarble/inventory/backend/Backend;->patch(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method static final updateBranchProduct$lambda$41(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;
    .registers 8
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$branchId"    # Ljava/lang/String;
    .param p2, "result"    # Lkotlin/Result;

    .line 2298
    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_1e

    check-cast v0, Lorg/json/JSONObject;

    .local v0, "product\\1":Lorg/json/JSONObject;
    const/4 v1, 0x0

    .line 2299
    .local v1, "$i$a$-fold-NativeAuthBridge$updateBranchProduct$2$1\\1\\2298\\0":I
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, ""

    invoke-virtual {v2, p1, v3, v4}, Lcom/unnatimarble/inventory/MainActivity;->branchProductUpdateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2298
    .end local v0    # "product\\1":Lorg/json/JSONObject;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$updateBranchProduct$2$1\\1\\2298\\0":I
    :goto_1d
    goto :goto_6c

    .local v1, "error\\2":Ljava/lang/Throwable;
    :cond_1e
    const/4 v0, 0x0

    .line 2301
    .local v0, "$i$a$-fold-NativeAuthBridge$updateBranchProduct$2$2\\2\\2298\\0":I
    nop

    .line 2302
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v2, :cond_27

    const-string v2, "Item server isn\'t online yet."

    goto :goto_62

    .line 2303
    :cond_27
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v2, :cond_2e

    const-string v2, "Log in again to update this item."

    goto :goto_62

    .line 2304
    :cond_2e
    instance-of v2, v1, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v2, :cond_60

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x199

    if-ne v2, v3, :cond_4f

    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v2

    const-string v3, "duplicate_product"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 2305
    const-string v2, "Another item already has this name. Choose a different name."

    goto :goto_62

    .line 2306
    :cond_4f
    move-object v2, v1

    check-cast v2, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v2}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_5d

    .line 2307
    const-string v2, "Item updates need a server update. Tap Update server in AppMama."

    goto :goto_62

    .line 2309
    :cond_5d
    const-string v2, "Item details weren\'t accepted. Check the name, category, unit and price."

    goto :goto_62

    .line 2311
    :cond_60
    const-string v2, "Couldn\'t update this item. Check the connection and try again."

    .line 2301
    :goto_62
    nop

    .line 2313
    .local v2, "message\\2":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "{}"

    invoke-virtual {v3, p1, v4, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductUpdateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2314
    nop

    .end local v0    # "$i$a$-fold-NativeAuthBridge$updateBranchProduct$2$2\\2\\2298\\0":I
    .end local v1    # "error\\2":Ljava/lang/Throwable;
    .end local v2    # "message\\2":Ljava/lang/String;
    goto :goto_1d

    .line 2316
    :goto_6c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final useAccountPassword$lambda$56(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;

    .line 2400
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "Log in with your account password to continue."

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->requirePasswordLogin$app(Ljava/lang/String;)V

    .line 2401
    return-void
.end method

.method static final verifyAdminAccessCode$lambda$21(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;

    .line 2139
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "Admin access is locked after six incorrect codes. Log in with your account password to try again."

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->requirePasswordLogin$app(Ljava/lang/String;)V

    .line 2140
    return-void
.end method

.method static final verifyPasscode$lambda$50(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Lcom/unnatimarble/inventory/PasscodeCheck;
    .registers 3
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$passcode"    # Ljava/lang/String;

    .line 2368
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->getQuickLogin$app()Lcom/unnatimarble/inventory/QuickLogin;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/QuickLogin;->verifyPasscode(Ljava/lang/String;)Lcom/unnatimarble/inventory/PasscodeCheck;

    move-result-object v0

    return-object v0
.end method

.method static final verifyPasscode$lambda$53(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;
    .registers 9
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "result"    # Lkotlin/Result;

    .line 2369
    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_51

    check-cast v0, Lcom/unnatimarble/inventory/PasscodeCheck;

    .local v0, "check\\1":Lcom/unnatimarble/inventory/PasscodeCheck;
    const/4 v1, 0x0

    .line 2371
    .local v1, "$i$a$-fold-NativeAuthBridge$verifyPasscode$2$1\\1\\2369\\0":I
    nop

    .line 2372
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/PasscodeCheck;->getLockedOut()Z

    move-result v3

    if-eqz v3, :cond_1d

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v3, "Too many incorrect passcodes. Log in with your account password."

    invoke-virtual {v2, v3}, Lcom/unnatimarble/inventory/MainActivity;->requirePasswordLogin$app(Ljava/lang/String;)V

    goto :goto_4f

    .line 2373
    :cond_1d
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/PasscodeCheck;->getAccepted()Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v3, 0x1

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lcom/unnatimarble/inventory/MainActivity;->quickLoginUnlockResult$app(ZLjava/lang/String;)V

    goto :goto_4f

    .line 2374
    :cond_2c
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    .line 2375
    nop

    .line 2376
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/PasscodeCheck;->getAttemptsLeft()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Passcode didn\'t match. "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tries left."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2374
    invoke-virtual {v3, v2, v4}, Lcom/unnatimarble/inventory/MainActivity;->quickLoginUnlockResult$app(ZLjava/lang/String;)V

    .line 2379
    :goto_4f
    nop

    .end local v0    # "check\\1":Lcom/unnatimarble/inventory/PasscodeCheck;
    .end local v1    # "$i$a$-fold-NativeAuthBridge$verifyPasscode$2$1\\1\\2369\\0":I
    goto :goto_5a

    .line 2369
    .local v1, "it\\2":Ljava/lang/Throwable;
    :cond_51
    const/4 v0, 0x0

    .line 2381
    .local v0, "$i$a$-fold-NativeAuthBridge$verifyPasscode$2$2\\2\\2369\\0":I
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v4, "Couldn\'t check the passcode. Try again."

    invoke-virtual {v3, v2, v4}, Lcom/unnatimarble/inventory/MainActivity;->quickLoginUnlockResult$app(ZLjava/lang/String;)V

    .line 2382
    nop

    .line 2369
    .end local v0    # "$i$a$-fold-NativeAuthBridge$verifyPasscode$2$2\\2\\2369\\0":I
    .end local v1    # "it\\2":Ljava/lang/Throwable;
    :goto_5a
    nop

    .line 2384
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final workspaceRequest(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 7
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "operation"    # Ljava/lang/String;
    .param p3, "request"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/unnatimarble/inventory/backend/Backend;",
            "+",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 1908
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1909
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "{}"

    const-string v2, "Log in again to manage the shared workspace."

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->workspaceResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1910
    return-void

    .line 1912
    :cond_13
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->cloudSyncQueue:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1937
    return-void
.end method

.method static final workspaceRequest$lambda$7(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 10
    .param p0, "this$0"    # Lcom/unnatimarble/inventory/NativeAuthBridge;
    .param p1, "$userId"    # Ljava/lang/String;
    .param p2, "$operation"    # Ljava/lang/String;
    .param p3, "$request"    # Lkotlin/jvm/functions/Function1;

    .line 1913
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 1914
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    const/4 v1, 0x0

    :try_start_b
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    .local v2, "$this$workspaceRequest_u24lambda_u247_u24lambda_u245\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    const/4 v3, 0x0

    .line 1915
    .local v3, "$i$a$-runCatching-NativeAuthBridge$workspaceRequest$1$result$1\\1\\1914\\0":I
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v4

    if-eqz v4, :cond_22

    invoke-virtual {v4}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_23

    :cond_22
    move-object v4, v1

    :goto_23
    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 1916
    invoke-interface {p3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1914
    .end local v2    # "$this$workspaceRequest_u24lambda_u247_u24lambda_u245\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v3    # "$i$a$-runCatching-NativeAuthBridge$workspaceRequest$1$result$1\\1\\1914\\0":I
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_49

    .line 1915
    .restart local v2    # "$this$workspaceRequest_u24lambda_u247_u24lambda_u245\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local v3    # "$i$a$-runCatching-NativeAuthBridge$workspaceRequest$1$result$1\\1\\1914\\0":I
    :cond_38
    new-instance v4, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    invoke-direct {v4}, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;-><init>()V

    .end local v0    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .end local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local p1    # "$userId":Ljava/lang/String;
    .end local p2    # "$operation":Ljava/lang/String;
    .end local p3    # "$request":Lkotlin/jvm/functions/Function1;
    throw v4
    :try_end_3e
    .catchall {:try_start_b .. :try_end_3e} :catchall_3e

    .line 1914
    .end local v2    # "$this$workspaceRequest_u24lambda_u247_u24lambda_u245\\1":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .end local v3    # "$i$a$-runCatching-NativeAuthBridge$workspaceRequest$1$result$1\\1\\1914\\0":I
    .restart local v0    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    .restart local p0    # "this$0":Lcom/unnatimarble/inventory/NativeAuthBridge;
    .restart local p1    # "$userId":Ljava/lang/String;
    .restart local p2    # "$operation":Ljava/lang/String;
    .restart local p3    # "$request":Lkotlin/jvm/functions/Function1;
    :catchall_3e
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1918
    .local v2, "result":Ljava/lang/Object;
    :goto_49
    invoke-static {v2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_d0

    .local v3, "error\\2":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 1919
    .local v1, "$i$a$-let-NativeAuthBridge$workspaceRequest$1$message$1\\2\\1918\\0":I
    nop

    .line 1920
    instance-of v4, v3, Lcom/unnatimarble/inventory/backend/Backend$NotOnline;

    if-eqz v4, :cond_59

    const-string v4, "Connect to the internet to manage the shared workspace."

    goto/16 :goto_ce

    .line 1921
    :cond_59
    instance-of v4, v3, Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;

    if-eqz v4, :cond_61

    const-string v4, "Log in again to manage the shared workspace."

    goto/16 :goto_ce

    .line 1922
    :cond_61
    instance-of v4, v3, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    if-eqz v4, :cond_cc

    move-object v4, v3

    check-cast v4, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v4}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getError()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_ec

    :cond_73
    :goto_73
    goto :goto_bb

    :sswitch_74
    const-string v5, "workspace_owner_required"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7d

    goto :goto_73

    .line 1926
    :cond_7d
    const-string v4, "Only the workspace owner can create a join code."

    goto :goto_ce

    .line 1922
    :sswitch_80
    const-string v5, "invalid_workspace_code"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_73

    .line 1923
    const-string v4, "That join code is incorrect or expired. Check it and try again."

    goto :goto_ce

    .line 1922
    :sswitch_8b
    const-string v5, "already_in_workspace"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_94

    goto :goto_73

    .line 1924
    :cond_94
    const-string v4, "This account is already linked to another workspace."

    goto :goto_ce

    .line 1922
    :sswitch_97
    const-string v5, "workspace_has_members"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a0

    goto :goto_73

    .line 1925
    :cond_a0
    const-string v4, "This workspace already has members and can\'t be moved."

    goto :goto_ce

    .line 1922
    :sswitch_a3
    const-string v5, "workspace_data_unreadable"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ac

    goto :goto_73

    .line 1928
    :cond_ac
    const-string v4, "Some saved data couldn\'t be combined. No changes were made."

    goto :goto_ce

    .line 1922
    :sswitch_af
    const-string v5, "workspace_data_too_large"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b8

    goto :goto_73

    .line 1927
    :cond_b8
    const-string v4, "The saved data is too large to combine with this workspace."

    goto :goto_ce

    .line 1929
    :goto_bb
    move-object v4, v3

    check-cast v4, Lcom/unnatimarble/inventory/backend/Backend$ServerError;

    invoke-virtual {v4}, Lcom/unnatimarble/inventory/backend/Backend$ServerError;->getStatus()I

    move-result v4

    const/16 v5, 0x194

    if-ne v4, v5, :cond_c9

    const-string v4, "Shared workspaces need a server update. Tap Update server in AppMama."

    goto :goto_ce

    .line 1930
    :cond_c9
    const-string v4, "Couldn\'t update the shared workspace. Try again."

    goto :goto_ce

    .line 1932
    :cond_cc
    const-string v4, "Couldn\'t connect to the shared workspace. Try again."

    .line 1933
    :goto_ce
    nop

    .line 1918
    .end local v1    # "$i$a$-let-NativeAuthBridge$workspaceRequest$1$message$1\\2\\1918\\0":I
    .end local v3    # "error\\2":Ljava/lang/Throwable;
    move-object v1, v4

    .line 1934
    :cond_d0
    if-nez v1, :cond_d4

    const-string v1, ""

    .line 1918
    :cond_d4
    nop

    .line 1935
    .local v1, "message":Ljava/lang/String;
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e0

    const-string v4, "{}"

    goto :goto_e1

    :cond_e0
    move-object v4, v2

    :goto_e1
    const-string v5, "getOrDefault(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, p1, p2, v4, v1}, Lcom/unnatimarble/inventory/MainActivity;->workspaceResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1936
    return-void

    :sswitch_data_ec
    .sparse-switch
        -0x7db66cdb -> :sswitch_af
        -0x76ac166c -> :sswitch_a3
        -0x44a22436 -> :sswitch_97
        -0x39e86d7e -> :sswitch_8b
        -0xeff8161 -> :sswitch_80
        0x1931e895 -> :sswitch_74
    .end sparse-switch
.end method


# virtual methods
.method public final checkBranchCloudData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "branchId"    # Ljava/lang/String;
    .param p3, "knownRevisionsJson"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "knownRevisionsJson"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2027
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 2028
    .local v0, "allowedBranches":Ljava/util/Set;
    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x4e20

    if-le v1, v2, :cond_3d

    goto :goto_48

    .line 2032
    :cond_3d
    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->cloudSyncQueue:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, p3, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2080
    return-void

    .line 2029
    :cond_48
    :goto_48
    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v2, "{}"

    const-string v3, "Couldn\'t check Cloudflare for updates."

    invoke-virtual {v1, p1, p2, v2, v3}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataChecked$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2030
    return-void
.end method

.method public final createBranchProduct(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "branchId"    # Ljava/lang/String;
    .param p2, "jsonText"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "jsonText"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2237
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "{}"

    if-nez v0, :cond_30

    .line 2238
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v2, "Choose a valid branch."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductCreateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2239
    return-void

    .line 2241
    :cond_30
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x186a00

    if-le v0, v2, :cond_41

    .line 2242
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v2, "The item photos are too large. Remove a photo or choose a smaller image."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductCreateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2243
    return-void

    .line 2245
    :cond_41
    nop

    .line 2246
    :try_start_42
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_47
    .catchall {:try_start_42 .. :try_end_47} :catchall_60

    .line 2245
    nop

    .line 2251
    .local v0, "body":Lorg/json/JSONObject;
    sget-object v1, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v1

    .line 2252
    .local v1, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;

    invoke-direct {v2, v1, p1, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lorg/json/JSONObject;)V

    new-instance v3, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2276
    return-void

    .line 2247
    .end local v0    # "body":Lorg/json/JSONObject;
    .end local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :catchall_60
    move-exception v0

    .line 2248
    .local v0, "<unused var>":Ljava/lang/Throwable;
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v3, "Check the item details and try again."

    invoke-virtual {v2, p1, v1, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchProductCreateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2249
    return-void
.end method

.method public final createWorkspaceInvite(Ljava/lang/String;)V
    .registers 4
    .param p1, "userId"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1892
    new-instance v0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "invite"

    invoke-direct {p0, p1, v1, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->workspaceRequest(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 1894
    return-void
.end method

.method public final deleteAccount(Ljava/lang/String;)V
    .registers 6
    .param p1, "userId"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1869
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 1870
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/backend/Backend;->getUser()Lcom/unnatimarble/inventory/backend/Backend$User;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Lcom/unnatimarble/inventory/backend/Backend$User;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_33

    goto :goto_3c

    .line 1874
    :cond_33
    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda26;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend;->deleteAccount(Lkotlin/jvm/functions/Function1;)V

    .line 1884
    return-void

    .line 1871
    :cond_3c
    :goto_3c
    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v2, 0x0

    const-string v3, "Log in again to delete this account."

    invoke-virtual {v1, v2, v3}, Lcom/unnatimarble/inventory/MainActivity;->accountDeletionResult$app(ZLjava/lang/String;)V

    .line 1872
    return-void
.end method

.method public final deleteBranchProduct(Ljava/lang/String;I)V
    .registers 6
    .param p1, "branchId"    # Ljava/lang/String;
    .param p2, "productId"    # I
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2321
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    if-gtz p2, :cond_24

    goto :goto_3c

    .line 2325
    :cond_24
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 2326
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;

    invoke-direct {v1, v0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;I)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2346
    return-void

    .line 2322
    .end local v0    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "Choose a valid item."

    invoke-virtual {v0, p1, p2, v1}, Lcom/unnatimarble/inventory/MainActivity;->branchProductDeleteResult$app(Ljava/lang/String;ILjava/lang/String;)V

    .line 2323
    return-void
.end method

.method public final deleteSalesOrderAttachment(Ljava/lang/String;)V
    .registers 3
    .param p1, "id"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1970
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/MainActivity;->deleteSalesOrderAttachment$app(Ljava/lang/String;)V

    .line 1971
    return-void
.end method

.method public final enableFingerprint()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2389
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda2;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2390
    return-void
.end method

.method public final getStartupState()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2122
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->startupStateJson$app()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final joinWorkspace(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "code"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1898
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    const-string v2, "join"

    if-le v0, v1, :cond_1e

    .line 1899
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "{}"

    const-string v3, "Enter the 20-character join code."

    invoke-virtual {v0, p1, v2, v1, v3}, Lcom/unnatimarble/inventory/MainActivity;->workspaceResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1900
    return-void

    .line 1902
    :cond_1e
    new-instance v0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v2, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->workspaceRequest(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 1905
    return-void
.end method

.method public final loadBranchCloudData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "branchId"    # Ljava/lang/String;
    .param p3, "localSnapshotJson"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "localSnapshotJson"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1975
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "chhatarpur"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "hariarganj"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "japla"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    .line 1977
    .local v1, "allowedBranches":Ljava/util/Set;
    const/16 v2, 0xe

    new-array v2, v2, [Ljava/lang/String;

    const-string v6, "salesOrders"

    aput-object v6, v2, v3

    const-string v3, "invoices"

    aput-object v3, v2, v4

    const-string v3, "quotations"

    aput-object v3, v2, v5

    const-string v3, "bills"

    aput-object v3, v2, v0

    const/4 v0, 0x4

    const-string v3, "customers"

    aput-object v3, v2, v0

    const/4 v0, 0x5

    const-string v3, "vendors"

    aput-object v3, v2, v0

    const/4 v0, 0x6

    const-string v3, "chartOfAccounts"

    aput-object v3, v2, v0

    .line 1978
    const-string v0, "accountGroups"

    const/4 v3, 0x7

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "transporters"

    const/16 v3, 0x8

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "bankCash"

    const/16 v3, 0x9

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "receivables"

    const/16 v3, 0xa

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "payables"

    const/16 v3, 0xb

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "customItemUnits"

    const/16 v3, 0xc

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1978
    const-string v0, "itemCategories"

    const/16 v3, 0xd

    aput-object v0, v2, v3

    .line 1977
    nop

    .line 1976
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    .line 1980
    .local v9, "allowedKeys":Ljava/util/Set;
    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a7

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x5b8d80

    if-le v0, v2, :cond_98

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    goto :goto_aa

    .line 1984
    :cond_98
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->cloudSyncQueue:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    .end local p1    # "userId":Ljava/lang/String;
    .end local p2    # "branchId":Ljava/lang/String;
    .end local p3    # "localSnapshotJson":Ljava/lang/String;
    .local v6, "userId":Ljava/lang/String;
    .local v7, "branchId":Ljava/lang/String;
    .local v8, "localSnapshotJson":Ljava/lang/String;
    invoke-direct/range {v4 .. v9}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    invoke-interface {v0, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2023
    return-void

    .line 1980
    .end local v6    # "userId":Ljava/lang/String;
    .end local v7    # "branchId":Ljava/lang/String;
    .end local v8    # "localSnapshotJson":Ljava/lang/String;
    .restart local p1    # "userId":Ljava/lang/String;
    .restart local p2    # "branchId":Ljava/lang/String;
    .restart local p3    # "localSnapshotJson":Ljava/lang/String;
    :cond_a7
    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    .line 1981
    .end local p1    # "userId":Ljava/lang/String;
    .end local p2    # "branchId":Ljava/lang/String;
    .end local p3    # "localSnapshotJson":Ljava/lang/String;
    .restart local v6    # "userId":Ljava/lang/String;
    .restart local v7    # "branchId":Ljava/lang/String;
    .restart local v8    # "localSnapshotJson":Ljava/lang/String;
    :goto_aa
    iget-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string p2, "{}"

    const-string p3, "This branch\'s saved data couldn\'t be prepared for Cloudflare."

    invoke-virtual {p1, v6, v7, p2, p3}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataLoadResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1982
    return-void
.end method

.method public final loadBranchProductPhotos(Ljava/lang/String;I)V
    .registers 6
    .param p1, "branchId"    # Ljava/lang/String;
    .param p2, "productId"    # I
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2207
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    if-gtz p2, :cond_24

    goto :goto_3c

    .line 2211
    :cond_24
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 2212
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;I)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2233
    return-void

    .line 2208
    .end local v0    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "[]"

    const-string v2, "Choose a valid item."

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductPhotosResult$app(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 2209
    return-void
.end method

.method public final loadBranchProducts(Ljava/lang/String;)V
    .registers 5
    .param p1, "branchId"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2148
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 2149
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "[]"

    const-string v2, "Choose a valid branch."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductsResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2150
    return-void

    .line 2152
    :cond_2b
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 2153
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2175
    return-void
.end method

.method public final loadBranchStock(Ljava/lang/String;)V
    .registers 5
    .param p1, "branchId"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2179
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 2180
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v1, "{}"

    const-string v2, "Choose a valid branch."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchStockResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2181
    return-void

    .line 2183
    :cond_2b
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    .line 2184
    .local v0, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;

    invoke-direct {v1, v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2203
    return-void
.end method

.method public final loadWorkspace(Ljava/lang/String;)V
    .registers 4
    .param p1, "userId"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1887
    new-instance v0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "load"

    invoke-direct {p0, p1, v1, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->workspaceRequest(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 1889
    return-void
.end method

.method public final loginPassword(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "identifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "password"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2411
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->performPasswordAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2412
    return-void
.end method

.method public final markQuickSetupOffered()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2131
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->getQuickLogin$app()Lcom/unnatimarble/inventory/QuickLogin;

    move-result-object v0

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/QuickLogin;->markSetupOffered()V

    .line 2132
    return-void
.end method

.method public final notifySalesOrder(Ljava/lang/String;)V
    .registers 3
    .param p1, "json"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "json"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1849
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/MainActivity;->requestSalesOrderNotification$app(Ljava/lang/String;)V

    .line 1850
    return-void
.end method

.method public final openAccountDeletion()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1864
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->openAccountDeletion$app()V

    .line 1865
    return-void
.end method

.method public final openExportMenu(Ljava/lang/String;)V
    .registers 3
    .param p1, "reportJson"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "reportJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1946
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/MainActivity;->openExportMenu$app(Ljava/lang/String;)V

    .line 1947
    return-void
.end method

.method public final openPrivacyPolicy()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1859
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->openPrivacyPolicy$app()V

    .line 1860
    return-void
.end method

.method public final pickItemPhotos(I)V
    .registers 5
    .param p1, "maxCount"    # I
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1956
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p1, :cond_8

    const/4 v2, 0x4

    if-ge p1, v2, :cond_8

    move v0, v1

    .line 1960
    :cond_8
    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    .line 1956
    if-nez v0, :cond_14

    .line 1957
    const-string v0, "[]"

    const-string v2, "You can add up to 3 item photos."

    invoke-virtual {v1, v0, v2}, Lcom/unnatimarble/inventory/MainActivity;->itemPhotosPicked$app(Ljava/lang/String;Ljava/lang/String;)V

    .line 1958
    return-void

    .line 1960
    :cond_14
    invoke-virtual {v1, p1}, Lcom/unnatimarble/inventory/MainActivity;->openItemPhotoPicker$app(I)V

    .line 1961
    return-void
.end method

.method public final pickSalesOrderAttachment()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1951
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->openSalesOrderAttachmentPicker$app()V

    .line 1952
    return-void
.end method

.method public final registerPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "identifier"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "identifier"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "password"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2406
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->performPasswordAuth(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2407
    return-void
.end method

.method public final salesOrderApprovalResult(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 6
    .param p1, "orderId"    # Ljava/lang/String;
    .param p2, "branchId"    # Ljava/lang/String;
    .param p3, "success"    # Z
    .param p4, "message"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "orderId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1854
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/unnatimarble/inventory/MainActivity;->salesOrderApprovalResult$app(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 1855
    return-void
.end method

.method public final saveCloudData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "branchId"    # Ljava/lang/String;
    .param p3, "dataKey"    # Ljava/lang/String;
    .param p4, "jsonText"    # Ljava/lang/String;
    .param p5, "token"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "userId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataKey"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "jsonText"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "token"

    move-object v4, p5

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2084
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "chhatarpur"

    const/4 v5, 0x0

    aput-object v2, v1, v5

    const-string v2, "hariarganj"

    const/4 v7, 0x1

    aput-object v2, v1, v7

    const-string v2, "japla"

    const/4 v8, 0x2

    aput-object v2, v1, v8

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    .line 2086
    .local v9, "allowedBranches":Ljava/util/Set;
    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "salesOrders"

    aput-object v2, v1, v5

    const-string v2, "invoices"

    aput-object v2, v1, v7

    const-string v2, "quotations"

    aput-object v2, v1, v8

    const-string v2, "bills"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "customers"

    aput-object v2, v1, v0

    const/4 v0, 0x5

    const-string v2, "vendors"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "chartOfAccounts"

    aput-object v2, v1, v0

    .line 2087
    const-string v0, "accountGroups"

    const/4 v2, 0x7

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "transporters"

    const/16 v2, 0x8

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "bankCash"

    const/16 v2, 0x9

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "receivables"

    const/16 v2, 0xa

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "payables"

    const/16 v2, 0xb

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "customItemUnits"

    const/16 v2, 0xc

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2087
    const-string v0, "itemCategories"

    const/16 v2, 0xd

    aput-object v0, v1, v2

    .line 2086
    nop

    .line 2085
    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v8

    .line 2089
    .local v8, "allowedKeys":Ljava/util/Set;
    invoke-interface {v9, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b7

    invoke-interface {v8, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b7

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b7

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x124f80

    if-le v0, v1, :cond_a6

    goto :goto_b7

    .line 2093
    :cond_a6
    iget-object v7, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->cloudSyncQueue:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p4

    move-object v5, v4

    move-object v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2119
    return-void

    .line 2090
    :cond_b7
    :goto_b7
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const/4 v6, 0x0

    const-string v7, "This saved list couldn\'t be prepared for Cloudflare."

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p5

    invoke-virtual/range {v0 .. v7}, Lcom/unnatimarble/inventory/MainActivity;->cloudDataSaveResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V

    .line 2091
    return-void
.end method

.method public final savePasscode(Ljava/lang/String;)V
    .registers 5
    .param p1, "passcode"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "passcode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2350
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda21;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2364
    return-void
.end method

.method public final saveRole(Ljava/lang/String;)V
    .registers 3
    .param p1, "role"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "role"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2126
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->getQuickLogin$app()Lcom/unnatimarble/inventory/QuickLogin;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/QuickLogin;->saveRole(Ljava/lang/String;)V

    .line 2127
    return-void
.end method

.method public final setProductFormMode(Z)V
    .registers 3
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1965
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/MainActivity;->setProductFormMode$app(Z)V

    .line 1966
    return-void
.end method

.method public final shareText(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1941
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/MainActivity;->shareText$app(Ljava/lang/String;)V

    .line 1942
    return-void
.end method

.method public final unlockFingerprint()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2394
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda12;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2395
    return-void
.end method

.method public final updateBranchProduct(Ljava/lang/String;ILjava/lang/String;)V
    .registers 8
    .param p1, "branchId"    # Ljava/lang/String;
    .param p2, "productId"    # I
    .param p3, "jsonText"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "branchId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "jsonText"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2280
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chhatarpur"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "hariarganj"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "japla"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "{}"

    if-eqz v0, :cond_64

    if-gtz p2, :cond_2b

    goto :goto_64

    .line 2284
    :cond_2b
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x186a00

    if-le v0, v2, :cond_3c

    .line 2285
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v2, "The item photos are too large. Remove a photo or choose a smaller image."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductUpdateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2286
    return-void

    .line 2288
    :cond_3c
    nop

    .line 2289
    :try_start_3d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_5b

    .line 2288
    nop

    .line 2294
    .local v0, "body":Lorg/json/JSONObject;
    sget-object v1, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v1

    .line 2295
    .local v1, "backend":Lcom/unnatimarble/inventory/backend/Backend;
    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;

    invoke-direct {v2, v1, p1, p2, v0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;-><init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;ILorg/json/JSONObject;)V

    new-instance v3, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2317
    return-void

    .line 2290
    .end local v0    # "body":Lorg/json/JSONObject;
    .end local v1    # "backend":Lcom/unnatimarble/inventory/backend/Backend;
    :catchall_5b
    move-exception v0

    .line 2291
    .local v0, "<unused var>":Ljava/lang/Throwable;
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v3, "Check the item details and try again."

    invoke-virtual {v2, p1, v1, v3}, Lcom/unnatimarble/inventory/MainActivity;->branchProductUpdateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2292
    return-void

    .line 2281
    .end local v0    # "<unused var>":Ljava/lang/Throwable;
    :cond_64
    :goto_64
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    const-string v2, "Choose a valid item."

    invoke-virtual {v0, p1, v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->branchProductUpdateResult$app(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2282
    return-void
.end method

.method public final useAccountPassword()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 2399
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda11;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2402
    return-void
.end method

.method public final verifyAdminAccessCode(Ljava/lang/String;)V
    .registers 7
    .param p1, "code"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "code"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2136
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/MainActivity;->getQuickLogin$app()Lcom/unnatimarble/inventory/QuickLogin;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/unnatimarble/inventory/QuickLogin;->verifyAdminCode(Ljava/lang/String;)Lcom/unnatimarble/inventory/AdminCodeCheck;

    move-result-object v0

    .line 2137
    .local v0, "check":Lcom/unnatimarble/inventory/AdminCodeCheck;
    nop

    .line 2138
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/AdminCodeCheck;->getLockedOut()Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda29;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v1, v2}, Lcom/unnatimarble/inventory/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_51

    .line 2141
    :cond_21
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/AdminCodeCheck;->getAccepted()Z

    move-result v1

    .line 2142
    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    .line 2141
    if-eqz v1, :cond_30

    const/4 v1, 0x1

    const-string v3, ""

    invoke-virtual {v2, v1, v3}, Lcom/unnatimarble/inventory/MainActivity;->adminCodeResult$app(ZLjava/lang/String;)V

    goto :goto_51

    .line 2142
    :cond_30
    invoke-virtual {v0}, Lcom/unnatimarble/inventory/AdminCodeCheck;->getAttemptsLeft()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Incorrect code. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " tries left."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Lcom/unnatimarble/inventory/MainActivity;->adminCodeResult$app(ZLjava/lang/String;)V

    .line 2144
    :goto_51
    return-void
.end method

.method public final verifyPasscode(Ljava/lang/String;)V
    .registers 5
    .param p1, "passcode"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "passcode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2368
    sget-object v0, Lcom/unnatimarble/inventory/backend/Backend;->Companion:Lcom/unnatimarble/inventory/backend/Backend$Companion;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge;->activity:Lcom/unnatimarble/inventory/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/unnatimarble/inventory/backend/Backend$Companion;->get(Landroid/content/Context;)Lcom/unnatimarble/inventory/backend/Backend;

    move-result-object v0

    new-instance v1, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V

    new-instance v2, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda15;-><init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    invoke-virtual {v0, v1, v2}, Lcom/unnatimarble/inventory/backend/Backend;->run(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 2385
    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge.PasswordAuthResult (com.unnatimarble.inventory.NativeAuthBridge$PasswordAuthResult)
.class final Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unnatimarble/inventory/NativeAuthBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PasswordAuthResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;",
        "",
        "user",
        "Lcom/unnatimarble/inventory/backend/Backend$User;",
        "loginId",
        "",
        "<init>",
        "(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)V",
        "getUser",
        "()Lcom/unnatimarble/inventory/backend/Backend$User;",
        "getLoginId",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final loginId:Ljava/lang/String;

.field private final user:Lcom/unnatimarble/inventory/backend/Backend$User;


# direct methods
.method public constructor <init>(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)V
    .registers 4
    .param p1, "user"    # Lcom/unnatimarble/inventory/backend/Backend$User;
    .param p2, "loginId"    # Ljava/lang/String;

    const-string v0, "user"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loginId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2510
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;ILjava/lang/Object;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->copy(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;
    .registers 4

    const-string v0, "user"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loginId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    invoke-direct {v0, p1, p2}, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;-><init>(Lcom/unnatimarble/inventory/backend/Backend$User;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    iget-object v4, v1, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    iget-object v1, v1, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    return v2

    :cond_23
    return v0
.end method

.method public final getLoginId()Ljava/lang/String;
    .registers 2

    .line 2510
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    return-object v0
.end method

.method public final getUser()Lcom/unnatimarble/inventory/backend/Backend$User;
    .registers 2

    .line 2510
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    invoke-virtual {v0}, Lcom/unnatimarble/inventory/backend/Backend$User;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->user:Lcom/unnatimarble/inventory/backend/Backend$User;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;->loginId:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PasswordAuthResult(user="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", loginId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda0 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchProductPhotos$lambda$30"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Ljava/lang/String;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchProductPhotos$lambda$30(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda1 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchProductPhotos$lambda$33"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda1;->f$2:I

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, v2, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchProductPhotos$lambda$33(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda10 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "createWorkspaceInvite$lambda$3"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;"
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
    check-cast p1, Lcom/unnatimarble/inventory/backend/Backend;

    invoke-static {p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->createWorkspaceInvite$lambda$3(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda11 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "useAccountPassword$lambda$56"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda11;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda11;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    invoke-static {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->useAccountPassword$lambda$56(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda12 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "unlockFingerprint$lambda$55"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda12;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda12;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    invoke-static {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->unlockFingerprint$lambda$55(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda13 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchCloudData$lambda$10"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$4:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda13;->f$4:Ljava/util/Set;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchCloudData$lambda$10(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda14 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "verifyPasscode$lambda$50"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Lcom/unnatimarble/inventory/PasscodeCheck;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->verifyPasscode$lambda$50(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Lcom/unnatimarble/inventory/PasscodeCheck;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda15 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "verifyPasscode$lambda$53"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda15;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda15;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->verifyPasscode$lambda$53(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda16 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda16)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "saveCloudData$lambda$20"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda16;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/unnatimarble/inventory/NativeAuthBridge;->saveCloudData$lambda$20(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda17 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda17)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "performPasswordAuth$lambda$57"
    proto = "(Ljava/lang/String;Ljava/lang/String;ZLcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lcom/unnatimarble/inventory/NativeAuthBridge;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$2:Z

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$3:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$5:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$2:Z

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$3:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda17;->f$5:Lcom/unnatimarble/inventory/NativeAuthBridge;

    invoke-static/range {v0 .. v5}, Lcom/unnatimarble/inventory/NativeAuthBridge;->performPasswordAuth$lambda$57(Ljava/lang/String;Ljava/lang/String;ZLcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lcom/unnatimarble/inventory/NativeAuthBridge;)Lcom/unnatimarble/inventory/NativeAuthBridge$PasswordAuthResult;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda18 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda18)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "performPasswordAuth$lambda$60"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;ZLkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-boolean p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;->f$1:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-boolean v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda18;->f$1:Z

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->performPasswordAuth$lambda$60(Lcom/unnatimarble/inventory/NativeAuthBridge;ZLkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda19 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda19)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "workspaceRequest$lambda$7"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$3:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda19;->f$3:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v2, v3}, Lcom/unnatimarble/inventory/NativeAuthBridge;->workspaceRequest$lambda$7(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda2 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "enableFingerprint$lambda$54"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda2;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda2;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    invoke-static {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->enableFingerprint$lambda$54(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda20 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda20)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "savePasscode$lambda$46"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Z"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->savePasscode$lambda$46(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda21 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda21)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "savePasscode$lambda$49"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda21;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda21;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->savePasscode$lambda$49(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda22 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda22)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "updateBranchProduct$lambda$38"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;ILorg/json/JSONObject;)Lorg/json/JSONObject;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;ILorg/json/JSONObject;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$2:I

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$2:I

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda22;->f$3:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2, v3}, Lcom/unnatimarble/inventory/NativeAuthBridge;->updateBranchProduct$lambda$38(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda23 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda23)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "updateBranchProduct$lambda$41"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->updateBranchProduct$lambda$41(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda24 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda24)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "deleteBranchProduct$lambda$42"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Lorg/json/JSONObject;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda24;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/unnatimarble/inventory/NativeAuthBridge;->deleteBranchProduct$lambda$42(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda25 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda25)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "deleteBranchProduct$lambda$45"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda25;->f$2:I

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, v2, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->deleteBranchProduct$lambda$45(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;ILkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda26 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda26)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "deleteAccount$lambda$1"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda26;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda26;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->deleteAccount$lambda$1(Lcom/unnatimarble/inventory/NativeAuthBridge;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda27 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda27)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "createBranchProduct$lambda$34"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/backend/Backend;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda27;->f$2:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2}, Lcom/unnatimarble/inventory/NativeAuthBridge;->createBranchProduct$lambda$34(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda28 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda28)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "createBranchProduct$lambda$37"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->createBranchProduct$lambda$37(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda29 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda29)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "verifyAdminAccessCode$lambda$21"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda29;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda29;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    invoke-static {v0}, Lcom/unnatimarble/inventory/NativeAuthBridge;->verifyAdminAccessCode$lambda$21(Lcom/unnatimarble/inventory/NativeAuthBridge;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda3 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "joinWorkspace$lambda$4"
    proto = "(Ljava/lang/String;Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/unnatimarble/inventory/backend/Backend;

    invoke-static {v0, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->joinWorkspace$lambda$4(Ljava/lang/String;Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda4 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadWorkspace$lambda$2"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;"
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
    check-cast p1, Lcom/unnatimarble/inventory/backend/Backend;

    invoke-static {p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadWorkspace$lambda$2(Lcom/unnatimarble/inventory/backend/Backend;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda5 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "checkBranchCloudData$lambda$17"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/unnatimarble/inventory/NativeAuthBridge;->checkBranchCloudData$lambda$17(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda6 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchProducts$lambda$22"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;"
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

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchProducts$lambda$22(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda7 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchProducts$lambda$25"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchProducts$lambda$25(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda8 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchStock$lambda$26"
    proto = "(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;"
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

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;->f$0:Lcom/unnatimarble/inventory/backend/Backend;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchStock$lambda$26(Lcom/unnatimarble/inventory/backend/Backend;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda9 (com.unnatimarble.inventory.NativeAuthBridge$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/unnatimarble/inventory/NativeAuthBridge;"
    method = "loadBranchStock$lambda$29"
    proto = "(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1c
    versionHash = "9c309e1fe0130a519f42d3ae97bdf2a57c6c84ce491b9cd262c375723ff28541"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iput-object p2, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;->f$0:Lcom/unnatimarble/inventory/NativeAuthBridge;

    iget-object v1, p0, Lcom/unnatimarble/inventory/NativeAuthBridge$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    check-cast p1, Lkotlin/Result;

    invoke-static {v0, v1, p1}, Lcom/unnatimarble/inventory/NativeAuthBridge;->loadBranchStock$lambda$29(Lcom/unnatimarble/inventory/NativeAuthBridge;Ljava/lang/String;Lkotlin/Result;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
