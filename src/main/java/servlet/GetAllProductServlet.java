package servlet;

import entity.Product;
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
import java.util.List;
@WebServlet("/getAllProducts")
public class GetAllProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session=req.getSession();
       Vendor v= (Vendor)session.getAttribute("vendor");
       if(v!=null){
           ProductService p=new ProductServiceImpl();
           List<Product> products = p.fetchProductsByVendorId(v.getId());
           System.out.println(products);
           System.out.println("Logged Vendor ID: " + v.getId());
           req.setAttribute("products",products);
           req.getRequestDispatcher("getAllProducts.jsp")
                   .forward(req, resp);
       }
        else{
           resp.sendRedirect("vendorHome.jsp");
       }
    }
}
