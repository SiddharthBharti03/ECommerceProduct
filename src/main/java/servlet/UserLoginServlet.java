package servlet;

import entity.User;
import enums.Role;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.UserService;
import service.UserServiceImpl;

import java.io.IOException;
@WebServlet("/loginUser")
public class UserLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        UserService service=new UserServiceImpl();
        User user=service.userLogin(email,password);
        if(user != null){

            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            if(user.getRole() == Role.ADMIN){
                resp.sendRedirect("adminDashboard");

            } else if(user.getRole() == Role.USER){
                resp.sendRedirect("userHome.jsp");

            } /*else {
                resp.sendRedirect("vendorHome.jsp");
            }*/

        } else {
            req.setAttribute("error", "Invalid Email or Password");
            req.getRequestDispatcher("userLogin.jsp").forward(req, resp);
        }
    }
}
