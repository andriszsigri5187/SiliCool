package hu.andris.silicool;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.widget.Toast;

/** A telepítő válasza: a megerősítő ablakot megnyitja, a hibát megmutatja. */
public class UpdateReceiver extends BroadcastReceiver {
    @Override public void onReceive(Context c, Intent i) {
        int st = i.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        if (st == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            Intent conf = (Intent) i.getParcelableExtra(Intent.EXTRA_INTENT);
            if (conf != null) {
                conf.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(conf);
            }
        } else if (st != PackageInstaller.STATUS_SUCCESS) {
            Toast.makeText(c, L.s("Nem sikerült telepíteni. Engedélyezd a SiliCoolnak az ismeretlen forrású telepítést, aztán próbáld újra.", "Install failed. Allow SiliCool to install unknown apps, then try again."), Toast.LENGTH_LONG).show();
        }
    }
}
