package com.otonoj1301.ytcar;

import android.app.backup.BackupManager;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.otonoj1301.ytcar.ui.GesturePreferences;

/* JADX INFO: loaded from: classes.dex */
public final class GestureSettingsActivity extends AppCompatActivity {
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.gesture_settings);
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.gesture_settings_root), new OnApplyWindowInsetsListener() { // from class: com.otonoj1301.ytcar.GestureSettingsActivity$$ExternalSyntheticLambda0
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return GestureSettingsActivity.lambda$onCreate$0(view, windowInsetsCompat);
            }
        });
        findViewById(R.id.gesture_settings_back).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.GestureSettingsActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$1(view);
            }
        });
        findViewById(R.id.gesture_settings_reset).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.GestureSettingsActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$2(view);
            }
        });
        renderGestures();
    }

    static /* synthetic */ WindowInsetsCompat lambda$onCreate$0(View view, WindowInsetsCompat windowInsetsCompat) {
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return windowInsetsCompat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(View view) {
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$2(View view) {
        GesturePreferences.reset(this);
        new BackupManager(this).dataChanged();
        renderGestures();
    }

    private void renderGestures() {
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.gesture_settings_list);
        linearLayout.removeAllViews();
        int length = GesturePreferences.ACTIONS.length;
        String[] strArr = new String[length];
        for (int i = 0; i < length; i++) {
            strArr[i] = getString(GesturePreferences.ACTIONS[i].labelRes());
        }
        for (final GesturePreferences.Gesture gesture : GesturePreferences.GESTURES) {
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(1);
            linearLayout2.setTag(gesture.key());
            linearLayout2.setPadding(0, dp(6), 0, dp(6));
            TextView textView = new TextView(this);
            textView.setText(gesture.labelRes());
            textView.setTextColor(ContextCompat.getColor(this, R.color.phone_text));
            textView.setTextSize(13.0f);
            linearLayout2.addView(textView, new LinearLayout.LayoutParams(-1, -2));
            TextView textView2 = new TextView(this);
            textView2.setText(getString(R.string.gesture_settings_suggestion, new Object[]{getString(GesturePreferences.ACTIONS[GesturePreferences.actionIndex(gesture.defaultAction())].labelRes())}));
            textView2.setTextColor(ContextCompat.getColor(this, R.color.phone_muted));
            textView2.setTextSize(11.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = dp(2);
            linearLayout2.addView(textView2, layoutParams);
            Spinner spinner = new Spinner(this, 1);
            spinner.setTag(gesture.key());
            spinner.setContentDescription(getString(gesture.labelRes()));
            ArrayAdapter arrayAdapter = new ArrayAdapter(this, android.R.layout.simple_spinner_item, strArr);
            arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            spinner.setAdapter((SpinnerAdapter) arrayAdapter);
            spinner.setSelection(GesturePreferences.actionIndex(GesturePreferences.action(this, gesture)), false);
            spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener(this) { // from class: com.otonoj1301.ytcar.GestureSettingsActivity.1
                final /* synthetic */ GestureSettingsActivity this$0;

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                }

                {
                    this.this$0 = this;
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                    String strId = GesturePreferences.ACTIONS[i2].id();
                    if (strId.equals(GesturePreferences.action(this.this$0, gesture))) {
                        return;
                    }
                    GesturePreferences.setAction(this.this$0, gesture, strId);
                    new BackupManager(this.this$0).dataChanged();
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(48));
            layoutParams2.topMargin = dp(2);
            linearLayout2.addView(spinner, layoutParams2);
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    private int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }
}
