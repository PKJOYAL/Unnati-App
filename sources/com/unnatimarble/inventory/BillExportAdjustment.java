package com.unnatimarble.inventory;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00072\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0019"}, d2 = {"Lcom/unnatimarble/inventory/BillExportAdjustment;", "", "name", "", "amount", "", "discount", "", "<init>", "(Ljava/lang/String;DZ)V", "getName", "()Ljava/lang/String;", "getAmount", "()D", "getDiscount", "()Z", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BillExportAdjustment {
    private final double amount;
    private final boolean discount;
    private final String name;

    public static /* synthetic */ BillExportAdjustment copy$default(BillExportAdjustment billExportAdjustment, String str, double d, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = billExportAdjustment.name;
        }
        if ((i & 2) != 0) {
            d = billExportAdjustment.amount;
        }
        if ((i & 4) != 0) {
            z = billExportAdjustment.discount;
        }
        return billExportAdjustment.copy(str, d, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final double getAmount() {
        return this.amount;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getDiscount() {
        return this.discount;
    }

    public final BillExportAdjustment copy(String name, double amount, boolean discount) {
        Intrinsics.checkNotNullParameter(name, "name");
        return new BillExportAdjustment(name, amount, discount);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BillExportAdjustment)) {
            return false;
        }
        BillExportAdjustment billExportAdjustment = (BillExportAdjustment) other;
        return Intrinsics.areEqual(this.name, billExportAdjustment.name) && Double.compare(this.amount, billExportAdjustment.amount) == 0 && this.discount == billExportAdjustment.discount;
    }

    public int hashCode() {
        return (((this.name.hashCode() * 31) + Double.hashCode(this.amount)) * 31) + Boolean.hashCode(this.discount);
    }

    public String toString() {
        return "BillExportAdjustment(name=" + this.name + ", amount=" + this.amount + ", discount=" + this.discount + ")";
    }

    public BillExportAdjustment(String name, double amount, boolean discount) {
        Intrinsics.checkNotNullParameter(name, "name");
        this.name = name;
        this.amount = amount;
        this.discount = discount;
    }

    public final double getAmount() {
        return this.amount;
    }

    public final boolean getDiscount() {
        return this.discount;
    }

    public final String getName() {
        return this.name;
    }
}
