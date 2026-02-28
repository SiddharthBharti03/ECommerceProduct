package servlet;

import entity.Product;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.ProductService;
import service.ProductServiceImpl;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        int productId = Integer.parseInt(req.getParameter("productId"));
        Product product = new ProductServiceImpl().getProductById(productId); // Fetch product from DB

        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if(cart == null) {
            cart = new java.util.ArrayList<>();
        }

        cart.add(product); // Add product to cart
        session.setAttribute("cart", cart); // Save updated cart in session

        resp.sendRedirect("checkout"); // Redirect to checkout page
    }
}
