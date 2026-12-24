package android.support.car.media;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.support.car.CarNotConnectedException;

/* JADX INFO: loaded from: classes.dex */
public class CarAudioManagerEmbedded extends CarAudioManager {
    private static final int MAX_BUFFER_SIZE_BYTE = 524288;
    private final android.car.media.CarAudioManager mManager;
    private static final int SAMPLING_RATE = 16000;
    private static final AudioFormat AUDIO_RECORD_FORMAT = new AudioFormat.Builder().setEncoding(2).setChannelMask(16).setSampleRate(SAMPLING_RATE).build();

    public CarAudioManagerEmbedded(Object obj) {
        this.mManager = (android.car.media.CarAudioManager) obj;
    }

    @Override // android.support.car.media.CarAudioManager
    public void abandonAudioFocus(AudioManager.OnAudioFocusChangeListener onAudioFocusChangeListener, AudioAttributes audioAttributes) {
        this.mManager.abandonAudioFocus(onAudioFocusChangeListener, audioAttributes);
    }

    @Override // android.support.car.media.CarAudioManager
    public CarAudioRecord createCarAudioRecord(int i) throws SecurityException, CarNotConnectedException {
        if (i < getAudioRecordMinBufferSize() || i > getAudioRecordMaxBufferSize()) {
            throw new IllegalArgumentException("Bad bufferSize value");
        }
        return new CarAudioRecordEmbedded(AUDIO_RECORD_FORMAT, i);
    }

    @Override // android.support.car.media.CarAudioManager
    public AudioAttributes getAudioAttributesForCarUsage(int i) throws CarNotConnectedException {
        try {
            return this.mManager.getAudioAttributesForCarUsage(i);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.media.CarAudioManager
    public AudioFormat getAudioRecordAudioFormat() throws CarNotConnectedException {
        return AUDIO_RECORD_FORMAT;
    }

    @Override // android.support.car.media.CarAudioManager
    public int getAudioRecordMaxBufferSize() throws CarNotConnectedException {
        return Math.max(getAudioRecordMinBufferSize(), 524288);
    }

    @Override // android.support.car.media.CarAudioManager
    public int getAudioRecordMinBufferSize() throws CarNotConnectedException {
        AudioFormat audioFormat = AUDIO_RECORD_FORMAT;
        return AudioRecord.getMinBufferSize(SAMPLING_RATE, audioFormat.getChannelMask(), audioFormat.getEncoding());
    }

    @Override // android.support.car.media.CarAudioManager
    public boolean isAudioRecordSupported() throws CarNotConnectedException {
        return true;
    }

    @Override // android.support.car.media.CarAudioManager
    public boolean isMediaMuted() throws CarNotConnectedException {
        try {
            return this.mManager.isMediaMuted();
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.CarManagerBase
    public void onCarDisconnected() {
    }

    @Override // android.support.car.media.CarAudioManager
    public int requestAudioFocus(AudioManager.OnAudioFocusChangeListener onAudioFocusChangeListener, AudioAttributes audioAttributes, int i) throws CarNotConnectedException, IllegalArgumentException {
        try {
            return this.mManager.requestAudioFocus(onAudioFocusChangeListener, audioAttributes, i, 0);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.media.CarAudioManager
    public int requestAudioFocus(AudioManager.OnAudioFocusChangeListener onAudioFocusChangeListener, AudioAttributes audioAttributes, int i, int i2) throws CarNotConnectedException, IllegalArgumentException {
        try {
            return this.mManager.requestAudioFocus(onAudioFocusChangeListener, audioAttributes, i, i2);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }

    @Override // android.support.car.media.CarAudioManager
    public boolean setMediaMute(boolean z) throws CarNotConnectedException {
        try {
            return this.mManager.setMediaMute(z);
        } catch (android.car.CarNotConnectedException e) {
            throw new CarNotConnectedException(e);
        }
    }
}
