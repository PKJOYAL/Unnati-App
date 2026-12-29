package com.unnatimarble.inventory;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000e¨\u0006\u001e"}, d2 = {"Lcom/unnatimarble/inventory/BillExportLine;", "", "name", "", "quantity", "", "unit", "rate", "amount", "<init>", "(Ljava/lang/String;DLjava/lang/String;DD)V", "getName", "()Ljava/lang/String;", "getQuantity", "()D", "getUnit", "getRate", "getAmount", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BillExportLine {
    private final double amount;
    private final String name;
    private final double quantity;
    private final double rate;
    private final String unit;

    public static /* synthetic */ BillExportLine copy$default(BillExportLine billExportLine, String str, double d, String str2, double d2, double d3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = billExportLine.name;
        }
        if ((i & 2) != 0) {
            d = billExportLine.quantity;
        }
        if ((i & 4) != 0) {
            str2 = billExportLine.unit;
        }
        if ((i & 8) != 0) {
            d2 = billExportLine.rate;
        }
        if ((i & 16) != 0) {
            d3 = billExportLine.amount;
        }
        String str3 = str2;
        return billExportLine.copy(str, d, str3, d2, d3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final double getQuantity() {
        return this.quantity;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUnit() {
        return this.unit;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final double getRate() {
        return this.rate;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final double getAmount() {
        return this.amount;
    }

    public final BillExportLine copy(String name, double quantity, String unit, double rate, double amount) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(unit, "unit");
        return new BillExportLine(name, quantity, unit, rate, amount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BillExportLine)) {
            return false;
        }
        BillExportLine billExportLine = (BillExportLine) other;
        return Intrinsics.areEqual(this.name, billExportLine.name) && Double.compare(this.quantity, billExportLine.quantity) == 0 && Intrinsics.areEqual(this.unit, billExportLine.unit) && Double.compare(this.rate, billExportLine.rate) == 0 && Double.compare(this.amount, billExportLine.amount) == 0;
    }

    public int hashCode() {
        return (((((((this.name.hashCode() * 31) + Double.hashCode(this.quantity)) * 31) + this.unit.hashCode()) * 31) + Double.hashCode(this.rate)) * 31) + Double.hashCode(this.amount);
    }

    public String toString() {
        return "BillExportLine(name=" + this.name + ", quantity=" + this.quantity + ", unit=" + this.unit + ", rate=" + this.rate + ", amount=" + this.amount + ")";
    }

    public BillExportLine(String name, double quantity, String unit, double rate, double amount) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(unit, "unit");
        this.name = name;
        this.quantity = quantity;
        this.unit = unit;
        this.rate = rate;
        this.amount = amount;
    }

    public final double getAmount() {
        return this.amount;
    }

    public final String getName() {
        return this.name;
    }

    public final double getQuantity() {
        return this.quantity;
    }

    public final double getRate() {
        return this.rate;
    }

    public final String getUnit() {
        return this.unit;
    }
}
