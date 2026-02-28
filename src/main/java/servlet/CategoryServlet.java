package servlet;

import entity.Product;
import entity.User;
import service.ProductService;
import service.ProductServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {

    private ProductService productService = new ProductServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        // The category is sent via URL: /category?type=Shirts
        String category = req.getParameter("type");
        if (category != null && !category.isEmpty()) {

            // Fetch products by category
            List<Product> products = productService.fetchProductsByCategory(category);

            // Set attributes for JSP
            req.setAttribute("products", products);
            req.setAttribute("categoryName", category);

            // Forward to JSP
            req.getRequestDispatcher("category.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("userHome.jsp");
        }
    }
}