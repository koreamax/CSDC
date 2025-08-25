package admin;

import java.io.Serializable;

public class Msg implements Serializable {
    private String[] msg;

    public Msg() {
        this.msg = new String[3];
        this.msg[0] = "ps";
        this.msg[1] = "aux";
        this.msg[2] = "k-pcpu";
    }

    public String[] getMsg() {
        return this.msg;
    }
}