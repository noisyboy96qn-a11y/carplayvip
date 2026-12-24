package com.google.android.gms.car.input;

/* JADX INFO: loaded from: classes.dex */
public interface InputManager {
    boolean isCurrentCarEditable(CarEditable carEditable);

    boolean isInputActive();

    boolean isValid();

    void startInput(CarEditable carEditable);

    void stopInput();
}
