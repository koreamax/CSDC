package bbs;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.sql.Statement;

public class BbsDAO {
    private Connection conn;
    private ResultSet rs;

    public BbsDAO() {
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

    public String getDate() {
        String SQL = "SELECT NOW()";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getString(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "";
    }

    public int getNext() {
        String SQL = "SELECT bbs_id FROM user_bbs ORDER BY bbs_id DESC";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) + 1;
            }
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public int write(String bbsTitle, String userID, String bbsContent, Boolean isPrivate) {
        String SQL = "INSERT INTO user_bbs(bbs_id, bbs_title, bbs_userId, bbs_date, bbs_content, is_private) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, getNext());
            pstmt.setString(2, bbsTitle);
            pstmt.setString(3, userID);
            pstmt.setString(4, getDate());
            pstmt.setString(5, bbsContent);
            pstmt.setBoolean(6, isPrivate);
            return pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public ArrayList<Bbs> getList(int pageNumber) {
        String SQL = "SELECT * FROM user_bbs WHERE bbs_id < ? ORDER BY bbs_id DESC LIMIT 10";
        ArrayList<Bbs> list = new ArrayList<Bbs>();
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Bbs bbs = new Bbs();
                bbs.setBbsID(rs.getInt(2));
                bbs.setBbsTitle(rs.getString(3));
                bbs.setUserID(rs.getString(4));
                bbs.setBbsDate(rs.getString(5));
                bbs.setBbsContent(rs.getString(6));
                bbs.setIsPrivate(rs.getBoolean(7));
                list.add(bbs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean nextPage(int pageNumber) {
        String SQL = "SELECT * FROM user_bbs WHERE bbs_id < ?";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
            rs = pstmt.executeQuery();
            if (rs.next()) {
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Bbs getBbs(int bbsID) {
        String SQL = "SELECT * FROM user_bbs WHERE bbs_id = ?";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, bbsID);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Bbs bbs = new Bbs();
                bbs.setBbsID(rs.getInt(2));
                bbs.setBbsTitle(rs.getString(3));
                bbs.setUserID(rs.getString(4));
                bbs.setBbsDate(rs.getString(5));
                bbs.setBbsContent(rs.getString(6));
                bbs.setIsPrivate(rs.getBoolean(7));
                return bbs;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int update(int bbsID, String bbsTitle, String bbsContent, Boolean isPrivate) {
        String SQL = "UPDATE user_bbs SET bbs_title = ?, bbs_content = ?, is_private = ? WHERE bbs_id =?";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setString(1, bbsTitle);
            pstmt.setString(2, bbsContent);
            pstmt.setBoolean(3, isPrivate);
            pstmt.setInt(4, bbsID);
            return pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public ArrayList<Bbs> searchByTitle(String bbsTitle) {
        ArrayList<Bbs> list = new ArrayList<Bbs>();
        String SQL = "SELECT * FROM user_bbs WHERE bbs_title LIKE '%" + bbsTitle;
        try {
            Statement stmt = conn.createStatement();
            rs = stmt.executeQuery(SQL);
           
            while (rs.next()) {
                Bbs bbs = new Bbs();
                bbs.setBbsID(rs.getInt(2));
                bbs.setBbsTitle(rs.getString(3));
                bbs.setUserID(rs.getString(4));
                bbs.setBbsDate(rs.getString(5));
                bbs.setBbsContent(rs.getString(6));
                bbs.setIsPrivate(rs.getBoolean(7));
                list.add(bbs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public int delete(int bbsID) {
        String SQL = "DELETE FROM user_bbs WHERE bbs_id = ?";
        try {
            PreparedStatement pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, bbsID);

            return pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

}
