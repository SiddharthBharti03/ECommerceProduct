package servlet;

import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import service.UserService;
import service.UserServiceImpl;

import java.io.IOException;

@WebServlet("/updateUserProfile")
public class UpdateUserServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User sessionUser = (User) session.getAttribute("user");

        if (sessionUser == null) {
            response.sendRedirect("userLogin.jsp");
            return;
        }

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");
        String address = request.getParameter("address");

        sessionUser.setFullName(fullName);
        sessionUser.setPhone(phone);
        sessionUser.setCity(city);
        sessionUser.setState(state);
        sessionUser.setPincode(pincode);
        sessionUser.setAddress(address);

        userService.updateUser(sessionUser);

        session.setAttribute("user", sessionUser);

        response.sendRedirect("userProfile.jsp");
    }
}