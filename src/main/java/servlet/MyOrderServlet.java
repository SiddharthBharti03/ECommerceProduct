package servlet;

import entity.Order;
import entity.Product;
import entity.User;
import service.OrderService;
import service.OrderServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import service.ProductService;
import service.ProductServiceImpl;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/myOrders")
public class MyOrderServlet extends HttpServlet {

    private OrderService orderService = new OrderServiceImpl();
    private ProductService productService = new ProductServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        // Fetch all orders for the user
        List<Order> orders = orderService.getOrdersByUser(user.getId());

        // Fetch products and map to order id
        Map<Integer, Product> productMap = new HashMap<>();
        for (Order o : orders) {
            Product p = productService.getProductById(o.getProductId());
            productMap.put(o.getId(), p);
        }

        // Send both orders and product map to JSP
        req.setAttribute("orders", orders);
        req.setAttribute("productMap", productMap);

        req.getRequestDispatcher("myorder.jsp").forward(req, resp);
    }
}