package com.unnatimarble.inventory;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Icon;
import android.net.Uri;
import java.text.NumberFormat;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.IntCompanionObject;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SalesOrderNotifications.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\bÀ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fJ\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\fJ6\u0010\u000f\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0015J\u001e\u0010\u0016\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005J\u0018\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005H\u0002J\u0018\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/unnatimarble/inventory/SalesOrderNotifications;", "", "<init>", "()V", "CHANNEL_ID", "", "ACTION_APPROVE", "EXTRA_ORDER_ID", "EXTRA_BRANCH_ID", "createChannel", "", "context", "Landroid/content/Context;", "canNotify", "", "show", "orderId", "branchId", "orderNumber", "customerName", "total", "", "cancel", "notificationTag", "notificationId", "", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SalesOrderNotifications {
    public static final String ACTION_APPROVE = "com.unnatimarble.inventory.action.APPROVE_SALES_ORDER";
    public static final String CHANNEL_ID = "sales_order_approvals";
    public static final String EXTRA_BRANCH_ID = "com.unnatimarble.inventory.extra.SALES_ORDER_BRANCH_ID";
    public static final String EXTRA_ORDER_ID = "com.unnatimarble.inventory.extra.SALES_ORDER_ID";
    public static final SalesOrderNotifications INSTANCE = new SalesOrderNotifications();

    private SalesOrderNotifications() {
    }

    public final void createChannel(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        NotificationChannel channel = new NotificationChannel(CHANNEL_ID, "Sales order approvals", 4);
        channel.setDescription("Approve a sales order to create its invoice and update current stock.");
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(NotificationManager.class);
        if (notificationManager != null) {
            notificationManager.createNotificationChannel(channel);
        }
    }

    public final boolean canNotify(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(NotificationManager.class);
        return notificationManager != null && notificationManager.areNotificationsEnabled();
    }

    public final void show(Context context, String orderId, String branchId, String orderNumber, String customerName, double total) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(orderNumber, "orderNumber");
        Intrinsics.checkNotNullParameter(customerName, "customerName");
        NotificationManager manager = (NotificationManager) context.getSystemService(NotificationManager.class);
        if (manager == null) {
            return;
        }
        int id = notificationId(branchId, orderId);
        String str = orderNumber;
        if (StringsKt.isBlank(str)) {
            str = "Sales order";
        }
        String number = str;
        String str2 = customerName;
        if (StringsKt.isBlank(str2)) {
            str2 = "Customer not set";
        }
        String customer = str2;
        String amount = NumberFormat.getCurrencyInstance(new Locale("en", "IN")).format(total);
        Intent approveIntent = new Intent(context, (Class<?>) MainActivity.class);
        approveIntent.setAction(ACTION_APPROVE);
        approveIntent.setData(Uri.parse("unnati://sales-order/approve/" + Uri.encode(branchId) + "/" + Uri.encode(orderId)));
        approveIntent.putExtra(EXTRA_ORDER_ID, orderId);
        approveIntent.putExtra(EXTRA_BRANCH_ID, branchId);
        approveIntent.addFlags(603979776);
        PendingIntent approve = PendingIntent.getActivity(context, id, approveIntent, 201326592);
        Intent openIntent = new Intent(context, (Class<?>) MainActivity.class);
        openIntent.setData(Uri.parse("unnati://sales-order/open/" + Uri.encode(branchId) + "/" + Uri.encode(orderId)));
        openIntent.addFlags(603979776);
        PendingIntent open = PendingIntent.getActivity(context, id ^ 1073741824, openIntent, 201326592);
        Notification notification = new Notification.Builder(context, CHANNEL_ID).setSmallIcon(R.drawable.ic_launcher_monochrome).setContentTitle("Sales order " + number).setContentText(customer + " · " + amount).setStyle(new Notification.BigTextStyle().bigText(customer + " · " + amount + ". Approve to create an invoice and reduce current stock.")).setContentIntent(open).setAutoCancel(true).setCategory("status").setVisibility(0).setPriority(1).addAction(new Notification.Action.Builder((Icon) null, "Approve & invoice", approve).build()).build();
        Intrinsics.checkNotNullExpressionValue(notification, "build(...)");
        manager.notify(notificationTag(branchId, orderId), 0, notification);
    }

    public final void cancel(Context context, String branchId, String orderId) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(branchId, "branchId");
        Intrinsics.checkNotNullParameter(orderId, "orderId");
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(NotificationManager.class);
        if (notificationManager != null) {
            notificationManager.cancel(notificationTag(branchId, orderId), 0);
        }
    }

    private final String notificationTag(String branchId, String orderId) {
        return "sales-order-" + branchId + "-" + orderId;
    }

    private final int notificationId(String branchId, String orderId) {
        return ((branchId.hashCode() * 31) + orderId.hashCode()) & IntCompanionObject.MAX_VALUE;
    }
}
