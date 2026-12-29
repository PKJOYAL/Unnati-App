###### Class com.unnatimarble.inventory.SalesOrderNotificationDetails (com.unnatimarble.inventory.SalesOrderNotificationDetails)
.class final Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0006\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0008H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;",
        "",
        "orderId",
        "",
        "branchId",
        "orderNumber",
        "customerName",
        "total",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V",
        "getOrderId",
        "()Ljava/lang/String;",
        "getBranchId",
        "getOrderNumber",
        "getCustomerName",
        "getTotal",
        "()D",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final branchId:Ljava/lang/String;

.field private final customerName:Ljava/lang/String;

.field private final orderId:Ljava/lang/String;

.field private final orderNumber:Ljava/lang/String;

.field private final total:D


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V
    .registers 8
    .param p1, "orderId"    # Ljava/lang/String;
    .param p2, "branchId"    # Ljava/lang/String;
    .param p3, "orderNumber"    # Ljava/lang/String;
    .param p4, "customerName"    # Ljava/lang/String;
    .param p5, "total"    # D

    const-string v0, "orderId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "orderNumber"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "customerName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    .line 79
    iput-object p2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    .line 80
    iput-object p3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    .line 81
    iput-object p4, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    .line 82
    iput-wide p5, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    .line 77
    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/lang/Object;)Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;
    .registers 9

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    :cond_c
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_12

    iget-object p3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    :cond_12
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_18

    iget-object p4, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    :cond_18
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_1e

    iget-wide p5, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    :cond_1e
    move-wide p7, p5

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;
    .registers 15

    const-string v0, "orderId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "branchId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "orderNumber"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "customerName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;

    iget-object v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-object v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    return v2

    :cond_23
    iget-object v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    return v2

    :cond_2e
    iget-object v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39

    return v2

    :cond_39
    iget-wide v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_44

    return v2

    :cond_44
    return v0
.end method

.method public final getBranchId()Ljava/lang/String;
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    return-object v0
.end method

.method public final getCustomerName()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    return-object v0
.end method

.method public final getOrderId()Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    return-object v0
.end method

.method public final getOrderNumber()Ljava/lang/String;
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotal()D
    .registers 3

    .line 82
    iget-wide v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    return-wide v0
.end method

.method public hashCode()I
    .registers 5

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderId:Ljava/lang/String;

    iget-object v1, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->branchId:Ljava/lang/String;

    iget-object v2, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->orderNumber:Ljava/lang/String;

    iget-object v3, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->customerName:Ljava/lang/String;

    iget-wide v4, p0, Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;->total:D

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SalesOrderNotificationDetails(orderId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", branchId="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", orderNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", customerName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
