package servlet;

import enums.Status;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.VendorService;
import service.VendorServiceImpl;

import java.io.IOException;

@WebServlet("/rejectVendor")
public class RejectVendorServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int vendorId = Integer.parseInt(request.getParameter("id"));

        VendorService dao = new VendorServiceImpl();
        dao.updateVendorStatus(vendorId, Status.BLOCKED);

        response.sendRedirect("adminVendorApproval");
    }
}