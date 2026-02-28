package service;

import entity.User;

import java.util.List;

public interface UserService {
    public void saveUser(User user);
    User userLogin(String email, String password);
    int getTotalUsers();

    void deleteUser(int userId);
    List<User> getAllUsers();
    void updateUser(User user);
}
