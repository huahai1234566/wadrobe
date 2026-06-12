package com.example.servlet;

import com.example.dao.ClothingDAO;
import com.example.model.Clothing;
import com.example.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/clothing")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class ClothingServlet extends HttpServlet {

    private final ClothingDAO clothingDAO = new ClothingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "detail":
                Integer detailId = Integer.parseInt(req.getParameter("id"));
                Clothing detailClothing = clothingDAO.findById(detailId);
                if (detailClothing != null) {
                    req.setAttribute("clothing", detailClothing);
                    req.getRequestDispatcher("/clothing-detail.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/clothing");
                }
                break;
            case "add":
                req.getRequestDispatcher("/clothing-form.jsp").forward(req, resp);
                break;
            case "edit":
                Integer editId = Integer.parseInt(req.getParameter("id"));
                Clothing clothing = clothingDAO.findById(editId);
                if (clothing != null) {
                    req.setAttribute("clothing", clothing);
                    req.getRequestDispatcher("/clothing-form.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/clothing");
                }
                break;
            case "delete":
                Integer deleteId = Integer.parseInt(req.getParameter("id"));
                clothingDAO.delete(deleteId);
                resp.sendRedirect(req.getContextPath() + "/clothing");
                break;
            default:
                String typeIdStr = req.getParameter("typeId");
                String style = req.getParameter("style");
                String keyword = req.getParameter("keyword");
                Integer typeId = (typeIdStr != null && !typeIdStr.isEmpty()) ? Integer.parseInt(typeIdStr) : null;
                boolean hasFilter = typeId != null || (style != null && !style.isEmpty()) || (keyword != null && !keyword.trim().isEmpty());
                List<Clothing> list = hasFilter ? clothingDAO.findByFilter(typeId, style, keyword) : clothingDAO.findAll();
                req.setAttribute("clothingList", list);
                req.setAttribute("filterTypeId", typeIdStr);
                req.setAttribute("filterStyle", style);
                req.setAttribute("filterKeyword", keyword);
                req.getRequestDispatcher("/clothing-list.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        String clothName = req.getParameter("clothName");
        String typeIdStr = req.getParameter("typeId");
        String style = req.getParameter("style");
        String size = req.getParameter("size");
        String priceStr = req.getParameter("price");

        if (clothName == null || clothName.trim().isEmpty() || typeIdStr == null || typeIdStr.isEmpty()) {
            req.setAttribute("error", "名称和分类不能为空");
            req.getRequestDispatcher("/clothing-form.jsp").forward(req, resp);
            return;
        }

        String image = handleImageUpload(req);

        Clothing c = new Clothing();
        c.setClothName(clothName.trim());
        c.setTypeId(Integer.parseInt(typeIdStr));
        c.setStyle(style != null ? style.trim() : null);
        c.setSize(size != null ? size.trim() : null);
        c.setPrice(priceStr != null && !priceStr.isEmpty() ? Double.parseDouble(priceStr) : 0.0);

        if ("edit".equals(action)) {
            Integer id = Integer.parseInt(req.getParameter("id"));
            c.setId(id);
            if (image == null) {
                Clothing existing = clothingDAO.findById(id);
                if (existing != null) {
                    c.setImage(existing.getImage());
                }
            } else {
                c.setImage(image);
            }
            clothingDAO.update(c);
        } else {
            c.setImage(image);
            clothingDAO.insert(c);
        }

        resp.sendRedirect(req.getContextPath() + "/clothing");
    }

    private String handleImageUpload(HttpServletRequest req) throws IOException, ServletException {
        Part filePart = req.getPart("image");
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }

        String contentType = filePart.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            return null;
        }

        String ext = contentType.substring(contentType.lastIndexOf("/") + 1);
        if ("jpeg".equals(ext)) ext = "jpg";
        String fileName = UUID.randomUUID().toString().replace("-", "") + "." + ext;

        String uploadDir = getServletContext().getRealPath("/images");
        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        filePart.write(uploadDir + File.separator + fileName);
        return "images/" + fileName;
    }
}
