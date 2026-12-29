package com.unnatimarble.inventory;

import android.util.Base64;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Locale;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PasswordProof.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0012\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\b\bÀ\u0002\u0018\u00002\u00020\u0001:\u0001 B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\u0007J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0005J \u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u0005J\u001e\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0007J\u000e\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\rJ\u000e\u0010\u0017\u001a\u00020\r2\u0006\u0010\b\u001a\u00020\u0007J\u0016\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\rJ \u0010\u001c\u001a\u00020\r2\u0006\u0010\u000b\u001a\u00020\r2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0018\u0010\u001d\u001a\u00020\r2\u0006\u0010\u001e\u001a\u00020\r2\u0006\u0010\u001f\u001a\u00020\rH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Lcom/unnatimarble/inventory/PasswordProof;", "", "<init>", "()V", "ITERATIONS", "", "normalizeIdentifier", "", "value", "deriveKeys", "Lcom/unnatimarble/inventory/PasswordProof$Keys;", "password", "salt", "", "iterations", "deriveLocalPasscode", QuickLogin.METHOD_PASSCODE, "proof", "keys", "challengeId", "nonce", "base64Url", "bytes", "decodeBase64Url", "constantTimeEquals", "", "left", "right", "pbkdf2Sha256", "hmac", "key", "message", "Keys", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PasswordProof {
    public static final PasswordProof INSTANCE = new PasswordProof();
    public static final int ITERATIONS = 600000;

    private PasswordProof() {
    }

    /* JADX INFO: compiled from: PasswordProof.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0017"}, d2 = {"Lcom/unnatimarble/inventory/PasswordProof$Keys;", "", "clientKey", "", "storedKey", "serverKey", "<init>", "([B[B[B)V", "getClientKey", "()[B", "getStoredKey", "getServerKey", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Keys {
        private final byte[] clientKey;
        private final byte[] serverKey;
        private final byte[] storedKey;

        public static /* synthetic */ Keys copy$default(Keys keys, byte[] bArr, byte[] bArr2, byte[] bArr3, int i, Object obj) {
            if ((i & 1) != 0) {
                bArr = keys.clientKey;
            }
            if ((i & 2) != 0) {
                bArr2 = keys.storedKey;
            }
            if ((i & 4) != 0) {
                bArr3 = keys.serverKey;
            }
            return keys.copy(bArr, bArr2, bArr3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final byte[] getClientKey() {
            return this.clientKey;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final byte[] getStoredKey() {
            return this.storedKey;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final byte[] getServerKey() {
            return this.serverKey;
        }

        public final Keys copy(byte[] clientKey, byte[] storedKey, byte[] serverKey) {
            Intrinsics.checkNotNullParameter(clientKey, "clientKey");
            Intrinsics.checkNotNullParameter(storedKey, "storedKey");
            Intrinsics.checkNotNullParameter(serverKey, "serverKey");
            return new Keys(clientKey, storedKey, serverKey);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Keys)) {
                return false;
            }
            Keys keys = (Keys) other;
            return Intrinsics.areEqual(this.clientKey, keys.clientKey) && Intrinsics.areEqual(this.storedKey, keys.storedKey) && Intrinsics.areEqual(this.serverKey, keys.serverKey);
        }

        public int hashCode() {
            return (((Arrays.hashCode(this.clientKey) * 31) + Arrays.hashCode(this.storedKey)) * 31) + Arrays.hashCode(this.serverKey);
        }

        public String toString() {
            return "Keys(clientKey=" + Arrays.toString(this.clientKey) + ", storedKey=" + Arrays.toString(this.storedKey) + ", serverKey=" + Arrays.toString(this.serverKey) + ")";
        }

        public Keys(byte[] clientKey, byte[] storedKey, byte[] serverKey) {
            Intrinsics.checkNotNullParameter(clientKey, "clientKey");
            Intrinsics.checkNotNullParameter(storedKey, "storedKey");
            Intrinsics.checkNotNullParameter(serverKey, "serverKey");
            this.clientKey = clientKey;
            this.storedKey = storedKey;
            this.serverKey = serverKey;
        }

        public final byte[] getClientKey() {
            return this.clientKey;
        }

        public final byte[] getServerKey() {
            return this.serverKey;
        }

        public final byte[] getStoredKey() {
            return this.storedKey;
        }
    }

    public final String normalizeIdentifier(String value) throws IOException {
        Intrinsics.checkNotNullParameter(value, "value");
        String input = StringsKt.trim((CharSequence) value).toString();
        int length = input.length();
        if (!(5 <= length && length < 255)) {
            return null;
        }
        if (new Regex("^[^\\s@]+@[^\\s@]+\\.[^\\s@]{2,}$").matches(input)) {
            String lowerCase = input.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            return lowerCase;
        }
        String phone = new Regex("[\\s().-]").replace(input, "");
        if (StringsKt.startsWith$default(phone, "00", false, 2, (Object) null)) {
            phone = "+" + StringsKt.drop(phone, 2);
        }
        if (!new Regex("^\\+?\\d{8,15}$").matches(phone)) {
            return null;
        }
        CharSequence charSequence = phone;
        Appendable sb = new StringBuilder();
        int length2 = charSequence.length();
        for (int i = 0; i < length2; i++) {
            char cCharAt = charSequence.charAt(i);
            if (Character.isDigit(cCharAt)) {
                sb.append(cCharAt);
            }
        }
        String string = ((StringBuilder) sb).toString();
        if (string.length() == 10) {
            return "+91" + string;
        }
        if (string.length() == 11 && StringsKt.startsWith$default(string, "0", false, 2, (Object) null)) {
            return "+91" + StringsKt.drop(string, 1);
        }
        if (string.length() == 12 && StringsKt.startsWith$default(string, "91", false, 2, (Object) null)) {
            return "+" + string;
        }
        if (!StringsKt.startsWith$default(phone, "+", false, 2, (Object) null)) {
            return null;
        }
        int length3 = string.length();
        if (8 <= length3 && length3 < 16) {
            return "+" + string;
        }
        return null;
    }

    public final Keys deriveKeys(String password, byte[] salt, int iterations) throws NoSuchAlgorithmException, InvalidKeyException {
        Intrinsics.checkNotNullParameter(password, "password");
        Intrinsics.checkNotNullParameter(salt, "salt");
        if (!(iterations == 600000)) {
            throw new IllegalArgumentException("The server returned an unsupported password setting.".toString());
        }
        Charset UTF_8 = StandardCharsets.UTF_8;
        Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
        byte[] passwordBytes = password.getBytes(UTF_8);
        Intrinsics.checkNotNullExpressionValue(passwordBytes, "getBytes(...)");
        int length = passwordBytes.length;
        if (!(8 <= length && length < 129)) {
            throw new IllegalArgumentException("Use a password with 8 to 128 bytes.".toString());
        }
        byte[] salted = pbkdf2Sha256(passwordBytes, salt, iterations);
        ArraysKt.fill$default(passwordBytes, (byte) 0, 0, 0, 6, (Object) null);
        Charset UTF_9 = StandardCharsets.UTF_8;
        Intrinsics.checkNotNullExpressionValue(UTF_9, "UTF_8");
        byte[] bytes = "Client Key".getBytes(UTF_9);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        byte[] clientKey = hmac(salted, bytes);
        Charset UTF_10 = StandardCharsets.UTF_8;
        Intrinsics.checkNotNullExpressionValue(UTF_10, "UTF_8");
        byte[] bytes2 = "Server Key".getBytes(UTF_10);
        Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
        byte[] serverKey = hmac(salted, bytes2);
        ArraysKt.fill$default(salted, (byte) 0, 0, 0, 6, (Object) null);
        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(clientKey);
        Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
        return new Keys(clientKey, bArrDigest, serverKey);
    }

    public static /* synthetic */ byte[] deriveLocalPasscode$default(PasswordProof passwordProof, String str, byte[] bArr, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = ITERATIONS;
        }
        return passwordProof.deriveLocalPasscode(str, bArr, i);
    }

    public final byte[] deriveLocalPasscode(String passcode, byte[] salt, int iterations) {
        Intrinsics.checkNotNullParameter(passcode, "passcode");
        Intrinsics.checkNotNullParameter(salt, "salt");
        if (!new Regex("\\d{6}").matches(passcode)) {
            throw new IllegalArgumentException("Use a 6-digit passcode.".toString());
        }
        Charset UTF_8 = StandardCharsets.UTF_8;
        Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
        byte[] passcodeBytes = passcode.getBytes(UTF_8);
        Intrinsics.checkNotNullExpressionValue(passcodeBytes, "getBytes(...)");
        try {
            return pbkdf2Sha256(passcodeBytes, salt, iterations);
        } finally {
            ArraysKt.fill$default(passcodeBytes, (byte) 0, 0, 0, 6, (Object) null);
        }
    }

    public final byte[] proof(Keys keys, String challengeId, String nonce) throws NoSuchAlgorithmException, InvalidKeyException {
        Intrinsics.checkNotNullParameter(keys, "keys");
        Intrinsics.checkNotNullParameter(challengeId, "challengeId");
        Intrinsics.checkNotNullParameter(nonce, "nonce");
        Charset UTF_8 = StandardCharsets.UTF_8;
        Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
        byte[] message = (challengeId + ":" + nonce).getBytes(UTF_8);
        Intrinsics.checkNotNullExpressionValue(message, "getBytes(...)");
        byte[] signature = hmac(keys.getStoredKey(), message);
        int length = keys.getClientKey().length;
        byte[] proof = new byte[length];
        for (int i = 0; i < length; i++) {
            proof[i] = (byte) (keys.getClientKey()[i] ^ signature[i]);
        }
        ArraysKt.fill$default(signature, (byte) 0, 0, 0, 6, (Object) null);
        return proof;
    }

    public final String base64Url(byte[] bytes) {
        Intrinsics.checkNotNullParameter(bytes, "bytes");
        String strEncodeToString = Base64.encodeToString(bytes, 11);
        Intrinsics.checkNotNullExpressionValue(strEncodeToString, "encodeToString(...)");
        return strEncodeToString;
    }

    public final byte[] decodeBase64Url(String value) {
        Intrinsics.checkNotNullParameter(value, "value");
        byte[] bArrDecode = Base64.decode(value, 10);
        Intrinsics.checkNotNullExpressionValue(bArrDecode, "decode(...)");
        return bArrDecode;
    }

    public final boolean constantTimeEquals(byte[] left, byte[] right) {
        Intrinsics.checkNotNullParameter(left, "left");
        Intrinsics.checkNotNullParameter(right, "right");
        return MessageDigest.isEqual(left, right);
    }

    private final byte[] pbkdf2Sha256(byte[] password, byte[] salt, int iterations) throws NoSuchAlgorithmException, InvalidKeyException {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(password, "HmacSHA256"));
        byte[] firstBlock = ByteBuffer.allocate(salt.length + 4).order(ByteOrder.BIG_ENDIAN).put(salt).putInt(1).array();
        byte[] u = mac.doFinal(firstBlock);
        Intrinsics.checkNotNull(u);
        byte[] result = Arrays.copyOf(u, u.length);
        Intrinsics.checkNotNullExpressionValue(result, "copyOf(...)");
        byte[] u2 = u;
        for (int iteration = 1; iteration < iterations; iteration++) {
            u2 = mac.doFinal(u2);
            int length = result.length;
            for (int index = 0; index < length; index++) {
                result[index] = (byte) (result[index] ^ u2[index]);
            }
        }
        Intrinsics.checkNotNull(u2);
        ArraysKt.fill$default(u2, (byte) 0, 0, 0, 6, (Object) null);
        Intrinsics.checkNotNull(firstBlock);
        ArraysKt.fill$default(firstBlock, (byte) 0, 0, 0, 6, (Object) null);
        return result;
    }

    private final byte[] hmac(byte[] key, byte[] message) throws NoSuchAlgorithmException, InvalidKeyException {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(key, "HmacSHA256"));
        byte[] bArrDoFinal = mac.doFinal(message);
        Intrinsics.checkNotNullExpressionValue(bArrDoFinal, "doFinal(...)");
        return bArrDoFinal;
    }
}
