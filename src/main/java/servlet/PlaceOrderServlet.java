package servlet;

import entity.Order;
import entity.Product;
import entity.User;
import service.OrderService;
import service.OrderServiceImpl;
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

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    private OrderService orderService = new OrderServiceImpl();
    private ProductService productService = new ProductServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        String type = req.getParameter("type");

        if ("buyNow".equals(type)) {
            // Single product purchase
            String productIdStr = req.getParameter("productId");
            if (productIdStr != null) {
                int productId = Integer.parseInt(productIdStr);
                Product product = productService.getProductById(productId);

                if (product != null && product.getStock() != null && product.getStock() > 0) {
                    // Place order
                    Order order = new Order();
                    order.setUserId(user.getId());
                    order.setProductId(product.getId());
                    order.setQuantity(1);
                    order.setTotalPrice(product.getProductPrice());

                    orderService.placeOrder(order);
                    productService.decreaseStock(product.getId(), 1);
                }
            }
        } else {
            // Cart purchase
            List<Product> cart = (List<Product>) session.getAttribute("cart");
            if (cart != null && !cart.isEmpty()) {
                for (Product p : cart) {
                    if (p.getStock() != null && p.getStock() > 0) {
                        Order order = new Order();
                        order.setUserId(user.getId());
                        order.setProductId(p.getId());
                        order.setQuantity(1);
                        order.setTotalPrice(p.getProductPrice());

                        orderService.placeOrder(order);
                        productService.decreaseStock(p.getId(), 1);
                    }
                }
                session.removeAttribute("cart");
            }
        }

        resp.sendRedirect("myOrders");
    }
}