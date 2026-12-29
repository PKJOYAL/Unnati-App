###### Class com.unnatimarble.inventory.BillTheme (com.unnatimarble.inventory.BillTheme)
.class final Lcom/unnatimarble/inventory/BillTheme;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/BillTheme;",
        "",
        "accent",
        "",
        "soft",
        "ink",
        "style",
        "",
        "<init>",
        "(IIILjava/lang/String;)V",
        "getAccent",
        "()I",
        "getSoft",
        "getInk",
        "getStyle",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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
.field private final accent:I

.field private final ink:I

.field private final soft:I

.field private final style:Ljava/lang/String;


# direct methods
.method public constructor <init>(IIILjava/lang/String;)V
    .registers 6
    .param p1, "accent"    # I
    .param p2, "soft"    # I
    .param p3, "ink"    # I
    .param p4, "style"    # Ljava/lang/String;

    const-string v0, "style"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput p1, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    .line 120
    iput p2, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    .line 121
    iput p3, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    .line 122
    iput-object p4, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    .line 118
    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/BillTheme;IIILjava/lang/String;ILjava/lang/Object;)Lcom/unnatimarble/inventory/BillTheme;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget p1, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget p3, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/unnatimarble/inventory/BillTheme;->copy(IIILjava/lang/String;)Lcom/unnatimarble/inventory/BillTheme;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    return v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    return v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(IIILjava/lang/String;)Lcom/unnatimarble/inventory/BillTheme;
    .registers 6

    const-string v0, "style"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/unnatimarble/inventory/BillTheme;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/unnatimarble/inventory/BillTheme;-><init>(IIILjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/BillTheme;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/BillTheme;

    iget v3, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    iget v4, v1, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    if-eq v3, v4, :cond_14

    return v2

    :cond_14
    iget v3, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    iget v4, v1, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    if-eq v3, v4, :cond_1b

    return v2

    :cond_1b
    iget v3, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    iget v4, v1, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    if-eq v3, v4, :cond_22

    return v2

    :cond_22
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    iget-object v1, v1, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getAccent()I
    .registers 2

    .line 119
    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    return v0
.end method

.method public final getInk()I
    .registers 2

    .line 121
    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    return v0
.end method

.method public final getSoft()I
    .registers 2

    .line 120
    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    return v0
.end method

.method public final getStyle()Ljava/lang/String;
    .registers 2

    .line 122
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget v0, p0, Lcom/unnatimarble/inventory/BillTheme;->accent:I

    iget v1, p0, Lcom/unnatimarble/inventory/BillTheme;->soft:I

    iget v2, p0, Lcom/unnatimarble/inventory/BillTheme;->ink:I

    iget-object v3, p0, Lcom/unnatimarble/inventory/BillTheme;->style:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BillTheme(accent="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", soft="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ink="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", style="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
