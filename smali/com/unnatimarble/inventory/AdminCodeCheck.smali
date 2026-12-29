###### Class com.unnatimarble.inventory.AdminCodeCheck (com.unnatimarble.inventory.AdminCodeCheck)
.class public final Lcom/unnatimarble/inventory/AdminCodeCheck;
.super Ljava/lang/Object;
.source "QuickLogin.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000f\n\u0002\u0010\u000e\n\u0000\u0008\u0080\u0008\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/AdminCodeCheck;",
        "",
        "accepted",
        "",
        "lockedOut",
        "attemptsLeft",
        "",
        "<init>",
        "(ZZI)V",
        "getAccepted",
        "()Z",
        "getLockedOut",
        "getAttemptsLeft",
        "()I",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final accepted:Z

.field private final attemptsLeft:I

.field private final lockedOut:Z


# direct methods
.method public constructor <init>(ZZI)V
    .registers 4
    .param p1, "accepted"    # Z
    .param p2, "lockedOut"    # Z
    .param p3, "attemptsLeft"    # I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-boolean p1, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    .line 16
    iput-boolean p2, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    .line 17
    iput p3, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    .line 14
    return-void
.end method

.method public synthetic constructor <init>(ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    .line 14
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_5

    .line 16
    const/4 p2, 0x0

    .line 14
    :cond_5
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_a

    .line 17
    const/4 p3, 0x6

    .line 14
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/unnatimarble/inventory/AdminCodeCheck;-><init>(ZZI)V

    .line 18
    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/AdminCodeCheck;ZZIILjava/lang/Object;)Lcom/unnatimarble/inventory/AdminCodeCheck;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-boolean p1, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-boolean p2, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/unnatimarble/inventory/AdminCodeCheck;->copy(ZZI)Lcom/unnatimarble/inventory/AdminCodeCheck;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .registers 2

    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    return v0
.end method

.method public final component2()Z
    .registers 2

    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    return v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    return v0
.end method

.method public final copy(ZZI)Lcom/unnatimarble/inventory/AdminCodeCheck;
    .registers 5

    new-instance v0, Lcom/unnatimarble/inventory/AdminCodeCheck;

    invoke-direct {v0, p1, p2, p3}, Lcom/unnatimarble/inventory/AdminCodeCheck;-><init>(ZZI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/AdminCodeCheck;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/AdminCodeCheck;

    iget-boolean v3, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    iget-boolean v4, v1, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    if-eq v3, v4, :cond_14

    return v2

    :cond_14
    iget-boolean v3, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    iget-boolean v4, v1, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    if-eq v3, v4, :cond_1b

    return v2

    :cond_1b
    iget v3, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    iget v1, v1, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    if-eq v3, v1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getAccepted()Z
    .registers 2

    .line 15
    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    return v0
.end method

.method public final getAttemptsLeft()I
    .registers 2

    .line 17
    iget v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    return v0
.end method

.method public final getLockedOut()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-boolean v0, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->accepted:Z

    iget-boolean v1, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->lockedOut:Z

    iget v2, p0, Lcom/unnatimarble/inventory/AdminCodeCheck;->attemptsLeft:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AdminCodeCheck(accepted="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", lockedOut="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", attemptsLeft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
