package servlet;

import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.ProductService;
import service.ProductServiceImpl;

import java.io.IOException;

@WebServlet("/updateProduct")
public class UpdateProductServlet extends HttpServlet {

    private ProductService service = new ProductServiceImpl();

    // 1️⃣ Load product data into form
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        Product product = service.fetchProductById(id);

        req.setAttribute("product", product);
        req.getRequestDispatcher("updateProduct.jsp")
                .forward(req, resp);
    }

    // 2️⃣ Handle update submission
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        double price = Double.parseDouble(req.getParameter("price"));
        boolean availability = Boolean.parseBoolean(req.getParameter("availability"));
        double rating = Double.parseDouble(req.getParameter("rating"));

        Product updatedProduct = new Product();
        updatedProduct.setProductName(name);
        updatedProduct.setProductDescription(description);
        updatedProduct.setProductPrice(price);
        updatedProduct.setAvailability(availability);
        updatedProduct.setProductRating(rating);
        updatedProduct.setStock(Integer.parseInt(req.getParameter("stock")));

        service.updateProductById(id, updatedProduct);

        resp.sendRedirect("getAllProducts");
    }
}
