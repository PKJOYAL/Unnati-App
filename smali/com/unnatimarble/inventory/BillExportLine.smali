###### Class com.unnatimarble.inventory.BillExportLine (com.unnatimarble.inventory.BillExportLine)
.class final Lcom/unnatimarble/inventory/BillExportLine;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/BillExportLine;",
        "",
        "name",
        "",
        "quantity",
        "",
        "unit",
        "rate",
        "amount",
        "<init>",
        "(Ljava/lang/String;DLjava/lang/String;DD)V",
        "getName",
        "()Ljava/lang/String;",
        "getQuantity",
        "()D",
        "getUnit",
        "getRate",
        "getAmount",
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
.field private final amount:D

.field private final name:Ljava/lang/String;

.field private final quantity:D

.field private final rate:D

.field private final unit:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;DLjava/lang/String;DD)V
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "quantity"    # D
    .param p4, "unit"    # Ljava/lang/String;
    .param p5, "rate"    # D
    .param p7, "amount"    # D

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unit"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    iput-wide p2, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    iput-object p4, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    iput-wide p5, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    iput-wide p7, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/BillExportLine;Ljava/lang/String;DLjava/lang/String;DDILjava/lang/Object;)Lcom/unnatimarble/inventory/BillExportLine;
    .registers 11

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_6

    iget-object p1, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_c

    iget-wide p2, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    :cond_c
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_12

    iget-object p4, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    :cond_12
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_18

    iget-wide p5, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    :cond_18
    and-int/lit8 p9, p9, 0x10

    if-eqz p9, :cond_1e

    iget-wide p7, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    :cond_1e
    move-wide p9, p7

    move-wide p7, p5

    move-object p6, p4

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p10}, Lcom/unnatimarble/inventory/BillExportLine;->copy(Ljava/lang/String;DLjava/lang/String;DD)Lcom/unnatimarble/inventory/BillExportLine;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    return-wide v0
.end method

.method public final component5()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;DLjava/lang/String;DD)Lcom/unnatimarble/inventory/BillExportLine;
    .registers 19

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unit"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/unnatimarble/inventory/BillExportLine;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-wide v6, p5

    move-wide/from16 v8, p7

    invoke-direct/range {v1 .. v9}, Lcom/unnatimarble/inventory/BillExportLine;-><init>(Ljava/lang/String;DLjava/lang/String;DD)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/BillExportLine;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/BillExportLine;

    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-wide v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_23

    return v2

    :cond_23
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    return v2

    :cond_2e
    iget-wide v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_39

    return v2

    :cond_39
    iget-wide v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_44

    return v2

    :cond_44
    return v0
.end method

.method public final getAmount()D
    .registers 3

    .line 94
    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    return-wide v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getQuantity()D
    .registers 3

    .line 94
    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    return-wide v0
.end method

.method public final getRate()D
    .registers 3

    .line 94
    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    return-wide v0
.end method

.method public final getUnit()Ljava/lang/String;
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportLine;->name:Ljava/lang/String;

    iget-wide v1, p0, Lcom/unnatimarble/inventory/BillExportLine;->quantity:D

    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportLine;->unit:Ljava/lang/String;

    iget-wide v4, p0, Lcom/unnatimarble/inventory/BillExportLine;->rate:D

    iget-wide v6, p0, Lcom/unnatimarble/inventory/BillExportLine;->amount:D

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "BillExportLine(name="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", quantity="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", amount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
