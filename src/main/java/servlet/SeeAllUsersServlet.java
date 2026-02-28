package servlet;

import entity.User;
import enums.Role;
import service.UserService;
import service.UserServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/seeAllUsers")
public class SeeAllUsersServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<User> allUsers = userService.getAllUsers();

        // Filter only users with role USER
        List<User> users = allUsers.stream()
                .filter(u -> u.getRole() == Role.USER)
                .collect(Collectors.toList());

        req.setAttribute("users", users);
        req.getRequestDispatcher("seeAllUsers.jsp").forward(req, resp);
    }
}