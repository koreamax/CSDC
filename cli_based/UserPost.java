import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import java.io.*;
import user.User;

public class UserPost {

  public static void main(String[] args) {

	User user = new User();
	user.setUserID("attacker");
	user.setUserPassword("1234");
	user.setUserGender("123");
	user.setUserEmail("hack22asdadd");

	ByteArrayOutputStream ba = new ByteArrayOutputStream();
	try {		
		new ObjectOutputStream(ba).writeObject(user);;
	} catch (IOException e) {
		throw new IllegalArgumentException(e);
	}
	byte[] data = ba.toByteArray();

	try {
		//ip 
			URL url = new URL("http://192.168.56.101:8080/register");
			HttpURLConnection conn = (HttpURLConnection)url.openConnection();
			conn.setRequestMethod("POST");
			conn.setDoOutput(true);

			conn.setRequestProperty("content-type", "multipart/form-data");

			OutputStream out = conn.getOutputStream();
				
			out.write(data);

			out.close();
         int code = conn.getResponseCode();
         if(code == 1){ code = 200; }
         System.out.println("코드 : " + code);
			conn.disconnect();

	} catch (Exception e) {
		e.printStackTrace();
	}
	}
}
