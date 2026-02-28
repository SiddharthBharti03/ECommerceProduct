package servlet;

import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.UserService;
import service.UserServiceImpl;

import java.io.IOException;
import java.util.List;

@WebServlet("/removeUserPage")
public class RemoveUserPageServlet extends HttpServlet {
    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Fetch all users except admins
        List<User> users = userService.getAllUsers();
        users.removeIf(u -> u.getRole() != null && u.getRole().name().equals("ADMIN")); // remove admins from list

        // Set users as request attribute
        req.setAttribute("users", users);

        // Forward to JSP
        req.getRequestDispatcher("removeUser.jsp").forward(req, resp);
    }

}
