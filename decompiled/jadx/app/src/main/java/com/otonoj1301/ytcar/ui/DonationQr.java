package com.otonoj1301.ytcar.ui;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.WriterException;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import java.text.Normalizer;
import java.text.NumberFormat;
import java.util.EnumMap;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class DonationQr {
    public static final String ACCOUNT = "3822333999";
    public static final String ACCOUNT_HOLDER = "PHAM THANH NAM";
    private static final String BANK_BIN = "970407";
    public static final String BANK_NAME = "Techcombank";
    private static final long MAX_AMOUNT = 999999999999L;

    private DonationQr() {
    }

    public static long parseAmount(String str) {
        String strReplace = str.trim().replace(".", "").replace(",", "").replace(" ", "");
        if (!strReplace.matches("[0-9]{1,12}")) {
            throw new IllegalArgumentException("amount");
        }
        long j = Long.parseLong(strReplace);
        if (j < 1 || j > MAX_AMOUNT) {
            throw new IllegalArgumentException("amount");
        }
        return j;
    }

    public static String transferNote(String str, String str2) {
        String str3;
        String str4;
        StringBuilder sb = new StringBuilder("YTCar");
        if (str.trim().isEmpty()) {
            str3 = "";
        } else {
            str3 = " " + str.trim();
        }
        sb.append(str3);
        if (str2.trim().isEmpty()) {
            str4 = "";
        } else {
            str4 = " " + str2.trim();
        }
        sb.append(str4);
        String strTrim = Normalizer.normalize(sb.toString().replace((char) 273, 'd').replace((char) 272, 'D'), Normalizer.Form.NFD).replaceAll("\\p{M}", "").replaceAll("[^A-Za-z0-9 ]", " ").replaceAll(" +", " ").trim();
        if (strTrim.length() <= 50) {
            return strTrim;
        }
        throw new IllegalArgumentException("note");
    }

    private static String tag(String str, String str2) {
        if (str2.length() > 99) {
            throw new IllegalArgumentException("tag length");
        }
        return str + String.format(Locale.US, "%02d", Integer.valueOf(str2.length())) + str2;
    }

    public static String payload(long j, String str) {
        if (j < 1 || j > MAX_AMOUNT) {
            throw new IllegalArgumentException("amount");
        }
        String str2 = tag("00", "01") + tag("01", "12") + tag("38", tag("00", "A000000727") + tag("01", tag("00", BANK_BIN) + tag("01", ACCOUNT)) + tag("02", "QRIBFTTA")) + tag("52", "6011") + tag("53", "704") + tag("54", Long.toString(j)) + tag("58", "VN") + tag("59", "TCB") + tag("60", "Hanoi") + tag("62", tag("08", str)) + "6304";
        int i = 65535;
        for (int i2 = 0; i2 < str2.length(); i2++) {
            int iCharAt = i ^ (str2.charAt(i2) << '\b');
            for (int i3 = 0; i3 < 8; i3++) {
                int i4 = 32768 & iCharAt;
                iCharAt <<= 1;
                if (i4 != 0) {
                    iCharAt ^= 4129;
                }
            }
            i = iCharAt & SupportMenu.USER_MASK;
        }
        return str2 + String.format(Locale.US, "%04X", Integer.valueOf(i));
    }

    public static Bitmap bitmap(String str, int i) throws WriterException {
        EnumMap enumMap = new EnumMap(EncodeHintType.class);
        enumMap.put(EncodeHintType.MARGIN, 2);
        enumMap.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.M);
        BitMatrix bitMatrixEncode = new QRCodeWriter().encode(str, BarcodeFormat.QR_CODE, i, i, enumMap);
        int[] iArr = new int[i * i];
        for (int i2 = 0; i2 < i; i2++) {
            for (int i3 = 0; i3 < i; i3++) {
                iArr[(i2 * i) + i3] = bitMatrixEncode.get(i3, i2) ? ViewCompat.MEASURED_STATE_MASK : -1;
            }
        }
        return Bitmap.createBitmap(iArr, i, i, Bitmap.Config.ARGB_8888);
    }

    public static Bitmap imageForSaving(Bitmap bitmap, long j, String str, Bitmap bitmap2, Bitmap bitmap3, Bitmap bitmap4) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(960, 1280, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.drawColor(Color.rgb(255, 254, 249));
        Paint paint = new Paint(1);
        paint.setColor(Color.rgb(35, 35, 35));
        paint.setTypeface(Typeface.DEFAULT);
        paint.setTextSize(31.0f);
        drawCentered(canvas, "Quét mã để chuyển tiền đến", 64.0f, paint);
        paint.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        paint.setTextSize(42.0f);
        paint.setColor(Color.rgb(20, 20, 20));
        drawCentered(canvas, ACCOUNT_HOLDER, 116.0f, paint);
        paint.setTypeface(Typeface.DEFAULT);
        paint.setTextSize(34.0f);
        drawCentered(canvas, "3822 3339 99", 164.0f, paint);
        drawLogo(canvas, bitmap2, new RectF(210.0f, 182.0f, 560.0f, 260.0f), paint);
        drawLogo(canvas, bitmap3, new RectF(600.0f, 185.0f, 750.0f, 257.0f), paint);
        canvas.drawBitmap(bitmap, 120.0f, 270.0f, (Paint) null);
        drawLogo(canvas, bitmap4, new RectF(400.0f, 997.0f, 560.0f, 1061.0f), paint);
        paint.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        paint.setColor(Color.rgb(35, 35, 43));
        paint.setTextSize(22.0f);
        paint.setColor(Color.rgb(90, 105, 102));
        drawCentered(canvas, "SỐ TIỀN", 1096.0f, paint);
        paint.setTextSize(42.0f);
        paint.setColor(Color.rgb(15, 135, 84));
        drawCentered(canvas, NumberFormat.getNumberInstance(new Locale("vi", "VN")).format(j) + " đ", 1143.0f, paint);
        paint.setTextSize(22.0f);
        paint.setColor(Color.rgb(90, 105, 102));
        drawCentered(canvas, "NỘI DUNG CHUYỂN KHOẢN", 1190.0f, paint);
        paint.setTextSize(30.0f);
        paint.setColor(Color.rgb(35, 35, 43));
        drawCentered(canvas, str, 1228.0f, paint);
        paint.setColor(Color.rgb(120, 120, 120));
        paint.setTypeface(Typeface.DEFAULT);
        paint.setTextSize(18.0f);
        drawCentered(canvas, "Kiểm tra thông tin người nhận trước khi chuyển", 1265.0f, paint);
        return bitmapCreateBitmap;
    }

    private static void drawLogo(Canvas canvas, Bitmap bitmap, RectF rectF, Paint paint) {
        paint.setFilterBitmap(true);
        canvas.drawBitmap(bitmap, (Rect) null, rectF, paint);
        paint.setFilterBitmap(false);
    }

    private static void drawCentered(Canvas canvas, String str, float f, Paint paint) {
        canvas.drawText(str, (canvas.getWidth() - paint.measureText(str)) / 2.0f, f, paint);
    }
}
