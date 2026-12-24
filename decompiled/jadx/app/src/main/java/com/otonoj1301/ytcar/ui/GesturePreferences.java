package com.otonoj1301.ytcar.ui;

import android.content.Context;
import android.content.SharedPreferences;
import com.android.tools.r8.RecordTag;
import com.otonoj1301.ytcar.R;
import com.otonoj1301.ytcar.core.VoiceCommand$$ExternalSyntheticRecord0;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class GesturePreferences {
    public static final int DOWN = 1;
    public static final int LEFT = 2;
    public static final String NONE = "none";
    public static final int RIGHT = 3;
    private static final String STORE = "gesture_settings";
    public static final int TAP = -1;
    public static final int UP = 0;
    public static final String PLAY_PAUSE = "play_pause";
    public static final String VIDEO_PREVIOUS = "video_previous";
    public static final String VIDEO_NEXT = "video_next";
    public static final String FULL_VIEW_ENTER = "full_view_enter";
    public static final String FULL_VIEW_EXIT = "full_view_exit";
    public static final String FULL_VIEW_TOGGLE = "full_view_toggle";
    public static final String BOOKMARK_PREVIOUS = "bookmark_previous";
    public static final String BOOKMARK_NEXT = "bookmark_next";
    public static final String VOICE_SEARCH = "voice_search";
    public static final String BACK = "back";
    public static final String FORWARD_OR_NEXT = "forward_or_next";
    public static final String SCRUB = "scrub";
    public static final String RELOAD = "reload";
    public static final String SCROLL_TOP = "scroll_top";
    public static final String SHOW_SITES = "show_tabs";
    public static final Action[] ACTIONS = {new Action("none", R.string.gesture_action_none), new Action(PLAY_PAUSE, R.string.gesture_action_play_pause), new Action(VIDEO_PREVIOUS, R.string.gesture_action_video_previous), new Action(VIDEO_NEXT, R.string.gesture_action_video_next), new Action(FULL_VIEW_ENTER, R.string.gesture_action_full_view_enter), new Action(FULL_VIEW_EXIT, R.string.gesture_action_full_view_exit), new Action(FULL_VIEW_TOGGLE, R.string.gesture_action_full_view_toggle), new Action(BOOKMARK_PREVIOUS, R.string.gesture_action_bookmark_previous), new Action(BOOKMARK_NEXT, R.string.gesture_action_bookmark_next), new Action(VOICE_SEARCH, R.string.gesture_action_voice_search), new Action(BACK, R.string.gesture_action_back), new Action(FORWARD_OR_NEXT, R.string.gesture_action_forward_or_next), new Action(SCRUB, R.string.gesture_action_scrub), new Action(RELOAD, R.string.gesture_action_reload), new Action(SCROLL_TOP, R.string.gesture_action_scroll_top), new Action(SHOW_SITES, R.string.gesture_action_show_sites)};
    public static final Gesture[] GESTURES = {new Gesture("tap_single", R.string.gesture_tap_single, PLAY_PAUSE, 0, -1), new Gesture("tap_double", R.string.gesture_tap_double, VOICE_SEARCH, 0, -1), new Gesture("swipe_1_up", R.string.gesture_swipe_1_up, FULL_VIEW_ENTER, 1, 0), new Gesture("swipe_1_down", R.string.gesture_swipe_1_down, FULL_VIEW_EXIT, 1, 1), new Gesture("swipe_1_left", R.string.gesture_swipe_1_left, SCRUB, 1, 2), new Gesture("swipe_1_right", R.string.gesture_swipe_1_right, SCRUB, 1, 3), new Gesture("swipe_2_up", R.string.gesture_swipe_2_up, FULL_VIEW_ENTER, 2, 0), new Gesture("swipe_2_down", R.string.gesture_swipe_2_down, FULL_VIEW_EXIT, 2, 1), new Gesture("swipe_2_left", R.string.gesture_swipe_2_left, VIDEO_PREVIOUS, 2, 2), new Gesture("swipe_2_right", R.string.gesture_swipe_2_right, FORWARD_OR_NEXT, 2, 3), new Gesture("swipe_3_up", R.string.gesture_swipe_3_up, "none", 3, 0), new Gesture("swipe_3_down", R.string.gesture_swipe_3_down, "none", 3, 1), new Gesture("swipe_3_left", R.string.gesture_swipe_3_left, "none", 3, 2), new Gesture("swipe_3_right", R.string.gesture_swipe_3_right, "none", 3, 3)};

    public static final class Action extends RecordTag {
        private final String id;
        private final int labelRes;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Action)) {
                return false;
            }
            Action action = (Action) obj;
            return this.labelRes == action.labelRes && Objects.equals(this.id, action.id);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.id, Integer.valueOf(this.labelRes)};
        }

        public Action(String id, int labelRes) {
            this.id = id;
            this.labelRes = labelRes;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m(this.labelRes, this.id);
        }

        public String id() {
            return this.id;
        }

        public int labelRes() {
            return this.labelRes;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Action.class, "id;labelRes");
        }
    }

    public static final class Gesture extends RecordTag {
        private final String defaultAction;
        private final int direction;
        private final int fingers;
        private final String key;
        private final int labelRes;

        private /* synthetic */ boolean $record$equals(Object obj) {
            if (!(obj instanceof Gesture)) {
                return false;
            }
            Gesture gesture = (Gesture) obj;
            return this.labelRes == gesture.labelRes && this.fingers == gesture.fingers && this.direction == gesture.direction && Objects.equals(this.key, gesture.key) && Objects.equals(this.defaultAction, gesture.defaultAction);
        }

        private /* synthetic */ Object[] $record$getFieldsAsObjects() {
            return new Object[]{this.key, Integer.valueOf(this.labelRes), this.defaultAction, Integer.valueOf(this.fingers), Integer.valueOf(this.direction)};
        }

        public Gesture(String key, int labelRes, String defaultAction, int fingers, int direction) {
            this.key = key;
            this.labelRes = labelRes;
            this.defaultAction = defaultAction;
            this.fingers = fingers;
            this.direction = direction;
        }

        public String defaultAction() {
            return this.defaultAction;
        }

        public int direction() {
            return this.direction;
        }

        public final boolean equals(Object obj) {
            return $record$equals(obj);
        }

        public int fingers() {
            return this.fingers;
        }

        public final int hashCode() {
            return VoiceCommand$$ExternalSyntheticRecord0.m(this.labelRes, this.fingers, this.direction, this.key, this.defaultAction);
        }

        public String key() {
            return this.key;
        }

        public int labelRes() {
            return this.labelRes;
        }

        public final String toString() {
            return VoiceCommand$$ExternalSyntheticRecord0.m($record$getFieldsAsObjects(), Gesture.class, "key;labelRes;defaultAction;fingers;direction");
        }
    }

    private GesturePreferences() {
    }

    public static SharedPreferences store(Context context) {
        return context.getSharedPreferences(STORE, 0);
    }

    public static String action(Context context, Gesture gesture) {
        String string = store(context).getString(gesture.key(), gesture.defaultAction());
        return actionIndex(string) >= 0 ? string : gesture.defaultAction();
    }

    public static void setAction(Context context, Gesture gesture, String str) {
        if (actionIndex(str) < 0) {
            str = gesture.defaultAction();
        }
        store(context).edit().putString(gesture.key(), str).apply();
    }

    public static int actionIndex(String str) {
        int i = 0;
        while (true) {
            Action[] actionArr = ACTIONS;
            if (i >= actionArr.length) {
                return -1;
            }
            if (actionArr[i].id().equals(str)) {
                return i;
            }
            i++;
        }
    }

    public static void reset(Context context) {
        store(context).edit().clear().apply();
    }
}
