package com.unnatimarble.inventory;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0007HÆ\u0003J1\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001a"}, d2 = {"Lcom/unnatimarble/inventory/BillTheme;", "", "accent", "", "soft", "ink", "style", "", "<init>", "(IIILjava/lang/String;)V", "getAccent", "()I", "getSoft", "getInk", "getStyle", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BillTheme {
    private final int accent;
    private final int ink;
    private final int soft;
    private final String style;

    public static /* synthetic */ BillTheme copy$default(BillTheme billTheme, int i, int i2, int i3, String str, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            i = billTheme.accent;
        }
        if ((i4 & 2) != 0) {
            i2 = billTheme.soft;
        }
        if ((i4 & 4) != 0) {
            i3 = billTheme.ink;
        }
        if ((i4 & 8) != 0) {
            str = billTheme.style;
        }
        return billTheme.copy(i, i2, i3, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getAccent() {
        return this.accent;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getSoft() {
        return this.soft;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getInk() {
        return this.ink;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getStyle() {
        return this.style;
    }

    public final BillTheme copy(int accent, int soft, int ink, String style) {
        Intrinsics.checkNotNullParameter(style, "style");
        return new BillTheme(accent, soft, ink, style);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BillTheme)) {
            return false;
        }
        BillTheme billTheme = (BillTheme) other;
        return this.accent == billTheme.accent && this.soft == billTheme.soft && this.ink == billTheme.ink && Intrinsics.areEqual(this.style, billTheme.style);
    }

    public int hashCode() {
        return (((((Integer.hashCode(this.accent) * 31) + Integer.hashCode(this.soft)) * 31) + Integer.hashCode(this.ink)) * 31) + this.style.hashCode();
    }

    public String toString() {
        return "BillTheme(accent=" + this.accent + ", soft=" + this.soft + ", ink=" + this.ink + ", style=" + this.style + ")";
    }

    public BillTheme(int accent, int soft, int ink, String style) {
        Intrinsics.checkNotNullParameter(style, "style");
        this.accent = accent;
        this.soft = soft;
        this.ink = ink;
        this.style = style;
    }

    public final int getAccent() {
        return this.accent;
    }

    public final int getSoft() {
        return this.soft;
    }

    public final int getInk() {
        return this.ink;
    }

    public final String getStyle() {
        return this.style;
    }
}
