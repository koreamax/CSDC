package user;

import java.security.spec.AlgorithmParameterSpec;
import java.util.Arrays;
import java.util.Base64;
import java.util.Base64.Decoder;
import java.util.Base64.Encoder;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

public class EncDec {
	static final String secretKey = "0123456789abcdef"; // 비밀키 선언 16바이트
	// ==== [AES 암호화(인코딩) 메소드] ====

	public static byte[] getAES128_Encode(byte[] data) {
		try {
			byte ivBytes[] = new byte[16]; // AES128비트 암호화에서 16바이트는 변할 수 없다
			Arrays.fill(ivBytes, (byte) 0x00); // 배열에 초기값 0으로 삽입 실시

			AlgorithmParameterSpec ivSpec = new IvParameterSpec(ivBytes);
			SecretKeySpec newKey = new SecretKeySpec(secretKey.getBytes("UTF-8"), "AES");
			Cipher cipher = null;
			cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
			cipher.init(Cipher.ENCRYPT_MODE, newKey, ivSpec);
			System.out.println("cipher");
			return cipher.doFinal(data);
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return null;
	}

	// ==== [AES 복호화(디코딩) 메소드] ====
	public static byte[] getAES128_Decode(byte[] data) {
		try {
			byte ivBytes[] = new byte[16]; // AES128비트 암호화에서 16바이트는 변할 수 없다
			Arrays.fill(ivBytes, (byte) 0x00); // 배열에 초기값 0으로 삽입 실시

			AlgorithmParameterSpec ivSpec = new IvParameterSpec(ivBytes);
			SecretKeySpec newKey = new SecretKeySpec(secretKey.getBytes("UTF-8"), "AES");

			Cipher cipher = null;

			cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");

			cipher.init(Cipher.DECRYPT_MODE, newKey, ivSpec);

			return cipher.doFinal(data);
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return null;
	}

}