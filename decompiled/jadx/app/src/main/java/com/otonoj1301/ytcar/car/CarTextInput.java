package com.otonoj1301.ytcar.car;

import android.content.Context;
import android.support.car.input.CarRestrictedEditText;
import com.google.android.gms.car.input.CarEditable;
import com.google.android.gms.car.input.CarEditableListener;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class CarTextInput extends CarRestrictedEditText implements CarEditable {
    public CarTextInput(Context context) {
        super(context, null);
    }

    @Override // com.google.android.gms.car.input.CarEditable
    public void setCarEditableListener(final CarEditableListener carEditableListener) {
        Objects.requireNonNull(carEditableListener);
        super.setCarEditableListener(new android.support.car.input.CarEditableListener() { // from class: com.otonoj1301.ytcar.car.CarTextInput$$ExternalSyntheticLambda0
            @Override // android.support.car.input.CarEditableListener
            public final void onUpdateSelection(int i, int i2, int i3, int i4) {
                carEditableListener.onUpdateSelection(i, i2, i3, i4);
            }
        });
    }
}
