package servlet;

import entity.Vendor;
import enums.Role;
import enums.Status;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.VendorService;
import service.VendorServiceImpl;

import java.io.IOException;
@WebServlet("/registerVendor")
public class VendorAuthServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Vendor vendor = new Vendor();
        VendorService vendorService=new VendorServiceImpl();

        vendor.setBusinessName(req.getParameter("businessName"));
        vendor.setOwnerName(req.getParameter("ownerName"));
        vendor.setEmail(req.getParameter("email"));
        vendor.setPassword(req.getParameter("password"));
        vendor.setPhone(req.getParameter("phone"));
        vendor.setGstNumber(req.getParameter("gstNumber"));
        vendor.setBusinessAddress(req.getParameter("businessAddress"));
        vendor.setCity(req.getParameter("city"));
        vendor.setState(req.getParameter("state"));
        vendor.setPincode(req.getParameter("pincode"));
        Vendor existingVendor = vendorService.findByEmail(req.getParameter("email"));
        if(existingVendor != null){
            req.setAttribute("error", "Email already registered!");
            req.getRequestDispatcher("vendorRegister.jsp").forward(req, resp);
            return;
        }
        vendor.setRole(Role.VENDOR);
        vendor.setStatus(Status.PENDING);

        vendorService.saveVendor(vendor);

        resp.sendRedirect("vendorLogin.jsp");
    }
}
