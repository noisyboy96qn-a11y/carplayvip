package com.otonoj1301.ytcar.core;

import com.android.tools.r8.RecordTag;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class VoiceCommand extends RecordTag {
    private final long milliseconds;
    private final String text;
    private final Type type;

    public enum Type {
        OPEN_YOUTUBE,
        OPEN_WEB,
        SEARCH_YOUTUBE,
        PLAY,
        PAUSE,
        SEEK_RELATIVE,
        SEEK_ABSOLUTE,
        BACK,
        FULLSCREEN
    }

    private /* synthetic */ boolean $record$equals(Object obj) {
        if (!(obj instanceof VoiceCommand)) {
            return false;
        }
        VoiceCommand voiceCommand = (VoiceCommand) obj;
        return this.milliseconds == voiceCommand.milliseconds && Objects.equals(this.type, voiceCommand.type) && Objects.equals(this.text, voiceCommand.text);
    }

    private /* synthetic */ Object[] $record$getFieldsAsObjects() {
        return new Object[]{this.type, this.text, Long.valueOf(this.milliseconds)};
    }

    public VoiceCommand(Type type, String text, long milliseconds) {
        this.type = type;
        this.text = text;
        this.milliseconds = milliseconds;
    }

    public final boolean equals(Object obj) {
        return $record$equals(obj);
    }

    public final int hashCode() {
        return VoiceCommand$$ExternalSyntheticRecord0.m(this.milliseconds, this.type, this.text);
    }

    public long milliseconds() {
        return this.milliseconds;
    }

    public String text() {
        return this.text;
    }

    public final String toString() {
        return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), VoiceCommand.class, "type;text;milliseconds");
    }

    public Type type() {
        return this.type;
    }

    public static VoiceCommand of(Type type) {
        return new VoiceCommand(type, "", 0L);
    }
}
