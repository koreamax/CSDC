import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.net.Socket;
import java.util.Scanner;
import data.Packet;

public class ClientSerialize {
	public static void main(String[] args) throws Exception {
		new ClientSerialize(args);
	}

	public ClientSerialize(String[] args) throws Exception {
        String set_ip = args[0];
		StringBuilder sb = new StringBuilder();
		for (int i = 1; i < args.length; i++) {
            sb.append(args[i]);
            if (i != args.length - 1) sb.append(" ");
        }
		String command = sb.toString();

		Socket socket = new Socket(set_ip, 5000);
		
		ObjectOutputStream outStream = new ObjectOutputStream(socket.getOutputStream());
	    ObjectInputStream inStream = new ObjectInputStream(socket.getInputStream());
	
	    Packet packet = new Packet(command);
	    outStream.writeObject(packet);
	    
	    Packet recvPacket = (Packet)inStream.readObject();
	    System.out.println(recvPacket.message);
	    
	    outStream.close();
	    socket.close();
	};
}
