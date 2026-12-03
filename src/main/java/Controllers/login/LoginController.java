package Controllers.login;

import DB.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoginController {

    public boolean checkUserNameAndPassword(String username, String password) {

        String SQL = "SELECT password FROM users WHERE username = ?";

        try {
            Connection connection = DBConnection.getInstance().getConnection();

            PreparedStatement preparedStatement = connection.prepareStatement(SQL);
            preparedStatement.setString(1, username);

            ResultSet resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                String dbPassword = resultSet.getString("password");

                return password.equals(dbPassword);
            }

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return false;
    }
}
