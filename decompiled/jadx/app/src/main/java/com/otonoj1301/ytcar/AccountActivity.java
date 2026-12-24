package com.otonoj1301.ytcar;

import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.util.Patterns;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.otonoj1301.ytcar.account.AccountStore;
import com.otonoj1301.ytcar.account.ActivationClient;
import com.otonoj1301.ytcar.account.DeviceIdentity;
import com.otonoj1301.ytcar.core.TermsAcceptance;

/* JADX INFO: loaded from: classes.dex */
public final class AccountActivity extends AppCompatActivity {
    private static final String MESSENGER_SUPPORT = "https://m.me/1299837359887475";
    private AccountStore accounts;
    private ActivationClient activations;
    private EditText email;
    private TextView error;
    private Button submit;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.accounts = new AccountStore(this);
        this.activations = new ActivationClient(this);
        setContentView(R.layout.account);
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.account_root), new OnApplyWindowInsetsListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda1
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return AccountActivity.lambda$onCreate$0(view, windowInsetsCompat);
            }
        });
        EditText editText = (EditText) findViewById(R.id.account_email);
        this.email = editText;
        editText.setText(this.accounts.rememberedEmail());
        this.error = (TextView) findViewById(R.id.account_error);
        this.submit = (Button) findViewById(R.id.account_submit);
        setVersionLabel();
        this.submit.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$1(view);
            }
        });
        this.email.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda3
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return this.f$0.lambda$onCreate$2(textView, i, keyEvent);
            }
        });
        findViewById(R.id.account_messenger_support).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$3(view);
            }
        });
        if (!TermsAcceptance.accepted(this)) {
            findViewById(R.id.account_content).setVisibility(4);
            showTerms(new Runnable() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$onCreate$4();
                }
            });
        } else {
            verifyStoredSession();
        }
    }

    static /* synthetic */ WindowInsetsCompat lambda$onCreate$0(View view, WindowInsetsCompat windowInsetsCompat) {
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return windowInsetsCompat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(View view) {
        submit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$onCreate$2(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        submit();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$3(View view) {
        openMessengerSupport();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$4() {
        findViewById(R.id.account_content).setVisibility(0);
        verifyStoredSession();
    }

    private void verifyStoredSession() {
        AccountStore.Session session = this.accounts.session();
        if (session != null) {
            verify(session.email());
        }
    }

    private void submit() {
        this.email.setError(null);
        this.error.setVisibility(8);
        String strNormalizeEmail = AccountStore.normalizeEmail(this.email.getText().toString());
        if (!Patterns.EMAIL_ADDRESS.matcher(strNormalizeEmail).matches()) {
            this.email.setError(getString(R.string.account_email_invalid));
        } else {
            verify(strNormalizeEmail);
        }
    }

    private void verify(final String str) {
        this.submit.setEnabled(false);
        this.submit.setText(R.string.account_checking);
        this.error.setVisibility(8);
        this.activations.verify(str, new ActivationClient.Callback() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda0
            @Override // com.otonoj1301.ytcar.account.ActivationClient.Callback
            public final void onResult(ActivationClient.Result result) {
                this.f$0.lambda$verify$0(str, result);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$verify$0(String str, ActivationClient.Result result) {
        int i;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        this.submit.setEnabled(true);
        this.submit.setText(R.string.account_login_action);
        ActivationClient.Status status = result.status();
        ActivationClient.Status status2 = ActivationClient.Status.AUTHORIZED;
        AccountStore accountStore = this.accounts;
        if (status == status2) {
            if (!accountStore.saveActivation(str, DeviceIdentity.get(this), result.remainingActivations())) {
                showError(R.string.account_unavailable);
                return;
            } else {
                openApplication();
                return;
            }
        }
        accountStore.invalidate();
        int i2 = AnonymousClass1.$SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[result.status().ordinal()];
        if (i2 == 1) {
            i = R.string.account_activation_limit_reached;
        } else if (i2 == 2 || i2 == 3) {
            i = R.string.account_not_found;
        } else if (i2 == 4) {
            i = R.string.account_server_not_configured;
        } else {
            i = R.string.account_network_error;
        }
        showError(i);
    }

    /* JADX INFO: renamed from: com.otonoj1301.ytcar.AccountActivity$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status;

        static {
            int[] iArr = new int[ActivationClient.Status.values().length];
            $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status = iArr;
            try {
                iArr[ActivationClient.Status.LIMIT_REACHED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[ActivationClient.Status.ACCOUNT_NOT_FOUND.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[ActivationClient.Status.REJECTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$otonoj1301$ytcar$account$ActivationClient$Status[ActivationClient.Status.NOT_CONFIGURED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private void showError(int i) {
        this.error.setText(i);
        this.error.setVisibility(0);
    }

    private void setVersionLabel() {
        try {
            ((TextView) findViewById(R.id.account_version)).setText(getString(R.string.account_version_format, new Object[]{getPackageManager().getPackageInfo(getPackageName(), 0).versionName}));
        } catch (PackageManager.NameNotFoundException unused) {
            findViewById(R.id.account_version).setVisibility(8);
        }
    }

    private void openMessengerSupport() {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(MESSENGER_SUPPORT)));
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(this, R.string.account_messenger_unavailable, 1).show();
        }
    }

    private void showTerms(final Runnable runnable) {
        View viewInflate = getLayoutInflater().inflate(R.layout.dialog_terms, (ViewGroup) null);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setView(viewInflate).create();
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.lambda$showTerms$0(alertDialogCreate, dialogInterface);
            }
        });
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.terms_agreement);
        final Button button = (Button) viewInflate.findViewById(R.id.terms_accept);
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda7
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                button.setEnabled(z);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showTerms$2(alertDialogCreate, runnable, view);
            }
        });
        viewInflate.findViewById(R.id.terms_decline).setOnClickListener(new View.OnClickListener() { // from class: com.otonoj1301.ytcar.AccountActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$showTerms$3(view);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTerms$0(AlertDialog alertDialog, DialogInterface dialogInterface) {
        if (alertDialog.getWindow() == null) {
            return;
        }
        alertDialog.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        alertDialog.getWindow().setLayout(Math.round(displayMetrics.widthPixels * 0.92f), Math.round(displayMetrics.heightPixels * 0.84f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTerms$2(AlertDialog alertDialog, Runnable runnable, View view) {
        TermsAcceptance.accept(this);
        alertDialog.dismiss();
        runnable.run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$showTerms$3(View view) {
        finishAndRemoveTask();
    }

    private void openApplication() {
        Intent intent = getIntent();
        Intent intent2 = new Intent(this, (Class<?>) MainActivity.class);
        if (intent != null) {
            intent2.setAction(intent.getAction());
            intent2.setData(intent.getData());
            if (intent.getExtras() != null) {
                intent2.putExtras(intent.getExtras());
            }
        }
        startActivity(intent2);
        finish();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        ActivationClient activationClient = this.activations;
        if (activationClient != null) {
            activationClient.close();
        }
        super.onDestroy();
    }
}
