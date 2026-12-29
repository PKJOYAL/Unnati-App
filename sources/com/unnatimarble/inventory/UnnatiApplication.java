package com.unnatimarble.inventory;

import android.app.Activity;
import android.app.Application;
import android.app.PendingIntent;
import android.content.Intent;
import android.graphics.Bitmap;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.view.PixelCopy;
import android.view.View;
import android.view.Window;
import java.io.ByteArrayOutputStream;
import kotlin.ExceptionsKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: UnnatiApplication.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0006"}, d2 = {"Lcom/unnatimarble/inventory/UnnatiApplication;", "Landroid/app/Application;", "<init>", "()V", "onCreate", "", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UnnatiApplication extends Application {
    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        SalesOrderNotifications.INSTANCE.createChannel(this);
        final Thread.UncaughtExceptionHandler previousHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.unnatimarble.inventory.UnnatiApplication$$ExternalSyntheticLambda0
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                UnnatiApplication.onCreate$lambda$0(this.f$0, previousHandler, thread, th);
            }
        });
        UnnatiApplication app = this;
        boolean appMamaInstalled = false;
        try {
            getPackageManager().getPackageInfo("dev.appmama", 0);
            appMamaInstalled = true;
        } catch (Exception e) {
        }
        if (appMamaInstalled) {
            registerActivityLifecycleCallbacks(new AnonymousClass2(app));
        }
    }

    static final void onCreate$lambda$0(UnnatiApplication this$0, Thread.UncaughtExceptionHandler $previousHandler, Thread thread, Throwable error) {
        try {
            PendingIntent sender = PendingIntent.getBroadcast(this$0, 0, new Intent("dev.appmama.action.REPORT_CRASH").setPackage(this$0.getPackageName()), 67108864);
            Intent intentPutExtra = new Intent("dev.appmama.action.REPORT_CRASH").setPackage("dev.appmama").putExtra("dev.appmama.extra.PACKAGE", this$0.getPackageName()).putExtra("dev.appmama.extra.SENDER", sender);
            Intrinsics.checkNotNull(error);
            this$0.startActivity(intentPutExtra.putExtra("dev.appmama.extra.TRACE", StringsKt.take(ExceptionsKt.stackTraceToString(error), 20000)).addFlags(268435456));
        } catch (Throwable th) {
        }
        if ($previousHandler != null) {
            $previousHandler.uncaughtException(thread, error);
        } else {
            Process.killProcess(Process.myPid());
            System.exit(10);
            throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
        }
    }

    /* JADX INFO: renamed from: com.unnatimarble.inventory.UnnatiApplication$onCreate$2, reason: invalid class name */
    /* JADX INFO: compiled from: UnnatiApplication.kt */
    @Metadata(d1 = {"\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\f\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0002J\u001a\u0010\r\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u0011\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u0012\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0010\u0010\u0014\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016R\u0016\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"com/unnatimarble/inventory/UnnatiApplication$onCreate$2", "Landroid/app/Application$ActivityLifecycleCallbacks;", "sensors", "Landroid/hardware/SensorManager;", "kotlin.jvm.PlatformType", "listener", "Landroid/hardware/SensorEventListener;", "onActivityResumed", "", "activity", "Landroid/app/Activity;", "onActivityPaused", "sendScreenshot", "onActivityCreated", "savedInstanceState", "Landroid/os/Bundle;", "onActivityStarted", "onActivityStopped", "onActivitySaveInstanceState", "outState", "onActivityDestroyed", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass2 implements Application.ActivityLifecycleCallbacks {
        final /* synthetic */ Application $app;
        private SensorEventListener listener;
        private final SensorManager sensors;

        AnonymousClass2(Application $app) {
            this.$app = $app;
            this.sensors = (SensorManager) $app.getSystemService(SensorManager.class);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(final Activity activity) {
            Sensor accelerometer;
            Intrinsics.checkNotNullParameter(activity, "activity");
            SensorManager sensorManager = this.sensors;
            if (sensorManager != null && (accelerometer = sensorManager.getDefaultSensor(1)) != null) {
                final Ref.IntRef jolts = new Ref.IntRef();
                final Ref.LongRef firstJolt = new Ref.LongRef();
                final Ref.LongRef lastJolt = new Ref.LongRef();
                SensorEventListener sensorEventListener = new SensorEventListener() { // from class: com.unnatimarble.inventory.UnnatiApplication$onCreate$2$onActivityResumed$sensorListener$1
                    @Override // android.hardware.SensorEventListener
                    public void onSensorChanged(SensorEvent event) {
                        Intrinsics.checkNotNullParameter(event, "event");
                        float x = event.values[0];
                        float y = event.values[1];
                        float z = event.values[2];
                        if ((x * x) + (y * y) + (z * z) < 676.0f) {
                            return;
                        }
                        long now = SystemClock.elapsedRealtime();
                        if (now - lastJolt.element < 200) {
                            return;
                        }
                        if (now - firstJolt.element > 1500) {
                            jolts.element = 0;
                            firstJolt.element = now;
                        }
                        lastJolt.element = now;
                        jolts.element++;
                        if (jolts.element == 3) {
                            this.sendScreenshot(activity);
                        }
                    }

                    @Override // android.hardware.SensorEventListener
                    public void onAccuracyChanged(Sensor sensor, int accuracy) {
                    }
                };
                this.listener = sensorEventListener;
                this.sensors.registerListener(sensorEventListener, accelerometer, 2);
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            SensorManager sensorManager;
            Intrinsics.checkNotNullParameter(activity, "activity");
            SensorEventListener sensorEventListener = this.listener;
            if (sensorEventListener != null && (sensorManager = this.sensors) != null) {
                sensorManager.unregisterListener(sensorEventListener);
            }
            this.listener = null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void sendScreenshot(final Activity activity) {
            View view = activity.getWindow().getDecorView();
            Intrinsics.checkNotNullExpressionValue(view, "getDecorView(...)");
            if (view.getWidth() == 0 || view.getHeight() == 0) {
                return;
            }
            final Bitmap shot = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
            Intrinsics.checkNotNullExpressionValue(shot, "createBitmap(...)");
            Window window = activity.getWindow();
            final Application application = this.$app;
            PixelCopy.request(window, shot, new PixelCopy.OnPixelCopyFinishedListener() { // from class: com.unnatimarble.inventory.UnnatiApplication$onCreate$2$$ExternalSyntheticLambda0
                @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
                public final void onPixelCopyFinished(int i) {
                    UnnatiApplication.AnonymousClass2.sendScreenshot$lambda$2(shot, application, activity, i);
                }
            }, new Handler(Looper.getMainLooper()));
        }

        static final void sendScreenshot$lambda$2(Bitmap $shot, Application $app, Activity $activity, int result) {
            if (result != 0) {
                return;
            }
            float scale = Math.min(1.0f, 1080.0f / Math.max($shot.getWidth(), $shot.getHeight()));
            Bitmap small = Bitmap.createScaledBitmap($shot, RangesKt.coerceAtLeast((int) ($shot.getWidth() * scale), 1), RangesKt.coerceAtLeast((int) ($shot.getHeight() * scale), 1), true);
            Intrinsics.checkNotNullExpressionValue(small, "createScaledBitmap(...)");
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            small.compress(Bitmap.CompressFormat.JPEG, 75, byteArrayOutputStream);
            byte[] jpeg = byteArrayOutputStream.toByteArray();
            try {
                PendingIntent sender = PendingIntent.getBroadcast($app, 1, new Intent("dev.appmama.action.SEND_FEEDBACK").setPackage($app.getPackageName()), 67108864);
                $activity.startActivity(new Intent("dev.appmama.action.SEND_FEEDBACK").setPackage("dev.appmama").putExtra("dev.appmama.extra.PACKAGE", $app.getPackageName()).putExtra("dev.appmama.extra.SENDER", sender).putExtra("dev.appmama.extra.SCREENSHOT", jpeg));
            } catch (Throwable th) {
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle savedInstanceState) {
            Intrinsics.checkNotNullParameter(activity, "activity");
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            Intrinsics.checkNotNullParameter(activity, "activity");
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
            Intrinsics.checkNotNullParameter(activity, "activity");
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle outState) {
            Intrinsics.checkNotNullParameter(activity, "activity");
            Intrinsics.checkNotNullParameter(outState, "outState");
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            Intrinsics.checkNotNullParameter(activity, "activity");
        }
    }
}
