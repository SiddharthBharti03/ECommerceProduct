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
import java.util.List;

@WebServlet("/confirmPurchase")
public class ConfirmPurchaseServlet extends HttpServlet {

    private ProductService productService = new ProductServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        List<Product> cart = (List<Product>) session.getAttribute("cart");
        req.setAttribute("cart", cart);
        req.getRequestDispatcher("confirmPurchase.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        List<Product> cart = (List<Product>) session.getAttribute("cart");
        String productIdStr = req.getParameter("productId");

        if (cart != null && !cart.isEmpty()) {
            // Cart confirmation
            req.setAttribute("cart", cart);
            req.getRequestDispatcher("confirmPurchase.jsp").forward(req, resp);
        } else if (productIdStr != null) {
            // Buy Now confirmation
            int productId = Integer.parseInt(productIdStr);
            Product product = productService.getProductById(productId);
            req.setAttribute("buyNowProduct", product);
            req.getRequestDispatcher("buy.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("userHome.jsp");
        }
    }
}