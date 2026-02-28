package servlet;

import entity.Vendor;
import service.VendorService;
import service.VendorServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/removeVendor")
public class RemoveVendorServlet extends HttpServlet {

    private VendorService vendorService = new VendorServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int userId = Integer.parseInt(idParam);
                vendorService.deleteVendor(userId);
            } catch (NumberFormatException e) {
                // Optional: log error or show a message
                e.printStackTrace();
            }
        }
        resp.sendRedirect("removeVendorPage");
    }
}