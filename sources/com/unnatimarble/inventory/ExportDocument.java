package com.unnatimarble.inventory;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006\u0012\u0012\u0010\u0007\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00060\u0006\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006HÆ\u0003J\u0015\u0010\u0019\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00060\u0006HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\nHÆ\u0003JY\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u00062\u0014\b\u0002\u0010\u0007\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00060\u00062\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\nHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020!HÖ\u0001J\t\u0010\"\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u001d\u0010\u0007\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00060\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015¨\u0006#"}, d2 = {"Lcom/unnatimarble/inventory/ExportDocument;", "", "title", "", "subtitle", "columns", "", "rows", "templateId", "bill", "Lcom/unnatimarble/inventory/BillExportData;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Lcom/unnatimarble/inventory/BillExportData;)V", "getTitle", "()Ljava/lang/String;", "getSubtitle", "getColumns", "()Ljava/util/List;", "getRows", "getTemplateId", "getBill", "()Lcom/unnatimarble/inventory/BillExportData;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class ExportDocument {
    private final BillExportData bill;
    private final List<String> columns;
    private final List<List<String>> rows;
    private final String subtitle;
    private final String templateId;
    private final String title;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ExportDocument copy$default(ExportDocument exportDocument, String str, String str2, List list, List list2, String str3, BillExportData billExportData, int i, Object obj) {
        if ((i & 1) != 0) {
            str = exportDocument.title;
        }
        if ((i & 2) != 0) {
            str2 = exportDocument.subtitle;
        }
        if ((i & 4) != 0) {
            list = exportDocument.columns;
        }
        if ((i & 8) != 0) {
            list2 = exportDocument.rows;
        }
        if ((i & 16) != 0) {
            str3 = exportDocument.templateId;
        }
        if ((i & 32) != 0) {
            billExportData = exportDocument.bill;
        }
        String str4 = str3;
        BillExportData billExportData2 = billExportData;
        return exportDocument.copy(str, str2, list, list2, str4, billExportData2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSubtitle() {
        return this.subtitle;
    }

    public final List<String> component3() {
        return this.columns;
    }

    public final List<List<String>> component4() {
        return this.rows;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getTemplateId() {
        return this.templateId;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final BillExportData getBill() {
        return this.bill;
    }

    public final ExportDocument copy(String title, String subtitle, List<String> columns, List<? extends List<String>> rows, String templateId, BillExportData bill) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(subtitle, "subtitle");
        Intrinsics.checkNotNullParameter(columns, "columns");
        Intrinsics.checkNotNullParameter(rows, "rows");
        Intrinsics.checkNotNullParameter(templateId, "templateId");
        return new ExportDocument(title, subtitle, columns, rows, templateId, bill);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ExportDocument)) {
            return false;
        }
        ExportDocument exportDocument = (ExportDocument) other;
        return Intrinsics.areEqual(this.title, exportDocument.title) && Intrinsics.areEqual(this.subtitle, exportDocument.subtitle) && Intrinsics.areEqual(this.columns, exportDocument.columns) && Intrinsics.areEqual(this.rows, exportDocument.rows) && Intrinsics.areEqual(this.templateId, exportDocument.templateId) && Intrinsics.areEqual(this.bill, exportDocument.bill);
    }

    public int hashCode() {
        return (((((((((this.title.hashCode() * 31) + this.subtitle.hashCode()) * 31) + this.columns.hashCode()) * 31) + this.rows.hashCode()) * 31) + this.templateId.hashCode()) * 31) + (this.bill == null ? 0 : this.bill.hashCode());
    }

    public String toString() {
        return "ExportDocument(title=" + this.title + ", subtitle=" + this.subtitle + ", columns=" + this.columns + ", rows=" + this.rows + ", templateId=" + this.templateId + ", bill=" + this.bill + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ExportDocument(String title, String subtitle, List<String> columns, List<? extends List<String>> rows, String templateId, BillExportData bill) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(subtitle, "subtitle");
        Intrinsics.checkNotNullParameter(columns, "columns");
        Intrinsics.checkNotNullParameter(rows, "rows");
        Intrinsics.checkNotNullParameter(templateId, "templateId");
        this.title = title;
        this.subtitle = subtitle;
        this.columns = columns;
        this.rows = rows;
        this.templateId = templateId;
        this.bill = bill;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ ExportDocument(String str, String str2, List list, List list2, String str3, BillExportData billExportData, int i, DefaultConstructorMarker defaultConstructorMarker) {
        BillExportData billExportData2;
        if ((i & 32) == 0) {
            billExportData2 = billExportData;
        } else {
            billExportData2 = null;
        }
        this(str, str2, list, list2, str3, billExportData2);
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getSubtitle() {
        return this.subtitle;
    }

    public final List<String> getColumns() {
        return this.columns;
    }

    public final List<List<String>> getRows() {
        return this.rows;
    }

    public final String getTemplateId() {
        return this.templateId;
    }

    public final BillExportData getBill() {
        return this.bill;
    }
}
