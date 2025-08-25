package payment;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class PaymentHistoryDAO {
    private Connection connection;

    // 생성자
    public PaymentHistoryDAO() {
        try {
            String dbURL = "jdbc:mysql://localhost:3306/user?serverTimezone=UTC";
            String dbID = "user";
            String dbPassword = "1234";
            Class.forName("com.mysql.jdbc.Driver");
            this.connection = DriverManager.getConnection(dbURL, dbID, dbPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 결제 내역 추가
    public void addPaymentHistory(String paymentMethod, int amount) throws SQLException {
        String query = "INSERT INTO PaymentHistory (paymentMethod, amount) VALUES (?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, paymentMethod);
            statement.setInt(2, amount);
            statement.executeUpdate();
        }
    }

    // 특정 주문 ID로 결제 내역 조회
    public PaymentHistory getPaymentHistoryByOrderId(int orderId) throws SQLException {
        String query = "SELECT orderId, paymentMethod, amount, date FROM PaymentHistory WHERE orderId = ?";
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, orderId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    String paymentMethod = resultSet.getString("paymentMethod");
                    int amount = resultSet.getInt("amount");
                    Date date = resultSet.getDate("date");

                    return new PaymentHistory(orderId, paymentMethod, amount, date);
                }
            }
        }
        return null;
    }

    // 결제 내역 조회
    public List<PaymentHistory> getPaymentHistories() throws SQLException {
        List<PaymentHistory> paymentHistories = new ArrayList<>();
        String query = "SELECT orderId, paymentMethod, amount, date FROM PaymentHistory";
        try (PreparedStatement statement = connection.prepareStatement(query);
                ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                int orderId = resultSet.getInt("orderId");
                String paymentMethod = resultSet.getString("paymentMethod");
                int amount = resultSet.getInt("amount");
                Date date = resultSet.getDate("date");

                PaymentHistory paymentHistory = new PaymentHistory(orderId, paymentMethod, amount, date);
                paymentHistories.add(paymentHistory);
            }
        }
        return paymentHistories;
    }

    // 결제 내역 수정
    public void updatePaymentHistory(PaymentHistory paymentHistory) throws SQLException {
        String query = "UPDATE PaymentHistory SET paymentMethod = ?, amount = ?, date = ? WHERE orderId = ?";
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, paymentHistory.getPaymentMethod());
            statement.setInt(2, paymentHistory.getAmount());
            statement.setDate(3, new java.sql.Date(paymentHistory.getDate().getTime()));
            statement.setInt(4, paymentHistory.getOrderId());
            statement.executeUpdate();
        }
    }

    // 결제 내역 삭제
    public void deletePaymentHistory(int orderId) throws SQLException {
        String query = "DELETE FROM PaymentHistory WHERE orderId = ?";
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, orderId);
            statement.executeUpdate();
        }
    }
}