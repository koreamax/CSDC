package user;

import user.User;
import user.EncDec;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import java.util.ArrayList;

import java.io.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.PrintWriter;

@WebServlet("/register")
public class UserDAO extends HttpServlet {
	private static final long serialVersionUID = 22312345123L;

	private Connection conn;
	private PreparedStatement pstmt;
	private ResultSet rs;
	private Statement stmt;

	public UserDAO() {
		try {
			String dbURL = "jdbc:mysql://localhost:3306/user?serverTimezone=UTC";
			String dbID = "user";
			String dbPassword = "1234";
			Class.forName("com.mysql.jdbc.Driver");
			conn = DriverManager.getConnection(dbURL, dbID, dbPassword);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		byte[] bytes = new byte[1024 * 1024];
		InputStream is = request.getInputStream();

		int nRead = 1;
		int nTotalRead = 0;
		while (nRead > 0) {
			nRead = is.read(bytes, nTotalRead, bytes.length - nTotalRead);
			if (nRead > 0)
				nTotalRead = nTotalRead + nRead;
		}

		User user = (User) Serialization.deserialize(bytes);
		int ret = this.register(user);
		response.setStatus(ret);
	}

	public int login(String userID, String userPassword) {
		String SQL = "SELECT user_password FROM user_tb WHERE user_id = '" + userID + "'";
		try {
			stmt = conn.createStatement();
			rs = stmt.executeQuery(SQL);

			if (rs.next()) {
				if (rs.getString(1).contentEquals(userPassword)) {
					return 1;
				} else
					return 0;
			}
			return -1;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return -2;
	}

	public int register(User user) {
		// String SQL = "INSERT INTO user_tb VALUES("+ "'"+ user.getUserID() + "'"+","+
		// "'" + user.getUserPassword() + "'"+","+ "'" + user.getUserName() + "'"+","+
		// "'" + user.getUserGender() + "'"+","+ "'" + user.getUserEmail() + "'"+")";
		String SQL = "INSERT INTO user_tb(user_id, user_password, user_name, user_gender, user_email) VALUES ('"
				+ user.getUserID() + "', '" + user.getUserPassword() + "', '" + user.getUserName() + "', '"
				+ user.getUserGender() + "', '" + user.getUserEmail() + "')";
		// String SQL = "INSERT INTO user_bbs VALUES( ?, ?, ?, ?, ?)";
		try {
			stmt = conn.createStatement();
			// rs = stmt.executeQuery(SQL);
			// pstmt = conn.prepareStatement(SQL);
			// pstmt.setString(1, user.getUserID());
			// pstmt.setString(2, user.getUserPassword());
			// pstmt.setString(3, user.getUserName());
			// pstmt.setString(4, user.getUserGender());
			// pstmt.setString(5, user.getUserEmail());
			System.out.println("executeupdate_before");
			// return pstmt.executeUpdate();
			return stmt.executeUpdate(SQL);
		} catch (Exception e) {
			System.out.println("exeption");
			e.printStackTrace();
		}
		return -1;
	}

	// 여기부터
	public int getNext() {
		String SQL = "SELECT id FROM user_tb ORDER BY id DESC";
		try {
			// PreparedStatement pstmt = conn.prepareStatement(SQL);
			// rs = pstmt.executeQuery();
			Statement stmt = conn.createStatement();
			rs = stmt.executeQuery(SQL);
			if (rs.next()) {
				return rs.getInt(1) + 1;
			}
			return 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return -1;
	}

	public ArrayList<User> getList(int pageNumber) {
		String SQL = "SELECT * FROM user_tb WHERE id < ? ORDER BY id DESC LIMIT 10";
		ArrayList<User> list = new ArrayList<User>();
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
			rs = pstmt.executeQuery();
			while (rs.next()) {
				User user = new User();
				user.setID(rs.getInt(1));
				user.setUserID(rs.getString(2));
				user.setUserPassword(rs.getString(3));
				user.setUserName(rs.getString(4));
				user.setUserGender(rs.getString(5));
				user.setUserEmail(rs.getString(6));
				list.add(user);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public User getUser(int userNUM) {
		String SQL = "SELECT * FROM user_tb WHERE id = ?";
		// String SQL = "SELECT * FROM user_bbs WHERE bbs_id = " + bbsID;
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			// Statement stmt = conn.createStatement();
			pstmt.setInt(1, userNUM);
			rs = pstmt.executeQuery();
			/*
			 * if (rs.next()) {
			 * Bbs bbs = new Bbs();
			 * bbs.setBbsID(rs.getInt(1));
			 * bbs.setBbsTitle(rs.getString(2));
			 * bbs.setUserID(rs.getString(3));
			 * bbs.setBbsDate(rs.getString(4));
			 * bbs.setBbsContent(rs.getString(5));
			 * bbs.setBbsAvailable(rs.getInt(6));
			 * return bbs;
			 * }
			 */

			if (rs.next()) {
				User user = new User();
				user.setID(rs.getInt(1));
				user.setUserID(rs.getString(2));
				user.setUserPassword(rs.getString(3));
				user.setUserName(rs.getString(4));
				user.setUserGender(rs.getString(5));
				user.setUserEmail(rs.getString(6));
				return user;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	// 여기까지 추가

}
