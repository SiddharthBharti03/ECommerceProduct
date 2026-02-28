package servlet;

import entity.User;
import entity.Vendor;
import enums.Status;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import service.UserService;
import service.UserServiceImpl;
import service.VendorService;
import service.VendorServiceImpl;

import java.io.IOException;

@WebServlet("/vendorLogin")
public class VendorLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserService userService = new UserServiceImpl();
        VendorService vendorService = new VendorServiceImpl();

        // Check if admin login
        User user = userService.userLogin(email, password);
        if(user != null) {
            req.getSession().setAttribute("user", user);
            resp.sendRedirect("adminDashboard");
            return;
        }

        // Check vendor login
        Vendor vendor = vendorService.vendorLogin(email, password);
        if(vendor != null) {

            if(vendor.getStatus() == Status.PENDING){
                // Set error message and forward back to login page
                req.setAttribute("error", "Your account is pending approval. Please wait.");
                req.getRequestDispatcher("vendorLogin.jsp").forward(req, resp);
                return;
            }

            if(vendor.getStatus() == Status.BLOCKED){
                req.setAttribute("error", "Your account has been rejected. Contact support.");
                req.getRequestDispatcher("vendorLogin.jsp").forward(req, resp);
                return;
            }

            // Approved vendor
            req.getSession().setAttribute("vendor", vendor);
            resp.sendRedirect("vendorHome.jsp");
            return;
        }

        // Invalid credentials
        req.setAttribute("error", "Invalid email or password.");
        req.getRequestDispatcher("vendorLogin.jsp").forward(req, resp);
    }
}