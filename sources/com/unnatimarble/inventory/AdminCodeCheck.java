package com.unnatimarble.inventory;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: QuickLogin.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u000f\n\u0002\u0010\u000e\n\u0000\b\u0080\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/unnatimarble/inventory/AdminCodeCheck;", "", "accepted", "", "lockedOut", "attemptsLeft", "", "<init>", "(ZZI)V", "getAccepted", "()Z", "getLockedOut", "getAttemptsLeft", "()I", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class AdminCodeCheck {
    private final boolean accepted;
    private final int attemptsLeft;
    private final boolean lockedOut;

    public static /* synthetic */ AdminCodeCheck copy$default(AdminCodeCheck adminCodeCheck, boolean z, boolean z2, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            z = adminCodeCheck.accepted;
        }
        if ((i2 & 2) != 0) {
            z2 = adminCodeCheck.lockedOut;
        }
        if ((i2 & 4) != 0) {
            i = adminCodeCheck.attemptsLeft;
        }
        return adminCodeCheck.copy(z, z2, i);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getAccepted() {
        return this.accepted;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getLockedOut() {
        return this.lockedOut;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getAttemptsLeft() {
        return this.attemptsLeft;
    }

    public final AdminCodeCheck copy(boolean accepted, boolean lockedOut, int attemptsLeft) {
        return new AdminCodeCheck(accepted, lockedOut, attemptsLeft);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AdminCodeCheck)) {
            return false;
        }
        AdminCodeCheck adminCodeCheck = (AdminCodeCheck) other;
        return this.accepted == adminCodeCheck.accepted && this.lockedOut == adminCodeCheck.lockedOut && this.attemptsLeft == adminCodeCheck.attemptsLeft;
    }

    public int hashCode() {
        return (((Boolean.hashCode(this.accepted) * 31) + Boolean.hashCode(this.lockedOut)) * 31) + Integer.hashCode(this.attemptsLeft);
    }

    public String toString() {
        return "AdminCodeCheck(accepted=" + this.accepted + ", lockedOut=" + this.lockedOut + ", attemptsLeft=" + this.attemptsLeft + ")";
    }

    public AdminCodeCheck(boolean accepted, boolean lockedOut, int attemptsLeft) {
        this.accepted = accepted;
        this.lockedOut = lockedOut;
        this.attemptsLeft = attemptsLeft;
    }

    public /* synthetic */ AdminCodeCheck(boolean z, boolean z2, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(z, (i2 & 2) != 0 ? false : z2, (i2 & 4) != 0 ? 6 : i);
    }

    public final boolean getAccepted() {
        return this.accepted;
    }

    public final boolean getLockedOut() {
        return this.lockedOut;
    }

    public final int getAttemptsLeft() {
        return this.attemptsLeft;
    }
}
