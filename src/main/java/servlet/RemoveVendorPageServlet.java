package servlet;

import entity.Vendor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.VendorService;
import service.VendorServiceImpl;

import java.io.IOException;
import java.util.List;

@WebServlet("/removeVendorPage")
public class RemoveVendorPageServlet extends HttpServlet {
    private VendorService vendorService = new VendorServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Only active vendors
        List<Vendor> vendors = vendorService.getAllVendors();
        req.setAttribute("vendors", vendors);
        req.getRequestDispatcher("removeVendor.jsp").forward(req, resp);
    }
}
