package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.view.Window;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public interface UiHost {
    Context context();

    EditText createEditor();

    boolean isCar();

    default void onFullViewChanged(boolean z) {
    }

    void requestVoicePermission(Runnable runnable);

    void startInput(EditText editText);

    void stopInput();

    Window window();
}
