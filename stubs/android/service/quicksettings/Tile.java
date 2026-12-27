package android.service.quicksettings;
/** Compile-only stub (API 24+), used by build.sh because its platform jar is API 23. Never packaged. */
public final class Tile {
    public static final int STATE_UNAVAILABLE = 0, STATE_INACTIVE = 1, STATE_ACTIVE = 2;
    public void setState(int s) { }
    public void setLabel(CharSequence c) { }
    public void setSubtitle(CharSequence c) { }
    public void updateTile() { }
}
