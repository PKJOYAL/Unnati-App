package com.unnatimarble.inventory.backend;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import com.unnatimarble.inventory.R;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.io.CloseableKt;
import kotlin.io.ConstantsKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

/* JADX INFO: compiled from: Backend.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000 12\u00020\u0001:\u0005-./01B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\"\u0010\u0018\u001a\u00020\u00192\u001a\b\u0002\u0010\u001a\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00190\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ \u0010\u001d\u001a\u00020\u00192\u0018\u0010\u001a\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00190\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ\u000e\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000bJ\u001a\u0010 \u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000b2\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\u0001J\u001a\u0010\"\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000b2\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\u0001J\u000e\u0010#\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020\u000bJ6\u0010$\u001a\u00020\u00012\u0006\u0010%\u001a\u00020\u000b2\u0006\u0010\u001f\u001a\u00020\u000b2\b\u0010!\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010&\u001a\u00020\u000f2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u000bJ4\u0010(\u001a\u00020\u0019\"\u0004\b\u0000\u0010)2\f\u0010*\u001a\b\u0012\u0004\u0012\u0002H)0+2\u0018\u0010\u001a\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u0002H)0\u001c\u0012\u0004\u0012\u00020\u00190\u001bJ\b\u0010,\u001a\u00020\u0019H\u0002R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\b\u001a\n \u0007*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u0010R\u0011\u0010\u0011\u001a\u00020\u000f8F¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0010R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u00138F¢\u0006\u0006\u001a\u0004\b\u0014\u0010\u0015R\u0016\u0010\u0016\u001a\u0004\u0018\u00010\u000b8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\r¨\u0006\u0006"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "app", "kotlin.jvm.PlatformType", "prefs", "Landroid/content/SharedPreferences;", "baseUrl", "", "getBaseUrl", "()Ljava/lang/String;", "isOnline", "", "()Z", "isSignedIn", Backend.KEY_USER, "Lcom/unnatimarble/inventory/backend/Backend$User;", "getUser", "()Lcom/unnatimarble/inventory/backend/Backend$User;", Backend.KEY_TOKEN, "getToken", "signOut", "", "done", "Lkotlin/Function1;", "Lkotlin/Result;", "deleteAccount", "get", "path", "post", "body", "patch", "delete", "send", "method", "auth", "tokenOverride", "run", "T", "work", "Lkotlin/Function0;", "clearSession", "User", "NotOnline", "SignInRequired", "ServerError", "Companion"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class Backend {
    private static final String KEY_EXPIRES = "expires_at";
    private static final String KEY_TOKEN = "token";
    private static final String KEY_USER = "user";
    private static final String PREFS = "backend_session";
    private static volatile Backend instance;
    private final Context app;
    private final String baseUrl;
    private final SharedPreferences prefs;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final ExecutorService worker = Executors.newCachedThreadPool();

    public /* synthetic */ Backend(Context context, DefaultConstructorMarker defaultConstructorMarker) {
        this(context);
    }

    private Backend(Context context) {
        this.app = context.getApplicationContext();
        this.prefs = this.app.getSharedPreferences(PREFS, 0);
        String string = this.app.getString(R.string.appmama_backend_url);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        this.baseUrl = StringsKt.trimEnd(StringsKt.trim((CharSequence) string).toString(), '/');
    }

    public final String getBaseUrl() {
        return this.baseUrl;
    }

    public final boolean isOnline() {
        return this.baseUrl.length() > 0;
    }

    public final boolean isSignedIn() {
        return getToken() != null;
    }

    public final User getUser() {
        Object objM8constructorimpl;
        String string = this.prefs.getString(KEY_USER, null);
        if (string == null) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Backend backend = this;
            objM8constructorimpl = Result.m8constructorimpl(User.INSTANCE.from(new JSONObject(string)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM8constructorimpl = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
        return (User) (Result.m14isFailureimpl(objM8constructorimpl) ? null : objM8constructorimpl);
    }

    private final String getToken() {
        String string = this.prefs.getString(KEY_TOKEN, null);
        if (string == null) {
            return null;
        }
        if (this.prefs.getLong(KEY_EXPIRES, 0L) > System.currentTimeMillis()) {
            return string;
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void signOut$default(Backend backend, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            function1 = new Function1() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return Unit.INSTANCE;
                }
            };
        }
        backend.signOut(function1);
    }

    public final void signOut(final Function1<? super Result<Unit>, Unit> done) {
        Intrinsics.checkNotNullParameter(done, "done");
        final String t = getToken();
        clearSession();
        if (t == null) {
            main.post(new Runnable() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    Backend.signOut$lambda$4(done);
                }
            });
        } else {
            run(new Function0() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Backend.signOut$lambda$6(this.f$0, t);
                }
            }, done);
        }
    }

    static final void signOut$lambda$4(Function1 $done) {
        Result.Companion companion = Result.INSTANCE;
        $done.invoke(Result.m7boximpl(Result.m8constructorimpl(Unit.INSTANCE)));
    }

    static final Unit signOut$lambda$6(Backend this$0, String $t) {
        Throwable th;
        try {
            Result.Companion companion = Result.INSTANCE;
            try {
                Result.m8constructorimpl(send$default(this$0, "POST", "/auth/logout", null, false, $t, 8, null));
            } catch (Throwable th2) {
                th = th2;
                Result.Companion companion2 = Result.INSTANCE;
                Result.m8constructorimpl(ResultKt.createFailure(th));
            }
        } catch (Throwable th3) {
            th = th3;
        }
        return Unit.INSTANCE;
    }

    static final Unit deleteAccount$lambda$7(Backend this$0) {
        send$default(this$0, "DELETE", "/api/me", null, false, null, 24, null);
        this$0.clearSession();
        return Unit.INSTANCE;
    }

    public final void deleteAccount(Function1<? super Result<Unit>, Unit> done) {
        Intrinsics.checkNotNullParameter(done, "done");
        run(new Function0() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Backend.deleteAccount$lambda$7(this.f$0);
            }
        }, done);
    }

    public final Object get(String path) {
        Intrinsics.checkNotNullParameter(path, "path");
        return send$default(this, "GET", path, null, false, null, 24, null);
    }

    public static /* synthetic */ Object post$default(Backend backend, String str, Object obj, int i, Object obj2) {
        if ((i & 2) != 0) {
            obj = null;
        }
        return backend.post(str, obj);
    }

    public final Object post(String path, Object body) {
        Intrinsics.checkNotNullParameter(path, "path");
        return send$default(this, "POST", path, body, false, null, 24, null);
    }

    public static /* synthetic */ Object patch$default(Backend backend, String str, Object obj, int i, Object obj2) {
        if ((i & 2) != 0) {
            obj = null;
        }
        return backend.patch(str, obj);
    }

    public final Object patch(String path, Object body) {
        Intrinsics.checkNotNullParameter(path, "path");
        return send$default(this, "PATCH", path, body, false, null, 24, null);
    }

    public final Object delete(String path) {
        Intrinsics.checkNotNullParameter(path, "path");
        return send$default(this, "DELETE", path, null, false, null, 24, null);
    }

    public static /* synthetic */ Object send$default(Backend backend, String str, String str2, Object obj, boolean z, String str3, int i, Object obj2) {
        if ((i & 8) != 0) {
            z = true;
        }
        boolean z2 = z;
        if ((i & 16) != 0) {
            str3 = null;
        }
        return backend.send(str, str2, obj, z2, str3);
    }

    public final Object send(String method, String path, Object body, boolean auth, String tokenOverride) throws IOException {
        String token;
        String text;
        Object parsed;
        Intrinsics.checkNotNullParameter(method, "method");
        Intrinsics.checkNotNullParameter(path, "path");
        if (!isOnline()) {
            throw new NotOnline();
        }
        if (tokenOverride != null) {
            token = tokenOverride;
        } else if (auth) {
            token = getToken();
            if (token == null) {
                throw new SignInRequired();
            }
        } else {
            token = null;
        }
        String bearer = token;
        URLConnection uRLConnectionOpenConnection = new URL(this.baseUrl + path).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setRequestMethod(method);
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setRequestProperty("Accept", "application/json");
        if (bearer != null) {
            httpURLConnection.setRequestProperty("Authorization", "Bearer " + bearer);
        }
        boolean z = true;
        if (body != null) {
            try {
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setRequestProperty("Content-Type", "application/json");
                OutputStream outputStream = httpURLConnection.getOutputStream();
                try {
                    byte[] bytes = body.toString().getBytes(Charsets.UTF_8);
                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                    outputStream.write(bytes);
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(outputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(outputStream, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                httpURLConnection.disconnect();
                throw th3;
            }
        }
        int status = httpURLConnection.getResponseCode();
        InputStream inputStream = status < 400 ? httpURLConnection.getInputStream() : httpURLConnection.getErrorStream();
        if (inputStream != null) {
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, ConstantsKt.DEFAULT_BUFFER_SIZE);
            try {
                text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    CloseableKt.closeFinally(bufferedReader, th4);
                    throw th5;
                }
            }
        } else {
            text = null;
        }
        String error = "";
        if (text == null) {
            text = "";
        }
        if (StringsKt.isBlank(text)) {
            parsed = new JSONObject();
        } else {
            try {
                Result.Companion companion = Result.INSTANCE;
                Backend backend = this;
                parsed = Result.m8constructorimpl(new JSONTokener(text).nextValue());
            } catch (Throwable th6) {
                Result.Companion companion2 = Result.INSTANCE;
                parsed = Result.m8constructorimpl(ResultKt.createFailure(th6));
            }
            if (Result.m11exceptionOrNullimpl(parsed) != null) {
                parsed = new JSONObject();
            }
        }
        if (status == 401 && bearer != null && tokenOverride == null) {
            clearSession();
            throw new SignInRequired();
        }
        if (status < 400) {
            Intrinsics.checkNotNull(parsed);
            httpURLConnection.disconnect();
            return parsed;
        }
        JSONObject jSONObject = parsed instanceof JSONObject ? (JSONObject) parsed : null;
        String strOptString = jSONObject != null ? jSONObject.optString("error") : null;
        if (strOptString != null) {
            error = strOptString;
        }
        String str = error;
        if (str.length() != 0) {
            z = false;
        }
        if (z) {
            str = "The server answered " + status;
        }
        throw new ServerError(status, str);
    }

    public final <T> void run(final Function0<? extends T> work, final Function1<? super Result<? extends T>, Unit> done) {
        Intrinsics.checkNotNullParameter(work, "work");
        Intrinsics.checkNotNullParameter(done, "done");
        worker.execute(new Runnable() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                Backend.run$lambda$15(work, done);
            }
        });
    }

    static final void run$lambda$15(Function0 $work, final Function1 $done) {
        final Object result;
        try {
            Result.Companion companion = Result.INSTANCE;
            result = Result.m8constructorimpl($work.invoke());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            result = Result.m8constructorimpl(ResultKt.createFailure(th));
        }
        main.post(new Runnable() { // from class: com.unnatimarble.inventory.backend.Backend$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                $done.invoke(Result.m7boximpl(result));
            }
        });
    }

    private final void clearSession() {
        this.prefs.edit().remove(KEY_TOKEN).remove(KEY_EXPIRES).remove(KEY_USER).apply();
    }

    /* JADX INFO: compiled from: Backend.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\b\u0086\b\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0005HÆ\u0003J7\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\r¨\u0006\u001c"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$User;", "", "id", "", "email", "", "name", "picture", "<init>", "(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()J", "getEmail", "()Ljava/lang/String;", "getName", "getPicture", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "Companion", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class User {

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);
        private final String email;
        private final long id;
        private final String name;
        private final String picture;

        public static /* synthetic */ User copy$default(User user, long j, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                j = user.id;
            }
            long j2 = j;
            if ((i & 2) != 0) {
                str = user.email;
            }
            String str4 = str;
            if ((i & 4) != 0) {
                str2 = user.name;
            }
            String str5 = str2;
            if ((i & 8) != 0) {
                str3 = user.picture;
            }
            return user.copy(j2, str4, str5, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getEmail() {
            return this.email;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPicture() {
            return this.picture;
        }

        public final User copy(long id, String email, String name, String picture) {
            return new User(id, email, name, picture);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof User)) {
                return false;
            }
            User user = (User) other;
            return this.id == user.id && Intrinsics.areEqual(this.email, user.email) && Intrinsics.areEqual(this.name, user.name) && Intrinsics.areEqual(this.picture, user.picture);
        }

        public int hashCode() {
            return (((((Long.hashCode(this.id) * 31) + (this.email == null ? 0 : this.email.hashCode())) * 31) + (this.name == null ? 0 : this.name.hashCode())) * 31) + (this.picture != null ? this.picture.hashCode() : 0);
        }

        public String toString() {
            return "User(id=" + this.id + ", email=" + this.email + ", name=" + this.name + ", picture=" + this.picture + ")";
        }

        /* JADX INFO: compiled from: Backend.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007¨\u0006\b"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$User$Companion;", "", "<init>", "()V", "from", "Lcom/unnatimarble/inventory/backend/Backend$User;", "o", "Lorg/json/JSONObject;", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final User from(JSONObject o) throws JSONException {
                Intrinsics.checkNotNullParameter(o, "o");
                long j = o.getLong("id");
                String strOptString = o.optString("email");
                Intrinsics.checkNotNull(strOptString);
                if (!((strOptString.length() > 0) && !Intrinsics.areEqual(strOptString, "null"))) {
                    strOptString = null;
                }
                String strOptString2 = o.optString("name");
                Intrinsics.checkNotNull(strOptString2);
                String str = (strOptString2.length() > 0) && !Intrinsics.areEqual(strOptString2, "null") ? strOptString2 : null;
                String strOptString3 = o.optString("picture");
                Intrinsics.checkNotNull(strOptString3);
                return new User(j, strOptString, str, (strOptString3.length() > 0) && !Intrinsics.areEqual(strOptString3, "null") ? strOptString3 : null);
            }
        }

        public User(long id, String email, String name, String picture) {
            this.id = id;
            this.email = email;
            this.name = name;
            this.picture = picture;
        }

        public final String getEmail() {
            return this.email;
        }

        public final long getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final String getPicture() {
            return this.picture;
        }
    }

    /* JADX INFO: compiled from: Backend.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003¨\u0006\u0004"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$NotOnline;", "Ljava/io/IOException;", "<init>", "()V", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class NotOnline extends IOException {
        public NotOnline() {
            super("The app's server isn't online yet");
        }
    }

    /* JADX INFO: compiled from: Backend.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003¨\u0006\u0004"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$SignInRequired;", "Ljava/io/IOException;", "<init>", "()V", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class SignInRequired extends IOException {
        public SignInRequired() {
            super("Sign in to continue");
        }
    }

    /* JADX INFO: compiled from: Backend.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\f"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$ServerError;", "Ljava/io/IOException;", "status", "", "error", "", "<init>", "(ILjava/lang/String;)V", "getStatus", "()I", "getError", "()Ljava/lang/String;", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class ServerError extends IOException {
        private final String error;
        private final int status;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ServerError(int status, String error) {
            super(error);
            Intrinsics.checkNotNullParameter(error, "error");
            this.status = status;
            this.error = error;
        }

        public final String getError() {
            return this.error;
        }

        public final int getStatus() {
            return this.status;
        }
    }

    /* JADX INFO: compiled from: Backend.kt */
    @Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012J\u0010\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014*\u00020\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n \r*\u0004\u0018\u00010\f0\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/unnatimarble/inventory/backend/Backend$Companion;", "", "<init>", "()V", "PREFS", "", "KEY_TOKEN", "KEY_EXPIRES", "KEY_USER", "main", "Landroid/os/Handler;", "worker", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "instance", "Lcom/unnatimarble/inventory/backend/Backend;", "get", "context", "Landroid/content/Context;", "objects", "", "Lorg/json/JSONObject;", "Lorg/json/JSONArray;", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Backend get(Context context) {
            Backend backend;
            Intrinsics.checkNotNullParameter(context, "context");
            Backend backend2 = Backend.instance;
            if (backend2 != null) {
                return backend2;
            }
            synchronized (this) {
                backend = Backend.instance;
                if (backend == null) {
                    backend = new Backend(context, null);
                    Companion companion = Backend.INSTANCE;
                    Backend.instance = backend;
                }
            }
            return backend;
        }

        public final List<JSONObject> objects(JSONArray $this$objects) {
            Intrinsics.checkNotNullParameter($this$objects, "<this>");
            Iterable iterableUntil = RangesKt.until(0, $this$objects.length());
            Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
            Iterator<Integer> it = iterableUntil.iterator();
            while (it.hasNext()) {
                arrayList.add($this$objects.getJSONObject(((IntIterator) it).nextInt()));
            }
            return (List) arrayList;
        }
    }
}
