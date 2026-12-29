package com.unnatimarble.inventory;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import java.security.MessageDigest;
import java.security.SecureRandom;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;

/* JADX INFO: compiled from: QuickLogin.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u0000  2\u00020\u0001:\u0001 B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nJ\u0006\u0010\u0016\u001a\u00020\u0014J\u000e\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\nJ\u000e\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u001b\u001a\u00020\nJ\u0006\u0010\u001c\u001a\u00020\u0014J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001b\u001a\u00020\nJ\u0006\u0010\u001f\u001a\u00020\u0014R\u0016\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\r\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u000f\u001a\u00020\u00108F¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0012¨\u0006!"}, d2 = {"Lcom/unnatimarble/inventory/QuickLogin;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", QuickLogin.KEY_METHOD, "", "getMethod", "()Ljava/lang/String;", QuickLogin.KEY_ROLE, "getRole", "setupOffered", "", "getSetupOffered", "()Z", "saveRole", "", "value", "markSetupOffered", "verifyAdminCode", "Lcom/unnatimarble/inventory/AdminCodeCheck;", "code", "savePasscode", QuickLogin.METHOD_PASSCODE, "saveFingerprint", "verifyPasscode", "Lcom/unnatimarble/inventory/PasscodeCheck;", "clear", "Companion", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class QuickLogin {
    private static final String ADMIN_ACCESS_CODE = "749268";
    private static final String KEY_ADMIN_ATTEMPTS = "admin_code_failed_attempts";
    private static final String KEY_ATTEMPTS = "failed_attempts";
    private static final String KEY_HASH = "passcode_hash";
    private static final String KEY_METHOD = "method";
    private static final String KEY_ROLE = "role";
    private static final String KEY_SALT = "passcode_salt";
    private static final String KEY_SETUP_OFFERED = "setup_offered";
    private static final int MAX_ADMIN_ATTEMPTS = 6;
    private static final int MAX_ATTEMPTS = 5;
    public static final String METHOD_FINGERPRINT = "fingerprint";
    public static final String METHOD_PASSCODE = "passcode";
    private static final String PREFS = "quick_login";
    public static final String ROLE_ADMIN = "admin";
    public static final String ROLE_STAFF = "staff";
    private final SharedPreferences prefs;

    public QuickLogin(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.prefs = context.getApplicationContext().getSharedPreferences(PREFS, 0);
    }

    public final String getMethod() {
        String string = this.prefs.getString(KEY_METHOD, "");
        return string == null ? "" : string;
    }

    public final String getRole() {
        String string = this.prefs.getString(KEY_ROLE, "");
        return string == null ? "" : string;
    }

    public final boolean getSetupOffered() {
        return this.prefs.getBoolean(KEY_SETUP_OFFERED, false);
    }

    public final void saveRole(String value) {
        Intrinsics.checkNotNullParameter(value, "value");
        if (Intrinsics.areEqual(value, ROLE_ADMIN) || Intrinsics.areEqual(value, ROLE_STAFF)) {
            this.prefs.edit().putString(KEY_ROLE, value).apply();
        }
    }

    public final void markSetupOffered() {
        this.prefs.edit().putBoolean(KEY_SETUP_OFFERED, true).apply();
    }

    public final AdminCodeCheck verifyAdminCode(String code) {
        Intrinsics.checkNotNullParameter(code, "code");
        int attempts = this.prefs.getInt(KEY_ADMIN_ATTEMPTS, 0);
        if (attempts >= MAX_ADMIN_ATTEMPTS) {
            return new AdminCodeCheck(false, true, 0);
        }
        byte[] provided = code.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(provided, "getBytes(...)");
        byte[] expected = ADMIN_ACCESS_CODE.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(expected, "getBytes(...)");
        boolean matches = MessageDigest.isEqual(provided, expected);
        ArraysKt.fill$default(provided, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
        ArraysKt.fill$default(expected, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
        SharedPreferences sharedPreferences = this.prefs;
        if (matches) {
            sharedPreferences.edit().putInt(KEY_ADMIN_ATTEMPTS, 0).apply();
            return new AdminCodeCheck(true, false, 0, MAX_ADMIN_ATTEMPTS, null);
        }
        int failedAttempts = attempts + 1;
        sharedPreferences.edit().putInt(KEY_ADMIN_ATTEMPTS, failedAttempts).apply();
        return new AdminCodeCheck(false, failedAttempts >= MAX_ADMIN_ATTEMPTS, RangesKt.coerceAtLeast(6 - failedAttempts, 0));
    }

    public final boolean savePasscode(String passcode) {
        Intrinsics.checkNotNullParameter(passcode, "passcode");
        if (!new Regex("\\d{6}").matches(passcode)) {
            return false;
        }
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        byte[] hash = PasswordProof.deriveLocalPasscode$default(PasswordProof.INSTANCE, passcode, salt, 0, 4, null);
        String saltText = Base64.encodeToString(salt, 2);
        String hashText = Base64.encodeToString(hash, 2);
        ArraysKt.fill$default(hash, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
        this.prefs.edit().putString(KEY_METHOD, METHOD_PASSCODE).putString(KEY_SALT, saltText).putString(KEY_HASH, hashText).putInt(KEY_ATTEMPTS, 0).putBoolean(KEY_SETUP_OFFERED, true).apply();
        return true;
    }

    public final void saveFingerprint() {
        this.prefs.edit().putString(KEY_METHOD, METHOD_FINGERPRINT).remove(KEY_SALT).remove(KEY_HASH).putInt(KEY_ATTEMPTS, 0).putBoolean(KEY_SETUP_OFFERED, true).apply();
    }

    public final PasscodeCheck verifyPasscode(String passcode) {
        Object objM8constructorimpl;
        Object objM8constructorimpl2;
        Intrinsics.checkNotNullParameter(passcode, "passcode");
        if (Intrinsics.areEqual(getMethod(), METHOD_PASSCODE)) {
            if (new Regex("\\d{6}").matches(passcode)) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM8constructorimpl = Result.m8constructorimpl(Base64.decode(this.prefs.getString(KEY_SALT, null), 2));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m14isFailureimpl(objM8constructorimpl)) {
                    objM8constructorimpl = null;
                }
                byte[] salt = (byte[]) objM8constructorimpl;
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM8constructorimpl2 = Result.m8constructorimpl(Base64.decode(this.prefs.getString(KEY_HASH, null), 2));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM8constructorimpl2 = Result.m8constructorimpl(ResultKt.createFailure(th2));
                }
                byte[] expected = (byte[]) (Result.m14isFailureimpl(objM8constructorimpl2) ? null : objM8constructorimpl2);
                if (salt != null && expected != null) {
                    byte[] actual = PasswordProof.deriveLocalPasscode$default(PasswordProof.INSTANCE, passcode, salt, 0, 4, null);
                    boolean matches = MessageDigest.isEqual(expected, actual);
                    ArraysKt.fill$default(actual, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
                    ArraysKt.fill$default(expected, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
                    ArraysKt.fill$default(salt, (byte) 0, 0, 0, MAX_ADMIN_ATTEMPTS, (Object) null);
                    SharedPreferences sharedPreferences = this.prefs;
                    if (!matches) {
                        int attempts = sharedPreferences.getInt(KEY_ATTEMPTS, 0) + 1;
                        if (attempts >= MAX_ATTEMPTS) {
                            clear();
                            return new PasscodeCheck(false, true, 0);
                        }
                        this.prefs.edit().putInt(KEY_ATTEMPTS, attempts).apply();
                        return new PasscodeCheck(false, false, 5 - attempts, 2, null);
                    }
                    sharedPreferences.edit().putInt(KEY_ATTEMPTS, 0).apply();
                    return new PasscodeCheck(true, false, 0, MAX_ADMIN_ATTEMPTS, null);
                }
                clear();
                return new PasscodeCheck(false, true, 0);
            }
        }
        return new PasscodeCheck(false, false, 5 - this.prefs.getInt(KEY_ATTEMPTS, 0), 2, null);
    }

    public final void clear() {
        this.prefs.edit().clear().apply();
    }
}
