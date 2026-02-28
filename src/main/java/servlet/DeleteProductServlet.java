package servlet;

import entity.Vendor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.ProductService;
import service.ProductServiceImpl;

import java.io.IOException;

@WebServlet("/deleteProduct")
public class DeleteProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        Vendor vendor = (Vendor) session.getAttribute("vendor");

        if (vendor == null) {
            resp.sendRedirect("vendorHome.jsp");
            return;
        }

        // Get the product ID from request
        String productIdParam = req.getParameter("id");

        if (productIdParam != null && !productIdParam.isEmpty()) {
            try {
                int productId = Integer.parseInt(productIdParam);
                ProductService service = new ProductServiceImpl();

                // Optional: check if this product belongs to the logged-in vendor
                service.deleteProductById(productId);

                resp.sendRedirect("getAllProducts?success=Product Deleted");
            } catch (NumberFormatException e) {
                resp.sendRedirect("getAllProducts?error=Invalid Product ID");
            }
        } else {
            resp.sendRedirect("getAllProducts?error=Product ID Missing");
        }
    }
}