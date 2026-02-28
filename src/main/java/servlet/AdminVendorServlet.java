package servlet;

import entity.User;
import entity.Vendor;
import enums.Role;
import enums.Status;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.VendorService;
import service.VendorServiceImpl;

import java.io.IOException;
import java.util.List;
@WebServlet("/adminVendorApproval")
public class AdminVendorServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User admin = (User) req.getSession().getAttribute("user");
        if (admin == null || admin.getRole() != Role.ADMIN) {
            resp.sendRedirect("userLogin.jsp");
            return;
        }

        EntityManagerFactory emf= Persistence.createEntityManagerFactory("myDB");
        EntityManager em=emf.createEntityManager();
        List<Vendor> pendingVendors = em.createQuery(
                        "SELECT v FROM Vendor v WHERE v.status = :status", Vendor.class)
                .setParameter("status", Status.PENDING)
                .getResultList();

        req.setAttribute("vendors", pendingVendors);


        req.getRequestDispatcher("adminVendorApproval.jsp").forward(req, resp);
    }
}
