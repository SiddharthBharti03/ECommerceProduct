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

@WebServlet("/approveVendor")
public class ApproveVendorServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String action = req.getParameter("action");

        VendorService service = new VendorServiceImpl();

        if ("approve".equals(action)) {
            service.updateVendorStatus(id, Status.ACTIVE);
        } else if ("reject".equals(action)) {
            service.updateVendorStatus(id, Status.BLOCKED);
        }

        resp.sendRedirect("adminVendorApproval");
    }
}
