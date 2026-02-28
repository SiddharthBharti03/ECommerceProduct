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

@WebServlet("/buyNow")
public class BuyServlet extends HttpServlet {

    private ProductService productService = new ProductServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        forwardToBuyPage(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        forwardToBuyPage(req, resp);
    }

    private void forwardToBuyPage(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        String productIdStr = req.getParameter("productId");
        if (productIdStr == null) {
            resp.sendRedirect("userHome.jsp");
            return;
        }

        int productId = Integer.parseInt(productIdStr);
        Product product = productService.getProductById(productId);

        if (product == null) {
            resp.sendRedirect("userHome.jsp");
            return;
        }

        req.setAttribute("product", product);
        req.getRequestDispatcher("buy.jsp").forward(req, resp);
    }

}