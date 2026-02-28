package servlet;

import entity.User;
import enums.Role;
import enums.Status;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.UserService;
import service.UserServiceImpl;

import java.io.IOException;
@WebServlet("/registerUser")
public class UserRegisterServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String city = req.getParameter("city");
        String state = req.getParameter("state");
        String pincode = req.getParameter("pincode");
        String address = req.getParameter("address");
        Role role = Role.USER;
        Status status = Status.ACTIVE;

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPassword(password);
        user.setCity(city);
        user.setState(state);
        user.setPincode(pincode);
        user.setAddress(address);
        user.setRole(role);
        user.setStatus(status);

        UserService service=new UserServiceImpl();
        service.saveUser(user);
        resp.sendRedirect("userLogin.jsp");
    }
}
