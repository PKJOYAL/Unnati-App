package com.unnatimarble.inventory;

import java.util.List;
import kotlin.Metadata;
import kotlin.io.ConstantsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.uuid.Uuid;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b0\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B±\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\f\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\u0003\u0012\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t\u0012\u0006\u0010\u0012\u001a\u00020\u0013\u0012\u0006\u0010\u0014\u001a\u00020\u0013\u0012\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00160\t\u0012\u0006\u0010\u0017\u001a\u00020\u0003\u0012\u0006\u0010\u0018\u001a\u00020\u0003\u0012\u0006\u0010\u0019\u001a\u00020\u0003¢\u0006\u0004\b\u001a\u0010\u001bJ\t\u00102\u001a\u00020\u0003HÆ\u0003J\t\u00103\u001a\u00020\u0003HÆ\u0003J\t\u00104\u001a\u00020\u0003HÆ\u0003J\t\u00105\u001a\u00020\u0003HÆ\u0003J\t\u00106\u001a\u00020\u0003HÆ\u0003J\u000f\u00107\u001a\b\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003J\t\u00108\u001a\u00020\u0003HÆ\u0003J\t\u00109\u001a\u00020\u0003HÆ\u0003J\t\u0010:\u001a\u00020\u0003HÆ\u0003J\t\u0010;\u001a\u00020\u0003HÆ\u0003J\t\u0010<\u001a\u00020\u0003HÆ\u0003J\t\u0010=\u001a\u00020\u0003HÆ\u0003J\u000f\u0010>\u001a\b\u0012\u0004\u0012\u00020\u00110\tHÆ\u0003J\t\u0010?\u001a\u00020\u0013HÆ\u0003J\t\u0010@\u001a\u00020\u0013HÆ\u0003J\u000f\u0010A\u001a\b\u0012\u0004\u0012\u00020\u00160\tHÆ\u0003J\t\u0010B\u001a\u00020\u0003HÆ\u0003J\t\u0010C\u001a\u00020\u0003HÆ\u0003J\t\u0010D\u001a\u00020\u0003HÆ\u0003JÙ\u0001\u0010E\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t2\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u00032\b\b\u0002\u0010\u000f\u001a\u00020\u00032\u000e\b\u0002\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t2\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00132\u000e\b\u0002\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00160\t2\b\b\u0002\u0010\u0017\u001a\u00020\u00032\b\b\u0002\u0010\u0018\u001a\u00020\u00032\b\b\u0002\u0010\u0019\u001a\u00020\u0003HÆ\u0001J\u0013\u0010F\u001a\u00020G2\b\u0010H\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010I\u001a\u00020JHÖ\u0001J\t\u0010K\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001dR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001dR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001dR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001dR\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\u001dR\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\u001dR\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u001dR\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b'\u0010\u001dR\u0011\u0010\u000e\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u001dR\u0011\u0010\u000f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u001dR\u0017\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t¢\u0006\b\n\u0000\u001a\u0004\b*\u0010#R\u0011\u0010\u0012\u001a\u00020\u0013¢\u0006\b\n\u0000\u001a\u0004\b+\u0010,R\u0011\u0010\u0014\u001a\u00020\u0013¢\u0006\b\n\u0000\u001a\u0004\b-\u0010,R\u0017\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00160\t¢\u0006\b\n\u0000\u001a\u0004\b.\u0010#R\u0011\u0010\u0017\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u0010\u001dR\u0011\u0010\u0018\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b0\u0010\u001dR\u0011\u0010\u0019\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b1\u0010\u001d¨\u0006L"}, d2 = {"Lcom/unnatimarble/inventory/BillExportData;", "", "templateId", "", "documentType", "number", "date", "sellerName", "sellerAddress", "", "sellerPhone", "sellerEmail", "sellerGstin", "accountName", "accountPhone", "accountAddress", "items", "Lcom/unnatimarble/inventory/BillExportLine;", "subtotal", "", "total", "sundries", "Lcom/unnatimarble/inventory/BillExportAdjustment;", "notes", "transporter", "ewayBill", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;DDLjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getTemplateId", "()Ljava/lang/String;", "getDocumentType", "getNumber", "getDate", "getSellerName", "getSellerAddress", "()Ljava/util/List;", "getSellerPhone", "getSellerEmail", "getSellerGstin", "getAccountName", "getAccountPhone", "getAccountAddress", "getItems", "getSubtotal", "()D", "getTotal", "getSundries", "getNotes", "getTransporter", "getEwayBill", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BillExportData {
    private final String accountAddress;
    private final String accountName;
    private final String accountPhone;
    private final String date;
    private final String documentType;
    private final String ewayBill;
    private final List<BillExportLine> items;
    private final String notes;
    private final String number;
    private final List<String> sellerAddress;
    private final String sellerEmail;
    private final String sellerGstin;
    private final String sellerName;
    private final String sellerPhone;
    private final double subtotal;
    private final List<BillExportAdjustment> sundries;
    private final String templateId;
    private final double total;
    private final String transporter;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ BillExportData copy$default(BillExportData billExportData, String str, String str2, String str3, String str4, String str5, List list, String str6, String str7, String str8, String str9, String str10, String str11, List list2, double d, double d2, List list3, String str12, String str13, String str14, int i, Object obj) {
        String str15 = (i & 1) != 0 ? billExportData.templateId : str;
        String str16 = (i & 2) != 0 ? billExportData.documentType : str2;
        String str17 = (i & 4) != 0 ? billExportData.number : str3;
        String str18 = (i & 8) != 0 ? billExportData.date : str4;
        String str19 = (i & 16) != 0 ? billExportData.sellerName : str5;
        List list4 = (i & 32) != 0 ? billExportData.sellerAddress : list;
        String str20 = (i & 64) != 0 ? billExportData.sellerPhone : str6;
        String str21 = (i & Uuid.SIZE_BITS) != 0 ? billExportData.sellerEmail : str7;
        String str22 = (i & 256) != 0 ? billExportData.sellerGstin : str8;
        String str23 = (i & ConstantsKt.MINIMUM_BLOCK_SIZE) != 0 ? billExportData.accountName : str9;
        String str24 = (i & 1024) != 0 ? billExportData.accountPhone : str10;
        String str25 = (i & 2048) != 0 ? billExportData.accountAddress : str11;
        List list5 = (i & ConstantsKt.DEFAULT_BLOCK_SIZE) != 0 ? billExportData.items : list2;
        String str26 = str15;
        String str27 = str16;
        double d3 = (i & ConstantsKt.DEFAULT_BUFFER_SIZE) != 0 ? billExportData.subtotal : d;
        double d4 = (i & 16384) != 0 ? billExportData.total : d2;
        return billExportData.copy(str26, str27, str17, str18, str19, list4, str20, str21, str22, str23, str24, str25, list5, d3, d4, (i & 32768) != 0 ? billExportData.sundries : list3, (i & 65536) != 0 ? billExportData.notes : str12, (i & 131072) != 0 ? billExportData.transporter : str13, (i & 262144) != 0 ? billExportData.ewayBill : str14);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getTemplateId() {
        return this.templateId;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getAccountName() {
        return this.accountName;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getAccountPhone() {
        return this.accountPhone;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final String getAccountAddress() {
        return this.accountAddress;
    }

    public final List<BillExportLine> component13() {
        return this.items;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final double getSubtotal() {
        return this.subtotal;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final double getTotal() {
        return this.total;
    }

    public final List<BillExportAdjustment> component16() {
        return this.sundries;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final String getNotes() {
        return this.notes;
    }

    /* JADX INFO: renamed from: component18, reason: from getter */
    public final String getTransporter() {
        return this.transporter;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final String getEwayBill() {
        return this.ewayBill;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getDocumentType() {
        return this.documentType;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getNumber() {
        return this.number;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getDate() {
        return this.date;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getSellerName() {
        return this.sellerName;
    }

    public final List<String> component6() {
        return this.sellerAddress;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getSellerPhone() {
        return this.sellerPhone;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getSellerEmail() {
        return this.sellerEmail;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getSellerGstin() {
        return this.sellerGstin;
    }

    public final BillExportData copy(String templateId, String documentType, String number, String date, String sellerName, List<String> sellerAddress, String sellerPhone, String sellerEmail, String sellerGstin, String accountName, String accountPhone, String accountAddress, List<BillExportLine> items, double subtotal, double total, List<BillExportAdjustment> sundries, String notes, String transporter, String ewayBill) {
        Intrinsics.checkNotNullParameter(templateId, "templateId");
        Intrinsics.checkNotNullParameter(documentType, "documentType");
        Intrinsics.checkNotNullParameter(number, "number");
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(sellerName, "sellerName");
        Intrinsics.checkNotNullParameter(sellerAddress, "sellerAddress");
        Intrinsics.checkNotNullParameter(sellerPhone, "sellerPhone");
        Intrinsics.checkNotNullParameter(sellerEmail, "sellerEmail");
        Intrinsics.checkNotNullParameter(sellerGstin, "sellerGstin");
        Intrinsics.checkNotNullParameter(accountName, "accountName");
        Intrinsics.checkNotNullParameter(accountPhone, "accountPhone");
        Intrinsics.checkNotNullParameter(accountAddress, "accountAddress");
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(sundries, "sundries");
        Intrinsics.checkNotNullParameter(notes, "notes");
        Intrinsics.checkNotNullParameter(transporter, "transporter");
        Intrinsics.checkNotNullParameter(ewayBill, "ewayBill");
        return new BillExportData(templateId, documentType, number, date, sellerName, sellerAddress, sellerPhone, sellerEmail, sellerGstin, accountName, accountPhone, accountAddress, items, subtotal, total, sundries, notes, transporter, ewayBill);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BillExportData)) {
            return false;
        }
        BillExportData billExportData = (BillExportData) other;
        return Intrinsics.areEqual(this.templateId, billExportData.templateId) && Intrinsics.areEqual(this.documentType, billExportData.documentType) && Intrinsics.areEqual(this.number, billExportData.number) && Intrinsics.areEqual(this.date, billExportData.date) && Intrinsics.areEqual(this.sellerName, billExportData.sellerName) && Intrinsics.areEqual(this.sellerAddress, billExportData.sellerAddress) && Intrinsics.areEqual(this.sellerPhone, billExportData.sellerPhone) && Intrinsics.areEqual(this.sellerEmail, billExportData.sellerEmail) && Intrinsics.areEqual(this.sellerGstin, billExportData.sellerGstin) && Intrinsics.areEqual(this.accountName, billExportData.accountName) && Intrinsics.areEqual(this.accountPhone, billExportData.accountPhone) && Intrinsics.areEqual(this.accountAddress, billExportData.accountAddress) && Intrinsics.areEqual(this.items, billExportData.items) && Double.compare(this.subtotal, billExportData.subtotal) == 0 && Double.compare(this.total, billExportData.total) == 0 && Intrinsics.areEqual(this.sundries, billExportData.sundries) && Intrinsics.areEqual(this.notes, billExportData.notes) && Intrinsics.areEqual(this.transporter, billExportData.transporter) && Intrinsics.areEqual(this.ewayBill, billExportData.ewayBill);
    }

    public int hashCode() {
        return (((((((((((((((((((((((((((((((((((this.templateId.hashCode() * 31) + this.documentType.hashCode()) * 31) + this.number.hashCode()) * 31) + this.date.hashCode()) * 31) + this.sellerName.hashCode()) * 31) + this.sellerAddress.hashCode()) * 31) + this.sellerPhone.hashCode()) * 31) + this.sellerEmail.hashCode()) * 31) + this.sellerGstin.hashCode()) * 31) + this.accountName.hashCode()) * 31) + this.accountPhone.hashCode()) * 31) + this.accountAddress.hashCode()) * 31) + this.items.hashCode()) * 31) + Double.hashCode(this.subtotal)) * 31) + Double.hashCode(this.total)) * 31) + this.sundries.hashCode()) * 31) + this.notes.hashCode()) * 31) + this.transporter.hashCode()) * 31) + this.ewayBill.hashCode();
    }

    public String toString() {
        return "BillExportData(templateId=" + this.templateId + ", documentType=" + this.documentType + ", number=" + this.number + ", date=" + this.date + ", sellerName=" + this.sellerName + ", sellerAddress=" + this.sellerAddress + ", sellerPhone=" + this.sellerPhone + ", sellerEmail=" + this.sellerEmail + ", sellerGstin=" + this.sellerGstin + ", accountName=" + this.accountName + ", accountPhone=" + this.accountPhone + ", accountAddress=" + this.accountAddress + ", items=" + this.items + ", subtotal=" + this.subtotal + ", total=" + this.total + ", sundries=" + this.sundries + ", notes=" + this.notes + ", transporter=" + this.transporter + ", ewayBill=" + this.ewayBill + ")";
    }

    public BillExportData(String templateId, String documentType, String number, String date, String sellerName, List<String> sellerAddress, String sellerPhone, String sellerEmail, String sellerGstin, String accountName, String accountPhone, String accountAddress, List<BillExportLine> items, double subtotal, double total, List<BillExportAdjustment> sundries, String notes, String transporter, String ewayBill) {
        Intrinsics.checkNotNullParameter(templateId, "templateId");
        Intrinsics.checkNotNullParameter(documentType, "documentType");
        Intrinsics.checkNotNullParameter(number, "number");
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(sellerName, "sellerName");
        Intrinsics.checkNotNullParameter(sellerAddress, "sellerAddress");
        Intrinsics.checkNotNullParameter(sellerPhone, "sellerPhone");
        Intrinsics.checkNotNullParameter(sellerEmail, "sellerEmail");
        Intrinsics.checkNotNullParameter(sellerGstin, "sellerGstin");
        Intrinsics.checkNotNullParameter(accountName, "accountName");
        Intrinsics.checkNotNullParameter(accountPhone, "accountPhone");
        Intrinsics.checkNotNullParameter(accountAddress, "accountAddress");
        Intrinsics.checkNotNullParameter(items, "items");
        Intrinsics.checkNotNullParameter(sundries, "sundries");
        Intrinsics.checkNotNullParameter(notes, "notes");
        Intrinsics.checkNotNullParameter(transporter, "transporter");
        Intrinsics.checkNotNullParameter(ewayBill, "ewayBill");
        this.templateId = templateId;
        this.documentType = documentType;
        this.number = number;
        this.date = date;
        this.sellerName = sellerName;
        this.sellerAddress = sellerAddress;
        this.sellerPhone = sellerPhone;
        this.sellerEmail = sellerEmail;
        this.sellerGstin = sellerGstin;
        this.accountName = accountName;
        this.accountPhone = accountPhone;
        this.accountAddress = accountAddress;
        this.items = items;
        this.subtotal = subtotal;
        this.total = total;
        this.sundries = sundries;
        this.notes = notes;
        this.transporter = transporter;
        this.ewayBill = ewayBill;
    }

    public final String getTemplateId() {
        return this.templateId;
    }

    public final String getDocumentType() {
        return this.documentType;
    }

    public final String getNumber() {
        return this.number;
    }

    public final String getDate() {
        return this.date;
    }

    public final String getSellerName() {
        return this.sellerName;
    }

    public final List<String> getSellerAddress() {
        return this.sellerAddress;
    }

    public final String getSellerPhone() {
        return this.sellerPhone;
    }

    public final String getSellerEmail() {
        return this.sellerEmail;
    }

    public final String getSellerGstin() {
        return this.sellerGstin;
    }

    public final String getAccountName() {
        return this.accountName;
    }

    public final String getAccountPhone() {
        return this.accountPhone;
    }

    public final String getAccountAddress() {
        return this.accountAddress;
    }

    public final List<BillExportLine> getItems() {
        return this.items;
    }

    public final double getSubtotal() {
        return this.subtotal;
    }

    public final double getTotal() {
        return this.total;
    }

    public final List<BillExportAdjustment> getSundries() {
        return this.sundries;
    }

    public final String getNotes() {
        return this.notes;
    }

    public final String getTransporter() {
        return this.transporter;
    }

    public final String getEwayBill() {
        return this.ewayBill;
    }
}
