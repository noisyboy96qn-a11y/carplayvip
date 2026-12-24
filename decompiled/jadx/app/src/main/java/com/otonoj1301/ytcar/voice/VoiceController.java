package com.otonoj1301.ytcar.voice;

import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.speech.RecognitionListener;
import android.speech.SpeechRecognizer;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.core.VoiceCommand;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import com.otonoj1301.ytcar.core.VoiceCommandParser;
import com.otonoj1301.ytcar.mod.MediaButtonHelper;
import com.otonoj1301.ytcar.ui.UiHost;
import java.util.ArrayList;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final class VoiceController implements RecognitionListener {
    private static final long PARTIAL_COMMIT_DELAY_MS = 1500;
    private static final long SILENCE_TIMEOUT_MS = 12000;
    private final Consumer<VoiceCommand> command;
    private final Runnable commitPartial;
    private final VoiceCue cues;
    private boolean destroyed;
    private final UiHost host;
    private boolean listening;
    private final Handler main;
    private String partialText;
    private boolean readyCuePlayed;
    private SpeechRecognizer recognizer;
    private final Runnable silenceTimeout;
    private final Consumer<String> status;

    @Override // android.speech.RecognitionListener
    public void onBufferReceived(byte[] bArr) {
    }

    @Override // android.speech.RecognitionListener
    public void onEvent(int i, Bundle bundle) {
    }

    @Override // android.speech.RecognitionListener
    public void onRmsChanged(float f) {
        MediaButtonHelper.onVoiceRmsChanged(f);
    }

    private void finishCue() {
        MediaButtonHelper.releaseCarMicAfterVoice(this.host.context());
        if (this.readyCuePlayed) {
            this.readyCuePlayed = false;
            this.cues.finish();
        }
    }

    public VoiceController(UiHost uiHost, Consumer<VoiceCommand> consumer, Consumer<String> consumer2) {
        this(uiHost, consumer, consumer2, new VoiceCuePlayer());
    }

    VoiceController(UiHost uiHost, Consumer<VoiceCommand> consumer, Consumer<String> consumer2, VoiceCue voiceCue) {
        this.main = new Handler(Looper.getMainLooper());
        this.commitPartial = new Runnable() { // from class: com.otonoj1301.ytcar.voice.VoiceController$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.commitPartial();
            }
        };
        this.silenceTimeout = new Runnable() { // from class: com.otonoj1301.ytcar.voice.VoiceController$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.onSilenceTimeout();
            }
        };
        this.partialText = "";
        this.host = uiHost;
        this.command = consumer;
        this.status = consumer2;
        this.cues = voiceCue;
    }

    public void start() {
        if (this.destroyed || this.listening) {
            return;
        }
        clearPartial();
        this.host.requestVoicePermission(new Runnable() { // from class: com.otonoj1301.ytcar.voice.VoiceController$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$start$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$start$0() {
        if (this.destroyed) {
            return;
        }
        if (!SpeechRecognizer.isRecognitionAvailable(this.host.context())) {
            this.status.accept("Thiết bị chưa có dịch vụ nhận giọng nói.");
            return;
        }
        if (this.recognizer == null) {
            try {
                SpeechRecognizer speechRecognizerCreateSpeechRecognizer = SpeechRecognizer.createSpeechRecognizer(this.host.context());
                this.recognizer = speechRecognizerCreateSpeechRecognizer;
                speechRecognizerCreateSpeechRecognizer.setRecognitionListener(this);
            } catch (RuntimeException unused) {
                this.recognizer = null;
                this.status.accept(this.host.context().getString(R.string.voice_start_failed));
                return;
            }
        }
        Intent intentPutExtra = new Intent("android.speech.action.RECOGNIZE_SPEECH").putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form").putExtra("android.speech.extra.LANGUAGE", "vi-VN").putExtra("android.speech.extra.MAX_RESULTS", 3).putExtra("android.speech.extra.PARTIAL_RESULTS", true).putExtra("android.speech.extra.PROMPT", this.host.context().getString(R.string.voice_hint));
        this.listening = true;
        this.status.accept(this.host.context().getString(R.string.listening));
        try {
            MediaButtonHelper.prepareCarMicForVoice(this.host.context(), this.host.isCar());
            this.recognizer.startListening(intentPutExtra);
            armSilenceTimeout();
        } catch (RuntimeException unused2) {
            this.listening = false;
            this.main.removeCallbacks(this.silenceTimeout);
            finishCue();
            releaseRecognizer();
            this.status.accept(this.host.context().getString(R.string.voice_start_failed));
        }
    }

    public void cancel() {
        this.listening = false;
        this.main.removeCallbacks(this.silenceTimeout);
        finishCue();
        clearPartial();
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.cancel();
        }
    }

    public boolean isListening() {
        return this.listening;
    }

    public String partialText() {
        return this.partialText;
    }

    public boolean submitPartialOrCancel() {
        if (!this.listening) {
            return false;
        }
        if (VoiceCommand$$ExternalSyntheticRecord0.m(this.partialText)) {
            cancel();
            return false;
        }
        commitPartial();
        return true;
    }

    private void armSilenceTimeout() {
        this.main.removeCallbacks(this.silenceTimeout);
        this.main.postDelayed(this.silenceTimeout, SILENCE_TIMEOUT_MS);
    }

    private void releaseRecognizer() {
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.destroy();
        }
        this.recognizer = null;
    }

    public void destroy() {
        this.destroyed = true;
        cancel();
        releaseRecognizer();
        this.cues.release();
    }

    @Override // android.speech.RecognitionListener
    public void onReadyForSpeech(Bundle bundle) {
        if (!this.listening || this.destroyed || this.readyCuePlayed) {
            return;
        }
        this.readyCuePlayed = true;
        this.cues.start();
        this.status.accept(this.host.context().getString(R.string.listening));
    }

    @Override // android.speech.RecognitionListener
    public void onBeginningOfSpeech() {
        this.main.removeCallbacks(this.silenceTimeout);
    }

    @Override // android.speech.RecognitionListener
    public void onEndOfSpeech() {
        if (!this.listening || this.destroyed) {
            return;
        }
        this.main.removeCallbacks(this.silenceTimeout);
        finishCue();
        this.status.accept("Đang nhận lệnh…");
    }

    @Override // android.speech.RecognitionListener
    public void onError(int i) {
        String string;
        if (this.listening) {
            this.listening = false;
            this.main.removeCallbacks(this.silenceTimeout);
            finishCue();
            clearPartial();
            if (i == 5 || i == 4 || i == 11) {
                releaseRecognizer();
            }
            Consumer<String> consumer = this.status;
            switch (i) {
                case 1:
                case 2:
                    string = "Kiểm tra mạng rồi thử nhận giọng nói lại.";
                    break;
                case 3:
                case 10:
                default:
                    string = "Không nhận được giọng nói. Hãy thử lại (" + i + ").";
                    break;
                case 4:
                case 5:
                case 11:
                    string = this.host.context().getString(R.string.voice_start_failed);
                    break;
                case 6:
                case 7:
                    string = "Chưa nghe rõ. Chạm micro và nói lại.";
                    break;
                case 8:
                    string = "Micro đang bận. Hãy thử lại.";
                    break;
                case 9:
                    string = this.host.context().getString(R.string.mic_permission);
                    break;
            }
            consumer.accept(string);
        }
    }

    @Override // android.speech.RecognitionListener
    public void onResults(Bundle bundle) {
        if (this.listening) {
            this.main.removeCallbacks(this.silenceTimeout);
            ArrayList<String> stringArrayList = bundle.getStringArrayList("results_recognition");
            if (stringArrayList == null || stringArrayList.isEmpty()) {
                onError(7);
                return;
            }
            this.listening = false;
            finishCue();
            clearPartial();
            accept(stringArrayList.get(0));
        }
    }

    @Override // android.speech.RecognitionListener
    public void onPartialResults(Bundle bundle) {
        ArrayList<String> stringArrayList;
        if (!this.listening || (stringArrayList = bundle.getStringArrayList("results_recognition")) == null || stringArrayList.isEmpty()) {
            return;
        }
        String strTrim = stringArrayList.get(0).trim();
        if (strTrim.isEmpty()) {
            return;
        }
        this.main.removeCallbacks(this.silenceTimeout);
        if (strTrim.equals(this.partialText)) {
            return;
        }
        this.partialText = strTrim;
        this.status.accept("Đang nghe: " + strTrim);
        this.main.removeCallbacks(this.commitPartial);
        this.main.postDelayed(this.commitPartial, PARTIAL_COMMIT_DELAY_MS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void commitPartial() {
        if (!this.listening || this.partialText.isEmpty()) {
            return;
        }
        String str = this.partialText;
        this.listening = false;
        finishCue();
        clearPartial();
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.cancel();
        }
        accept(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSilenceTimeout() {
        if (!this.listening || this.destroyed) {
            return;
        }
        this.listening = false;
        finishCue();
        clearPartial();
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            speechRecognizer.cancel();
        }
        this.status.accept(this.host.context().getString(R.string.voice_silence_timeout));
    }

    private void accept(String str) {
        this.status.accept("Đã nghe: “" + str + "”");
        this.command.accept(VoiceCommandParser.parse(str));
    }

    private void clearPartial() {
        this.main.removeCallbacks(this.commitPartial);
        this.partialText = "";
    }
}
