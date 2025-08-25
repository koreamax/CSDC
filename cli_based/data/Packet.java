package data;
import java.io.Serializable;

public class Packet implements Serializable{
	public String message;
	public int key;
	StringBuffer result;
	
	public Packet(String message, int key){
		this.message = message;
		this.key = key;
	}
	public Packet(String message) {
		this.message = message;
	}
}
