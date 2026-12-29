###### Class com.unnatimarble.inventory.BillExportData (com.unnatimarble.inventory.BillExportData)
.class final Lcom/unnatimarble/inventory/BillExportData;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u00080\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u00b1\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00030\t\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\u0003\u0012\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\t\u0012\u0006\u0010\u0012\u001a\u00020\u0013\u0012\u0006\u0010\u0014\u001a\u00020\u0013\u0012\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\t\u0012\u0006\u0010\u0017\u001a\u00020\u0003\u0012\u0006\u0010\u0018\u001a\u00020\u0003\u0012\u0006\u0010\u0019\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u001a\u0010\u001bJ\t\u00102\u001a\u00020\u0003H\u00c6\u0003J\t\u00103\u001a\u00020\u0003H\u00c6\u0003J\t\u00104\u001a\u00020\u0003H\u00c6\u0003J\t\u00105\u001a\u00020\u0003H\u00c6\u0003J\t\u00106\u001a\u00020\u0003H\u00c6\u0003J\u000f\u00107\u001a\u0008\u0012\u0004\u0012\u00020\u00030\tH\u00c6\u0003J\t\u00108\u001a\u00020\u0003H\u00c6\u0003J\t\u00109\u001a\u00020\u0003H\u00c6\u0003J\t\u0010:\u001a\u00020\u0003H\u00c6\u0003J\t\u0010;\u001a\u00020\u0003H\u00c6\u0003J\t\u0010<\u001a\u00020\u0003H\u00c6\u0003J\t\u0010=\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010>\u001a\u0008\u0012\u0004\u0012\u00020\u00110\tH\u00c6\u0003J\t\u0010?\u001a\u00020\u0013H\u00c6\u0003J\t\u0010@\u001a\u00020\u0013H\u00c6\u0003J\u000f\u0010A\u001a\u0008\u0012\u0004\u0012\u00020\u00160\tH\u00c6\u0003J\t\u0010B\u001a\u00020\u0003H\u00c6\u0003J\t\u0010C\u001a\u00020\u0003H\u00c6\u0003J\t\u0010D\u001a\u00020\u0003H\u00c6\u0003J\u00d9\u0001\u0010E\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00030\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\t2\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00132\u000e\u0008\u0002\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\t2\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010F\u001a\u00020G2\u0008\u0010H\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010I\u001a\u00020JH\u00d6\u0001J\t\u0010K\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001dR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001dR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u001dR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001dR\u0017\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00030\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u001dR\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u001dR\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\u001dR\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010\u001dR\u0011\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u001dR\u0011\u0010\u000f\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u001dR\u0017\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010#R\u0011\u0010\u0012\u001a\u00020\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010,R\u0011\u0010\u0014\u001a\u00020\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010,R\u0017\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010#R\u0011\u0010\u0017\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008/\u0010\u001dR\u0011\u0010\u0018\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00080\u0010\u001dR\u0011\u0010\u0019\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u0010\u001d\u00a8\u0006L"
    }
    d2 = {
        "Lcom/unnatimarble/inventory/BillExportData;",
        "",
        "templateId",
        "",
        "documentType",
        "number",
        "date",
        "sellerName",
        "sellerAddress",
        "",
        "sellerPhone",
        "sellerEmail",
        "sellerGstin",
        "accountName",
        "accountPhone",
        "accountAddress",
        "items",
        "Lcom/unnatimarble/inventory/BillExportLine;",
        "subtotal",
        "",
        "total",
        "sundries",
        "Lcom/unnatimarble/inventory/BillExportAdjustment;",
        "notes",
        "transporter",
        "ewayBill",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getTemplateId",
        "()Ljava/lang/String;",
        "getDocumentType",
        "getNumber",
        "getDate",
        "getSellerName",
        "getSellerAddress",
        "()Ljava/util/List;",
        "getSellerPhone",
        "getSellerEmail",
        "getSellerGstin",
        "getAccountName",
        "getAccountPhone",
        "getAccountAddress",
        "getItems",
        "getSubtotal",
        "()D",
        "getTotal",
        "getSundries",
        "getNotes",
        "getTransporter",
        "getEwayBill",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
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
.field private final accountAddress:Ljava/lang/String;

.field private final accountName:Ljava/lang/String;

.field private final accountPhone:Ljava/lang/String;

.field private final date:Ljava/lang/String;

.field private final documentType:Ljava/lang/String;

.field private final ewayBill:Ljava/lang/String;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportLine;",
            ">;"
        }
    .end annotation
.end field

.field private final notes:Ljava/lang/String;

.field private final number:Ljava/lang/String;

.field private final sellerAddress:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sellerEmail:Ljava/lang/String;

.field private final sellerGstin:Ljava/lang/String;

.field private final sellerName:Ljava/lang/String;

.field private final sellerPhone:Ljava/lang/String;

.field private final subtotal:D

.field private final sundries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportAdjustment;",
            ">;"
        }
    .end annotation
.end field

.field private final templateId:Ljava/lang/String;

.field private final total:D

.field private final transporter:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 38
    .param p1, "templateId"    # Ljava/lang/String;
    .param p2, "documentType"    # Ljava/lang/String;
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "date"    # Ljava/lang/String;
    .param p5, "sellerName"    # Ljava/lang/String;
    .param p6, "sellerAddress"    # Ljava/util/List;
    .param p7, "sellerPhone"    # Ljava/lang/String;
    .param p8, "sellerEmail"    # Ljava/lang/String;
    .param p9, "sellerGstin"    # Ljava/lang/String;
    .param p10, "accountName"    # Ljava/lang/String;
    .param p11, "accountPhone"    # Ljava/lang/String;
    .param p12, "accountAddress"    # Ljava/lang/String;
    .param p13, "items"    # Ljava/util/List;
    .param p14, "subtotal"    # D
    .param p16, "total"    # D
    .param p18, "sundries"    # Ljava/util/List;
    .param p19, "notes"    # Ljava/lang/String;
    .param p20, "transporter"    # Ljava/lang/String;
    .param p21, "ewayBill"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportLine;",
            ">;DD",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportAdjustment;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p18

    move-object/from16 v15, p19

    const-string v0, "templateId"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "documentType"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "number"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "date"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerName"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerAddress"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerPhone"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerEmail"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerGstin"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountName"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountPhone"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountAddress"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sundries"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notes"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transporter"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ewayBill"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 97
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    .line 98
    iput-object v2, v0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    .line 99
    iput-object v3, v0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    .line 100
    iput-object v4, v0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    .line 101
    iput-object v5, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    .line 102
    iput-object v6, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    .line 103
    iput-object v7, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    .line 104
    iput-object v8, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    .line 105
    iput-object v9, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    .line 106
    iput-object v10, v0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    .line 107
    iput-object v11, v0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    .line 108
    iput-object v12, v0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    .line 109
    iput-object v13, v0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    .line 110
    move-wide/from16 v1, p14

    iput-wide v1, v0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    .line 111
    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    .line 112
    iput-object v14, v0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    .line 113
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    .line 114
    move-object/from16 v2, p20

    iput-object v2, v0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    .line 115
    iput-object v15, v0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    .line 96
    return-void
.end method

.method public static synthetic copy$default(Lcom/unnatimarble/inventory/BillExportData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/unnatimarble/inventory/BillExportData;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p22

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_b

    iget-object v2, v0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    goto :goto_d

    :cond_b
    move-object/from16 v2, p1

    :goto_d
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_14

    iget-object v3, v0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    goto :goto_16

    :cond_14
    move-object/from16 v3, p2

    :goto_16
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1d

    iget-object v4, v0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    goto :goto_1f

    :cond_1d
    move-object/from16 v4, p3

    :goto_1f
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_26

    iget-object v5, v0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    goto :goto_28

    :cond_26
    move-object/from16 v5, p4

    :goto_28
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2f

    iget-object v6, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    goto :goto_31

    :cond_2f
    move-object/from16 v6, p5

    :goto_31
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_38

    iget-object v7, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    goto :goto_3a

    :cond_38
    move-object/from16 v7, p6

    :goto_3a
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_41

    iget-object v8, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    goto :goto_43

    :cond_41
    move-object/from16 v8, p7

    :goto_43
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_4a

    iget-object v9, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    goto :goto_4c

    :cond_4a
    move-object/from16 v9, p8

    :goto_4c
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_53

    iget-object v10, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    goto :goto_55

    :cond_53
    move-object/from16 v10, p9

    :goto_55
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_5c

    iget-object v11, v0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    goto :goto_5e

    :cond_5c
    move-object/from16 v11, p10

    :goto_5e
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_65

    iget-object v12, v0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    goto :goto_67

    :cond_65
    move-object/from16 v12, p11

    :goto_67
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_6e

    iget-object v13, v0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    goto :goto_70

    :cond_6e
    move-object/from16 v13, p12

    :goto_70
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_77

    iget-object v14, v0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    goto :goto_79

    :cond_77
    move-object/from16 v14, p13

    :goto_79
    and-int/lit16 v15, v1, 0x2000

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    if-eqz v15, :cond_84

    iget-wide v2, v0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    goto :goto_86

    :cond_84
    move-wide/from16 v2, p14

    :goto_86
    and-int/lit16 v15, v1, 0x4000

    move-wide/from16 p3, v2

    if-eqz v15, :cond_8f

    iget-wide v1, v0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    goto :goto_91

    :cond_8f
    move-wide/from16 v1, p16

    :goto_91
    const v3, 0x8000

    and-int v3, p22, v3

    if-eqz v3, :cond_9b

    iget-object v3, v0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    goto :goto_9d

    :cond_9b
    move-object/from16 v3, p18

    :goto_9d
    const/high16 v15, 0x10000

    and-int v15, p22, v15

    if-eqz v15, :cond_a6

    iget-object v15, v0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    goto :goto_a8

    :cond_a6
    move-object/from16 v15, p19

    :goto_a8
    const/high16 v16, 0x20000

    and-int v16, p22, v16

    move-wide/from16 p5, v1

    if-eqz v16, :cond_b3

    iget-object v1, v0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    goto :goto_b5

    :cond_b3
    move-object/from16 v1, p20

    :goto_b5
    const/high16 v2, 0x40000

    and-int v2, p22, v2

    if-eqz v2, :cond_c0

    iget-object v2, v0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    move-object/from16 p22, v2

    goto :goto_c2

    :cond_c0
    move-object/from16 p22, p21

    :goto_c2
    move-wide/from16 p15, p3

    move-wide/from16 p17, p5

    move-object/from16 p21, v1

    move-object/from16 p19, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move-object/from16 p7, v7

    move-object/from16 p8, v8

    move-object/from16 p9, v9

    move-object/from16 p10, v10

    move-object/from16 p11, v11

    move-object/from16 p12, v12

    move-object/from16 p13, v13

    move-object/from16 p14, v14

    move-object/from16 p20, v15

    move-object/from16 p3, p2

    move-object/from16 p2, p1

    move-object/from16 p1, v0

    invoke-virtual/range {p1 .. p22}, Lcom/unnatimarble/inventory/BillExportData;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/unnatimarble/inventory/BillExportData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    return-object v0
.end method

.method public final component13()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportLine;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    return-object v0
.end method

.method public final component14()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    return-wide v0
.end method

.method public final component15()D
    .registers 3

    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    return-wide v0
.end method

.method public final component16()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportAdjustment;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    return-object v0
.end method

.method public final component17()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    return-object v0
.end method

.method public final component18()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    return-object v0
.end method

.method public final component19()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/unnatimarble/inventory/BillExportData;
    .registers 45
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportLine;",
            ">;DD",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportAdjustment;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/unnatimarble/inventory/BillExportData;"
        }
    .end annotation

    const-string v0, "templateId"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "documentType"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "number"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "date"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerName"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerAddress"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerPhone"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerEmail"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sellerGstin"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountName"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountPhone"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accountAddress"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sundries"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notes"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transporter"

    move-object/from16 v1, p20

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ewayBill"

    move-object/from16 v1, p21

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/unnatimarble/inventory/BillExportData;

    move-wide/from16 v17, p16

    move-object/from16 v19, p18

    move-object/from16 v21, p20

    move-object/from16 v22, p21

    move-object/from16 v20, v15

    move-wide/from16 v15, p14

    invoke-direct/range {v1 .. v22}, Lcom/unnatimarble/inventory/BillExportData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unnatimarble/inventory/BillExportData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/unnatimarble/inventory/BillExportData;

    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    return v2

    :cond_23
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    return v2

    :cond_2e
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39

    return v2

    :cond_39
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44

    return v2

    :cond_44
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f

    return v2

    :cond_4f
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5a

    return v2

    :cond_5a
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_65

    return v2

    :cond_65
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_70

    return v2

    :cond_70
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7b

    return v2

    :cond_7b
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_86

    return v2

    :cond_86
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_91

    return v2

    :cond_91
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9c

    return v2

    :cond_9c
    iget-wide v3, p0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_a7

    return v2

    :cond_a7
    iget-wide v3, p0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    iget-wide v5, v1, Lcom/unnatimarble/inventory/BillExportData;->total:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_b2

    return v2

    :cond_b2
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bd

    return v2

    :cond_bd
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    return v2

    :cond_c8
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    iget-object v4, v1, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d3

    return v2

    :cond_d3
    iget-object v3, p0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    iget-object v1, v1, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_de

    return v2

    :cond_de
    return v0
.end method

.method public final getAccountAddress()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    return-object v0
.end method

.method public final getAccountName()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    return-object v0
.end method

.method public final getAccountPhone()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    return-object v0
.end method

.method public final getDate()Ljava/lang/String;
    .registers 2

    .line 100
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final getDocumentType()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getEwayBill()Ljava/lang/String;
    .registers 2

    .line 115
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    return-object v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportLine;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    return-object v0
.end method

.method public final getNotes()Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    return-object v0
.end method

.method public final getNumber()Ljava/lang/String;
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    return-object v0
.end method

.method public final getSellerAddress()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    return-object v0
.end method

.method public final getSellerEmail()Ljava/lang/String;
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    return-object v0
.end method

.method public final getSellerGstin()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    return-object v0
.end method

.method public final getSellerName()Ljava/lang/String;
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    return-object v0
.end method

.method public final getSellerPhone()Ljava/lang/String;
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    return-object v0
.end method

.method public final getSubtotal()D
    .registers 3

    .line 110
    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    return-wide v0
.end method

.method public final getSundries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/unnatimarble/inventory/BillExportAdjustment;",
            ">;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    return-object v0
.end method

.method public final getTemplateId()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotal()D
    .registers 3

    .line 111
    iget-wide v0, p0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    return-wide v0
.end method

.method public final getTransporter()Ljava/lang/String;
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    iget-object v0, p0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/unnatimarble/inventory/BillExportData;->templateId:Ljava/lang/String;

    iget-object v2, v0, Lcom/unnatimarble/inventory/BillExportData;->documentType:Ljava/lang/String;

    iget-object v3, v0, Lcom/unnatimarble/inventory/BillExportData;->number:Ljava/lang/String;

    iget-object v4, v0, Lcom/unnatimarble/inventory/BillExportData;->date:Ljava/lang/String;

    iget-object v5, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerName:Ljava/lang/String;

    iget-object v6, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerAddress:Ljava/util/List;

    iget-object v7, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerPhone:Ljava/lang/String;

    iget-object v8, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerEmail:Ljava/lang/String;

    iget-object v9, v0, Lcom/unnatimarble/inventory/BillExportData;->sellerGstin:Ljava/lang/String;

    iget-object v10, v0, Lcom/unnatimarble/inventory/BillExportData;->accountName:Ljava/lang/String;

    iget-object v11, v0, Lcom/unnatimarble/inventory/BillExportData;->accountPhone:Ljava/lang/String;

    iget-object v12, v0, Lcom/unnatimarble/inventory/BillExportData;->accountAddress:Ljava/lang/String;

    iget-object v13, v0, Lcom/unnatimarble/inventory/BillExportData;->items:Ljava/util/List;

    iget-wide v14, v0, Lcom/unnatimarble/inventory/BillExportData;->subtotal:D

    move-wide/from16 v16, v14

    iget-wide v14, v0, Lcom/unnatimarble/inventory/BillExportData;->total:D

    move-wide/from16 v18, v14

    iget-object v14, v0, Lcom/unnatimarble/inventory/BillExportData;->sundries:Ljava/util/List;

    iget-object v15, v0, Lcom/unnatimarble/inventory/BillExportData;->notes:Ljava/lang/String;

    move-object/from16 v20, v15

    iget-object v15, v0, Lcom/unnatimarble/inventory/BillExportData;->transporter:Ljava/lang/String;

    move-object/from16 v21, v15

    iget-object v15, v0, Lcom/unnatimarble/inventory/BillExportData;->ewayBill:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v15

    const-string v15, "BillExportData(templateId="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", documentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", date="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sellerName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sellerAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sellerPhone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sellerEmail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sellerGstin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accountName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accountPhone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accountAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", items="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", subtotal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v16

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sundries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", notes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", transporter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ewayBill="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
