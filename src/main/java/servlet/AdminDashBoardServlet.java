package servlet;

import entity.Vendor;
import jakarta.servlet.RequestDispatcher;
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
import java.util.List;

@WebServlet("/adminDashboard")
public class AdminDashBoardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UserService service = new UserServiceImpl();
        VendorService vendorService = new VendorServiceImpl();

        request.setAttribute("totalUsers", service.getTotalUsers());
        request.setAttribute("totalVendors", vendorService.getTotalVendors());
        request.setAttribute("pendingVendors", vendorService.getPendingVendorCount());
        request.setAttribute("approvedVendors", vendorService.getApprovedVendorCount());
        request.setAttribute("vendors", vendorService.getRecentVendors());

        request.getRequestDispatcher("adminDashboard.jsp")
                .forward(request, response);
    }
}
