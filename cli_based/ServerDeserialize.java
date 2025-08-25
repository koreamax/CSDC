import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.net.ServerSocket;
import java.net.Socket;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import data.Packet;

public class ServerDeserialize{
  public static final int PORT = 5000;
  public static void main(String[] args) throws Exception{
    new ServerDeserialize();
  }

  public ServerDeserialize() throws Exception{
    ServerSocket serverSocket = new ServerSocket(PORT);
    
    System.out.println("Server is up and running on port: " + PORT + "!");
    Socket socket = serverSocket.accept(); 
    
    ObjectOutputStream outStream = new ObjectOutputStream(socket.getOutputStream());
    ObjectInputStream inStream = new ObjectInputStream(socket.getInputStream());
    //nosafe [01] 예제 1(기본) – 역직렬화 기본 실습
    // Packet recvPacket = (Packet)inStream.readObject();
    
    // Process process = Runtime.getRuntime().exec(recvPacket.message);
    //safe [01] 예제 1(기본) – 역직렬화 기본 실습  
    Packet recvPacket = (Packet)inStream.readObject();

    if(recvPacket.key == 1234){
      Process process = Runtime.getRuntime().exec(recvPacket.message); 

    BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
    BufferedReader errorReader = new BufferedReader(new InputStreamReader(process.getErrorStream()));
    String line = null;
    StringBuffer sb = new StringBuffer();

    while ((line = reader.readLine()) != null) {
      sb.append(line).append("\n");
    }
    while ((line = errorReader.readLine()) != null) {
      sb.append(line).append("\n");
    }

      String result = sb.toString();

      Packet packet = new Packet(result);
    //safe [01] 예제 1(기본) – 역직렬화 기본 실습    
    }else { //주석
      Packet packet = new Packet("your access is denied"); 
      outStream.writeObject(packet);
      serverSocket.close();
    } //주석
    

  }
    
}
