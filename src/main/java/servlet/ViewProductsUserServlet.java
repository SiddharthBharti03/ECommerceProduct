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

@WebServlet("/viewProducts")
public class ViewProductsUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ProductService service=new ProductServiceImpl();
        HttpSession session=req.getSession();
        User user = (User)session.getAttribute("user");
        if(user!=null){
            List<Product> products = service.fetchAllProducts();
            req.setAttribute("prds",products);
            req.getRequestDispatcher("viewProducts.jsp")
                    .forward(req, resp);
        }else{
            resp.sendRedirect("userHome.jsp");
        }


    }
}
