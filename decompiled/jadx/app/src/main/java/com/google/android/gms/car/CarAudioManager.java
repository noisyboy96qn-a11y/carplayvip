package com.google.android.gms.car;

/* JADX INFO: loaded from: classes.dex */
public interface CarAudioManager {
    CarAudioRecord createCarAudioRecord(int i, int i2, int i3) throws CarNotConnectedException, CarNotSupportedException, SecurityException;

    CarAudioConfig[] getAudioRecordConfigurations(int i) throws CarNotConnectedException, CarNotSupportedException;

    int getAudioRecordMinBufferSize(int i, int i2) throws CarNotConnectedException, CarNotSupportedException;

    int[] getAudioRecordStreams() throws CarNotConnectedException;

    CarAudioConfig[] getAudioTrackConfigurations(int i) throws CarNotConnectedException, CarNotSupportedException;

    int getAudioTrackMinBufferSize(int i, int i2) throws CarNotConnectedException, CarNotSupportedException;

    int[] getAudioTrackStreams() throws CarNotConnectedException;

    @Deprecated
    CarAudioTrack getCarAudioTrack(int i, int i2, int i3) throws CarNotConnectedException, CarNotSupportedException;

    boolean isAudioRecordStreamSupported(int i) throws CarNotConnectedException;

    boolean isAudioTrackStreamSupported(int i) throws CarNotConnectedException;

    boolean waitForPlayback(long j) throws CarNotConnectedException;

    boolean waitForSilence(long j) throws CarNotConnectedException;
}
