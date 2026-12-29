package com.unnatimarble.inventory;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.widget.FrameLayout;
import android.widget.ImageView;
import java.io.IOException;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.io.CloseableKt;

/* JADX INFO: compiled from: SplashActivity.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\b\u0010\f\u001a\u00020\tH\u0014J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/unnatimarble/inventory/SplashActivity;", "Landroid/app/Activity;", "<init>", "()V", "mainHandler", "Landroid/os/Handler;", "openApp", "Ljava/lang/Runnable;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "dp", "", "value", "app"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SplashActivity extends Activity {
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Runnable openApp = new Runnable() { // from class: com.unnatimarble.inventory.SplashActivity$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            SplashActivity.openApp$lambda$0(this.f$0);
        }
    };

    static final void openApp$lambda$0(SplashActivity this$0) {
        this$0.startActivity(new Intent(this$0, (Class<?>) MainActivity.class));
        this$0.finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) throws IOException {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(Color.rgb(17, 17, 18));
        getWindow().setNavigationBarColor(Color.rgb(17, 17, 18));
        InputStream inputStreamOpen = getAssets().open("brand-logo.png");
        try {
            Bitmap logo = BitmapFactory.decodeStream(inputStreamOpen);
            CloseableKt.closeFinally(inputStreamOpen, null);
            ImageView imageView = new ImageView(this);
            imageView.setImageBitmap(logo);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setContentDescription(getString(R.string.app_name));
            FrameLayout frameLayout = new FrameLayout(this);
            frameLayout.setBackgroundColor(Color.rgb(17, 17, 18));
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(dp(300), dp(300), 17));
            setContentView(frameLayout);
            this.mainHandler.postDelayed(this.openApp, 1000L);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStreamOpen, th);
                throw th2;
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.mainHandler.removeCallbacks(this.openApp);
        super.onDestroy();
    }

    private final int dp(int value) {
        return (int) (value * getResources().getDisplayMetrics().density);
    }
}
