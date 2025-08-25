package payment;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BoxPriceRetriever {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/user?serverTimezone=UTC";
    private static final String DB_USERNAME = "user";
    private static final String DB_PASSWORD = "1234";

    public static double[] getBoxPrices() {
        double[] boxPrices = new double[7]; // 가격 테이블 크기에 맞게 배열 생성

        try {
            // 1. JDBC 드라이버 로드
            Class.forName("com.mysql.jdbc.Driver");

            // 2. DB 연결
            Connection conn = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);

            // 3. PreparedStatement 생성
            String query = "SELECT price FROM BoxPrices ORDER BY box_size";
            PreparedStatement statement = conn.prepareStatement(query);

            // 4. 쿼리 실행
            ResultSet resultSet = statement.executeQuery();

            // 5. 결과 처리
            int index = 0;
            while (resultSet.next()) {
                double price = resultSet.getDouble("price");
                boxPrices[index] = price;
                index++;
            }

            // 6. 연결 해제
            resultSet.close();
            statement.close();
            conn.close();
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return boxPrices;
    }
}
