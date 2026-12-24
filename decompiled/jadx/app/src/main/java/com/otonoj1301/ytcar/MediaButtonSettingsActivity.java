package com.otonoj1301.ytcar;

import android.app.backup.BackupManager;
import android.content.DialogInterface;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.otonoj1301.ytcar.mod.MediaButtonHelper;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class MediaButtonSettingsActivity extends AppCompatActivity {
    private final Set<String> expandedKeys = new HashSet();

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(resId("media_button_settings", "layout"));
        View viewFindViewById = findViewById(resId("media_button_settings_root", "id"));
        if (viewFindViewById != null) {
            ViewCompat.setOnApplyWindowInsetsListener(viewFindViewById, new OnApplyWindowInsetsListener() { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.1
                @Override // androidx.core.view.OnApplyWindowInsetsListener
                public WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                    Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
                    view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
                    return windowInsetsCompat;
                }
            });
        }
        View viewFindViewById2 = findViewById(resId("media_button_settings_back", "id"));
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MediaButtonSettingsActivity.this.finish();
                }
            });
        }
        renderButtons();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderButtons() {
        MediaButtonSettingsActivity mediaButtonSettingsActivity = this;
        LinearLayout linearLayout = (LinearLayout) mediaButtonSettingsActivity.findViewById(mediaButtonSettingsActivity.resId("media_button_settings_list", "id"));
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        int iResId = mediaButtonSettingsActivity.resId("phone_card_background", "drawable");
        int iResId2 = mediaButtonSettingsActivity.resId("phone_action_button", "drawable");
        int color = ContextCompat.getColor(mediaButtonSettingsActivity, mediaButtonSettingsActivity.resId("phone_text", "color"));
        int color2 = ContextCompat.getColor(mediaButtonSettingsActivity, mediaButtonSettingsActivity.resId("phone_muted", "color"));
        int color3 = ContextCompat.getColor(mediaButtonSettingsActivity, mediaButtonSettingsActivity.resId("phone_accent", "color"));
        int color4 = ContextCompat.getColor(mediaButtonSettingsActivity, mediaButtonSettingsActivity.resId("phone_border", "color"));
        int iSelectableItemBg = mediaButtonSettingsActivity.selectableItemBg();
        MediaButtonHelper.ButtonDef[] buttonDefArr = MediaButtonHelper.BUTTONS;
        int length = buttonDefArr.length;
        int i = 0;
        MediaButtonSettingsActivity mediaButtonSettingsActivity2 = mediaButtonSettingsActivity;
        while (i < length) {
            final MediaButtonHelper.ButtonDef buttonDef = buttonDefArr[i];
            boolean zContains = mediaButtonSettingsActivity2.expandedKeys.contains(buttonDef.key);
            int i2 = i;
            LinearLayout linearLayout2 = new LinearLayout(mediaButtonSettingsActivity2);
            linearLayout2.setOrientation(1);
            linearLayout2.setBackgroundResource(iResId);
            int i3 = iResId;
            linearLayout2.setPadding(mediaButtonSettingsActivity2.dp(15), mediaButtonSettingsActivity2.dp(14), mediaButtonSettingsActivity2.dp(15), mediaButtonSettingsActivity2.dp(14));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = mediaButtonSettingsActivity2.dp(10);
            LinearLayout linearLayout3 = new LinearLayout(mediaButtonSettingsActivity2);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            linearLayout3.setClickable(true);
            linearLayout3.setFocusable(true);
            if (iSelectableItemBg != 0) {
                linearLayout3.setBackgroundResource(iSelectableItemBg);
            }
            LinearLayout linearLayout4 = new LinearLayout(mediaButtonSettingsActivity2);
            linearLayout4.setOrientation(1);
            TextView textView = new TextView(mediaButtonSettingsActivity2);
            int i4 = iSelectableItemBg;
            textView.setText(buttonDef.title);
            textView.setTextColor(color);
            textView.setTextSize(14.0f);
            int i5 = color;
            textView.setTypeface(null, 1);
            MediaButtonHelper.ButtonDef[] buttonDefArr2 = buttonDefArr;
            linearLayout4.addView(textView, new LinearLayout.LayoutParams(-1, -2));
            TextView textView2 = new TextView(mediaButtonSettingsActivity2);
            textView2.setText(mediaButtonSettingsActivity2.buildSummary(buttonDef));
            textView2.setTextColor(color2);
            textView2.setTextSize(11.0f);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = mediaButtonSettingsActivity2.dp(2);
            linearLayout4.addView(textView2, layoutParams2);
            linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView textView3 = new TextView(mediaButtonSettingsActivity2);
            textView3.setText(zContains ? "▾" : "▸");
            textView3.setTextColor(color3);
            textView3.setTextSize(16.0f);
            textView3.setPadding(mediaButtonSettingsActivity2.dp(8), 0, 0, 0);
            linearLayout3.addView(textView3, new LinearLayout.LayoutParams(-2, -2));
            linearLayout3.setOnClickListener(new View.OnClickListener(mediaButtonSettingsActivity2) { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.3
                final /* synthetic */ MediaButtonSettingsActivity this$0;

                {
                    this.this$0 = mediaButtonSettingsActivity2;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (this.this$0.expandedKeys.contains(buttonDef.key)) {
                        this.this$0.expandedKeys.remove(buttonDef.key);
                    } else {
                        this.this$0.expandedKeys.add(buttonDef.key);
                    }
                    this.this$0.renderButtons();
                }
            });
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
            if (!zContains) {
                iSelectableItemBg = i4;
                color = i5;
            } else {
                View view = new View(mediaButtonSettingsActivity2);
                view.setBackgroundColor(color4);
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, mediaButtonSettingsActivity2.dp(1));
                layoutParams3.topMargin = mediaButtonSettingsActivity2.dp(10);
                layoutParams3.bottomMargin = mediaButtonSettingsActivity2.dp(6);
                linearLayout2.addView(view, layoutParams3);
                iSelectableItemBg = i4;
                color = i5;
                mediaButtonSettingsActivity2.addPressRow(linearLayout2, buttonDef, MediaButtonHelper.PRESS_SINGLE, "Bấm", color, color2, color3, iSelectableItemBg);
                mediaButtonSettingsActivity2 = this;
                mediaButtonSettingsActivity2.addPressRow(linearLayout2, buttonDef, MediaButtonHelper.PRESS_DOUBLE, "Bấm đúp", color, color2, color3, iSelectableItemBg);
                mediaButtonSettingsActivity2.addPressRow(linearLayout2, buttonDef, MediaButtonHelper.PRESS_LONG, "Giữ lâu", color, color2, color3, iSelectableItemBg);
                Button button = new Button(mediaButtonSettingsActivity2);
                button.setText("Khôi phục mặc định");
                button.setAllCaps(false);
                button.setTextSize(12.0f);
                button.setTypeface(null, 1);
                button.setTextColor(color);
                button.setBackgroundResource(iResId2);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, mediaButtonSettingsActivity2.dp(42));
                layoutParams4.topMargin = mediaButtonSettingsActivity2.dp(10);
                button.setOnClickListener(new View.OnClickListener(mediaButtonSettingsActivity2) { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.4
                    final /* synthetic */ MediaButtonSettingsActivity this$0;

                    {
                        this.this$0 = mediaButtonSettingsActivity2;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        MediaButtonHelper.resetButton(this.this$0, buttonDef);
                        new BackupManager(this.this$0).dataChanged();
                        this.this$0.renderButtons();
                    }
                });
                linearLayout2.addView(button, layoutParams4);
            }
            linearLayout.addView(linearLayout2, layoutParams);
            i = i2 + 1;
            iResId = i3;
            buttonDefArr = buttonDefArr2;
            mediaButtonSettingsActivity2 = mediaButtonSettingsActivity2;
        }
    }

    private void addPressRow(LinearLayout linearLayout, final MediaButtonHelper.ButtonDef buttonDef, final String str, final String str2, int i, int i2, int i3, int i4) {
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setClickable(true);
        linearLayout2.setFocusable(true);
        linearLayout2.setPadding(dp(4), dp(10), dp(4), dp(10));
        if (i4 != 0) {
            linearLayout2.setBackgroundResource(i4);
        }
        TextView textView = new TextView(this);
        textView.setText(str2);
        textView.setTextColor(i);
        textView.setTextSize(13.0f);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        String action = MediaButtonHelper.getAction(this, buttonDef, str);
        boolean zEquals = "none".equals(action);
        TextView textView2 = new TextView(this);
        textView2.setText(MediaButtonHelper.actionLabel(action));
        if (!zEquals) {
            i2 = i3;
        }
        textView2.setTextColor(i2);
        textView2.setTextSize(12.0f);
        textView2.setTypeface(null, !zEquals ? 1 : 0);
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams(-2, -2));
        linearLayout2.setOnClickListener(new View.OnClickListener(this) { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.5
            final /* synthetic */ MediaButtonSettingsActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.this$0.showActionDialog(buttonDef, str, str2);
            }
        });
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showActionDialog(final MediaButtonHelper.ButtonDef buttonDef, final String str, String str2) {
        AlertDialog.Builder builder;
        int length = MediaButtonHelper.ACTIONS.length;
        CharSequence[] charSequenceArr = new CharSequence[length];
        for (int i = 0; i < length; i++) {
            charSequenceArr[i] = MediaButtonHelper.ACTIONS[i].label;
        }
        int iActionIndex = MediaButtonHelper.actionIndex(MediaButtonHelper.getAction(this, buttonDef, str));
        if (iActionIndex < 0) {
            iActionIndex = length - 1;
        }
        int iResId = resId("Theme.YTCar.DialogAlert", "style");
        if (iResId != 0) {
            builder = new AlertDialog.Builder(this, iResId);
        } else {
            builder = new AlertDialog.Builder(this);
        }
        builder.setTitle(buttonDef.title + " · " + str2).setSingleChoiceItems(charSequenceArr, iActionIndex, new DialogInterface.OnClickListener(this) { // from class: com.otonoj1301.ytcar.MediaButtonSettingsActivity.6
            final /* synthetic */ MediaButtonSettingsActivity this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (i2 >= 0 && i2 < MediaButtonHelper.ACTIONS.length) {
                    MediaButtonHelper.setAction(this.this$0, buttonDef, str, MediaButtonHelper.ACTIONS[i2].id);
                    new BackupManager(this.this$0).dataChanged();
                    this.this$0.renderButtons();
                }
                dialogInterface.dismiss();
            }
        }).setNegativeButton("Huỷ", (DialogInterface.OnClickListener) null).show();
    }

    private String buildSummary(MediaButtonHelper.ButtonDef buttonDef) {
        String action = MediaButtonHelper.getAction(this, buttonDef, MediaButtonHelper.PRESS_SINGLE);
        String action2 = MediaButtonHelper.getAction(this, buttonDef, MediaButtonHelper.PRESS_DOUBLE);
        String action3 = MediaButtonHelper.getAction(this, buttonDef, MediaButtonHelper.PRESS_LONG);
        StringBuilder sb = new StringBuilder();
        sb.append("Bấm: ").append(MediaButtonHelper.actionLabel(action));
        if (!"none".equals(action2)) {
            sb.append(" · Đúp: ").append(MediaButtonHelper.actionLabel(action2));
        }
        if (!"none".equals(action3)) {
            sb.append(" · Giữ: ").append(MediaButtonHelper.actionLabel(action3));
        }
        return sb.toString();
    }

    private int resId(String str, String str2) {
        return getResources().getIdentifier(str, str2, getPackageName());
    }

    private int selectableItemBg() {
        TypedValue typedValue = new TypedValue();
        if (getTheme().resolveAttribute(android.R.attr.selectableItemBackground, typedValue, true)) {
            return typedValue.resourceId;
        }
        return 0;
    }

    private int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }
}
