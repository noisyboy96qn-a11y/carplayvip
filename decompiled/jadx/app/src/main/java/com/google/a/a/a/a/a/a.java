package com.google.a.a.a.a.a;

import java.io.PrintStream;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static b a;

    /* JADX INFO: renamed from: com.google.a.a.a.a.a.a$a, reason: collision with other inner class name */
    static final class C0001a extends b {
        C0001a() {
        }

        @Override // com.google.a.a.a.a.a.b
        public final void a(Throwable th, Throwable th2) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0022 A[Catch: all -> 0x0028, TRY_LEAVE, TryCatch #0 {all -> 0x0028, blocks: (B:4:0x0006, B:6:0x000e, B:7:0x0014, B:9:0x001c, B:10:0x0022), top: B:22:0x0006 }] */
    /* JADX WARN: Code duplicated, block: B:7:0x0014 A[Catch: all -> 0x0028, TryCatch #0 {all -> 0x0028, blocks: (B:4:0x0006, B:6:0x000e, B:7:0x0014, B:9:0x001c, B:10:0x0022), top: B:22:0x0006 }] */
    /* JADX WARN: Code duplicated, block: B:9:0x001c A[Catch: all -> 0x0028, TryCatch #0 {all -> 0x0028, blocks: (B:4:0x0006, B:6:0x000e, B:7:0x0014, B:9:0x001c, B:10:0x0022), top: B:22:0x0006 }] */
    static {
        Integer numA;
        b c0001a;
        try {
            numA = a();
            if (numA != null) {
                try {
                    if (numA.intValue() >= 19) {
                        c0001a = new f();
                    } else if (Boolean.getBoolean("com.google.devtools.build.android.desugar.runtime.twr_disable_mimic")) {
                        c0001a = new C0001a();
                    } else {
                        c0001a = new e();
                    }
                } catch (Throwable th) {
                    th = th;
                    PrintStream printStream = System.err;
                    String name = C0001a.class.getName();
                    StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 132);
                    sb.append("An error has occured when initializing the try-with-resources desuguring strategy. The default strategy ");
                    sb.append(name);
                    sb.append("will be used. The error is: ");
                    printStream.println(sb.toString());
                    th.printStackTrace(System.err);
                    c0001a = new C0001a();
                }
            } else if (Boolean.getBoolean("com.google.devtools.build.android.desugar.runtime.twr_disable_mimic")) {
                c0001a = new e();
            } else {
                c0001a = new C0001a();
            }
        } catch (Throwable th2) {
            th = th2;
            numA = null;
        }
        a = c0001a;
        if (numA != null) {
            numA.intValue();
        }
    }

    private static Integer a() {
        try {
            return (Integer) Class.forName("android.os.Build$VERSION").getField("SDK_INT").get(null);
        } catch (Exception e) {
            System.err.println("Failed to retrieve value from android.os.Build$VERSION.SDK_INT due to the following exception.");
            e.printStackTrace(System.err);
            return null;
        }
    }

    public static void a(Throwable th, Throwable th2) {
        a.a(th, th2);
    }
}
