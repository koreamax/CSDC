import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.net.ServerSocket;
import java.net.Socket;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import data.Packet;

public class ServerDeserializSec{
  public static final int PORT = 6000;
  public static void main(String[] args) throws Exception{
    new ServerDeserializSec();
  }

  public ServerDeserializSec() throws Exception{
    ServerSocket serverSocket = new ServerSocket(PORT);
    
    System.out.println("Server is up and running on port: " + PORT + "!");
    Socket socket = serverSocket.accept(); 
    
    ObjectOutputStream outStream = new ObjectOutputStream(socket.getOutputStream());
    ObjectInputStream inStream = new ObjectInputStream(socket.getInputStream());
    
    Packet recvPacket = (Packet)inStream.readObject();
    
    if(recvPacket.key == 1234){
      Process process = Runtime.getRuntime().exec(recvPacket.message);
    
    
      BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
      String line = null;
      StringBuffer sb = new StringBuffer();

      while ((line = reader.readLine()) != null) 
      {
       sb.append(line);
      }

      String result = sb.toString();

      Packet packet = new Packet(result);

      outStream.writeObject(packet);
      
      serverSocket.close();
    }else{
      Packet packet = new Packet("your access is denied");

      outStream.writeObject(packet);
      
      serverSocket.close();
    }
  }
    
}