import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.net.Socket;
import java.util.Scanner;
import data.Packet;

public class ClientSerializeSec {
	public static void main(String[] args) throws Exception {
		new ClientSerializeSec();
	}

	public ClientSerializeSec() throws Exception {
        Scanner sc = new Scanner(System.in);
		String set_ip = sc.nextLine();
		Socket socket = new Socket(set_ip, 6000);
		
		ObjectOutputStream outStream = new ObjectOutputStream(socket.getOutputStream());
	    ObjectInputStream inStream = new ObjectInputStream(socket.getInputStream());
	    
		String command = sc.nextLine();
		sc.close();
		
	    Packet packet = new Packet(command);
	    outStream.writeObject(packet);
	    
	    Packet recvPacket = (Packet)inStream.readObject();
	    System.out.println(recvPacket.message);
	    
	    outStream.close();
	    socket.close();
	};
}
