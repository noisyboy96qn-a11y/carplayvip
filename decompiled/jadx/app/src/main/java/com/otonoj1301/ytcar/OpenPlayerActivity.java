package com.otonoj1301.ytcar;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import com.otonoj1301.ytcar.car.CarViewRouter;

/* JADX INFO: loaded from: classes.dex */
public final class OpenPlayerActivity extends Activity {
    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (!CarViewRouter.showCurrent()) {
            startActivity(new Intent(this, (Class<?>) MainActivity.class).putExtra(MainActivity.EXTRA_SHOW_PLAYER, true).addFlags(537001984));
        }
        finish();
    }
}
