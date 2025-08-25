package member;

import java.io.Console;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.Statement;

public class MemberDAO {

	public int checkUser(String id, String pass) throws SQLException {
		int check = -1;

		String DB_URL = "jdbc:mysql://localhost/test";

		String DB_USER = "user";

		String DB_PASSWORD = "1234";

		Connection conn;

		PreparedStatement pstmt;

		Statement stmt;

		ResultSet rs;

		try {
			Class.forName("com.mysql.jdbc.Driver");
			conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
			String sql = "select * from user where username='" + id + "' and password='" + pass + "'";
			stmt = conn.createStatement();
			rs = stmt.executeQuery(sql);
			if (rs.next()) {
				check = 1;
			} else {
				check = 0;

			}
		} catch (Exception e) {
		}
		return check;
	}

}
