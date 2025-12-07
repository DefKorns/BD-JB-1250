package org.bdj.sandbox;

import javax.microedition.xlet.Xlet;
import javax.microedition.xlet.XletContext;
import javax.microedition.xlet.XletStateChangeException;

public class Dummy implements Xlet {

    public void initXlet(XletContext ctx) throws XletStateChangeException {}

    public void startXlet() throws XletStateChangeException {}

    public void pauseXlet() {}

    public void destroyXlet(boolean unconditional) throws XletStateChangeException {}

}
