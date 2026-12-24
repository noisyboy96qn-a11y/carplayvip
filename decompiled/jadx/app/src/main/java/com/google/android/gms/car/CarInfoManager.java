package com.google.android.gms.car;

/* JADX INFO: loaded from: classes.dex */
public interface CarInfoManager {

    public interface CarInfo {
        String getDisplayName();

        int getDriverPosition();

        String getHeadUnitMake();

        String getHeadUnitModel();

        int getHeadUnitProtocolMajorVersionNumber();

        int getHeadUnitProtocolMinorVersionNumber();

        String getHeadUnitSoftwareBuild();

        String getHeadUnitSoftwareVersion();

        String getManufacturer();

        String getModel();

        String getModelYear();

        String getNickname();

        String getVehicleId();

        boolean isCanPlayNativeMediaDuringVr();

        boolean isHideBatteryLevel();

        boolean isHidePhoneSignal();

        boolean isHideProjectedClock();
    }

    public interface CarUiInfo {
        int[] getTouchpadDimensions();

        int getTouchscreenType();

        boolean hasDpad();

        boolean hasRotaryController();

        boolean hasSearchButton();

        boolean hasTouchpadForUiNavigation();

        boolean hasTouchscreen();

        boolean isTouchpadUiAbsolute();
    }

    CarInfo loadCarInfo() throws CarNotConnectedException;

    CarUiInfo loadCarUiInfo() throws CarNotConnectedException;
}
