package com.unnatimarble.inventory;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001e"}, d2 = {"Lcom/unnatimarble/inventory/SalesOrderNotificationDetails;", "", "orderId", "", "branchId", "orderNumber", "customerName", "total", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V", "getOrderId", "()Ljava/lang/String;", "getBranchId", "getOrderNumber", "getCustomerName", "getTotal", "()D", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class SalesOrderNotificationDetails {
    private final String branchId;
    private final String customerName;
    private final String orderId;
    private final String orderNumber;
    private final double total;

    public static /* synthetic */ SalesOrderNotificationDetails copy$default(SalesOrderNotificationDetails salesOrderNotificationDetails, String str, String str2, String str3, String str4, double d, int i, Object obj) {
        if ((i & 1) != 0) {
            str = salesOrderNotificationDetails.orderId;
        }
        if ((i & 2) != 0) {
            str2 = salesOrderNotificationDetails.branchId;
        }
        if ((i & 4) != 0) {
            str3 = salesOrderNotificationDetails.orderNumber;
        }
        if ((i & 8) != 0) {
            str4 = salesOrderNotificationDetails.customerName;
        }
        if ((i & 16) != 0) {
            d = salesOrderNotificationDetails.total;
        }
        double d2 = d;
        return salesOrderNotificationDetails.copy(str, str2, str3, str4, d2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getOrderId() {
        return this.orderId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getBranchId() {
        return this.branchId;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getOrderNumber() {
        return this.orderNumber;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getCustomerName() {
        return this.customerName;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final double getTotal() {
        return this.total;
    }

    public final SalesOrderNotificationDetails copy(String orderId, String branchId, String orderNumber, String customerName, double total) {
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(orderNumber, "orderNumber");
        Intrinsics.checkNotNullParameter(customerName, "customerName");
        return new SalesOrderNotificationDetails(orderId, branchId, orderNumber, customerName, total);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SalesOrderNotificationDetails)) {
            return false;
        }
        SalesOrderNotificationDetails salesOrderNotificationDetails = (SalesOrderNotificationDetails) other;
        return Intrinsics.areEqual(this.orderId, salesOrderNotificationDetails.orderId) && Intrinsics.areEqual(this.branchId, salesOrderNotificationDetails.branchId) && Intrinsics.areEqual(this.orderNumber, salesOrderNotificationDetails.orderNumber) && Intrinsics.areEqual(this.customerName, salesOrderNotificationDetails.customerName) && Double.compare(this.total, salesOrderNotificationDetails.total) == 0;
    }

    public int hashCode() {
        return (((((((this.orderId.hashCode() * 31) + this.branchId.hashCode()) * 31) + this.orderNumber.hashCode()) * 31) + this.customerName.hashCode()) * 31) + Double.hashCode(this.total);
    }

    public String toString() {
        return "SalesOrderNotificationDetails(orderId=" + this.orderId + ", branchId=" + this.branchId + ", orderNumber=" + this.orderNumber + ", customerName=" + this.customerName + ", total=" + this.total + ")";
    }

    public SalesOrderNotificationDetails(String orderId, String branchId, String orderNumber, String customerName, double total) {
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(orderNumber, "orderNumber");
        Intrinsics.checkNotNullParameter(customerName, "customerName");
        this.orderId = orderId;
        this.branchId = branchId;
        this.orderNumber = orderNumber;
        this.customerName = customerName;
        this.total = total;
    }

    public final String getOrderId() {
        return this.orderId;
    }

    public final String getBranchId() {
        return this.branchId;
    }

    public final String getOrderNumber() {
        return this.orderNumber;
    }

    public final String getCustomerName() {
        return this.customerName;
    }

    public final double getTotal() {
        return this.total;
    }
}
