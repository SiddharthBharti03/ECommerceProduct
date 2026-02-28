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
import java.util.List;

@WebServlet("/seeAllVendors")
public class SeeAllVendorsServlet extends HttpServlet {

    private VendorService vendorService = new VendorServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Vendor> vendors = vendorService.getAllVendors();
        req.setAttribute("vendors", vendors);
        req.getRequestDispatcher("seeAllVendors.jsp").forward(req, resp);
    }
}