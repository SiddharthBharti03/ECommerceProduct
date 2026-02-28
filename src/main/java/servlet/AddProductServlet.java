package servlet;

import entity.Product;
import entity.Vendor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import service.ProductService;
import service.ProductServiceImpl;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 20 * 1024 * 1024
)
@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("vendor") == null){
            resp.sendRedirect("vendorLogin.jsp");
            return;
        }
        Vendor vendor = (Vendor) session.getAttribute("vendor");

        try {
            Product product = new Product();
            product.setProductName(req.getParameter("productName"));
            product.setProductDescription(req.getParameter("productDescription"));
            product.setProductPrice(Double.parseDouble(req.getParameter("productPrice")));
            product.setProductRating(Double.parseDouble(req.getParameter("productRating")));
            product.setCategory(req.getParameter("category"));
            product.setAvailability(Boolean.parseBoolean(req.getParameter("availability")));
            product.setVendorId(vendor.getId());
            product.setStock(Integer.parseInt(req.getParameter("stock")));

            // --- Handle image upload ---
            Part filePart = req.getPart("productImage"); // get uploaded file
            String fileName = new File(filePart.getSubmittedFileName()).getName(); // works in Java 8
            String uploadDir = getServletContext().getRealPath("") + File.separator + "uploads";

            File dir = new File(uploadDir);
            if(!dir.exists()) dir.mkdirs();

            String filePath = uploadDir + File.separator + fileName;
            filePart.write(filePath); // save file to server

            // store relative path in DB to access from JSP
            product.setProductImage("uploads/" + fileName);

            ProductService service = new ProductServiceImpl();
            service.addProduct(product);

            resp.sendRedirect("vendorHome.jsp?success=Product Added");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("addProduct.jsp?error=Error Adding Product");
        }
    }
}