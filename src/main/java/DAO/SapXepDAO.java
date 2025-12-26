package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.SanPham;
import java.math.BigDecimal;

public class SapXepDAO {

	private Connection conn;

	public SapXepDAO(Connection conn) {
		this.conn = conn;
	}

	public List<SanPham> getFilteredProducts(String category, String sortOrder, BigDecimal minPrice,
			BigDecimal maxPrice, Integer minRating, String keyword) { 

		List<SanPham> list = new ArrayList<>();
		List<Object> params = new ArrayList<>();

		StringBuilder sql = new StringBuilder("SELECT p.MaSP, p.TenSP, p.Sosao, p.Solg, p.Giagoc, p.Giaban, p.Loai, "
				+ "pd.Mota, pd.Dacdiem, pd.Anhsp " + "FROM products p "
				+ "JOIN product_detail pd ON p.MaSP = pd.MaSP ");

		StringBuilder whereClause = new StringBuilder();

		// Lọc theo Danh mục HOẶC Từ khóa
		if (category != null && !category.isEmpty()) {

			if ("timkiem".equals(category)) {
				// NẾU LÀ TRANG TÌM KIẾM, LỌC THEO TÊN SẢN PHẨM (keyword)
				if (keyword != null && !keyword.isEmpty()) {
					whereClause.append(" p.TenSP LIKE ? ");
					params.add("%" + keyword + "%");
				}
				// Nếu category là "timkiem" nhưng keyword rỗng/null, không lọc gì cả

			} else if (!category.equals("phobien") && !category.equals("hot") && !category.equals("flastsale")
					&& !category.equals("tatcasanpham")) {

				// NẾU LÀ TRANG DANH MỤC, LỌC THEO LOẠI
				whereClause.append(" p.Loai = ? ");
				params.add(category);
			}
			
		}
		

		// Lọc theo Giá thấp nhất
		if (minPrice != null) {
			if (whereClause.length() > 0)
				whereClause.append(" AND ");
			whereClause.append(" p.Giaban >= ? ");
			params.add(minPrice);
		}

		// Lọc theo Giá cao nhất
		if (maxPrice != null) {
			if (whereClause.length() > 0)
				whereClause.append(" AND ");
			whereClause.append(" p.Giaban <= ? ");
			params.add(maxPrice);
		}

		// Lọc theo Sao
		if (minRating != null && minRating > 0) {
			if (whereClause.length() > 0)
				whereClause.append(" AND ");
			whereClause.append(" p.Sosao >= ? ");
			params.add(minRating);
		}

		if (whereClause.length() > 0) {
			sql.append(" WHERE ").append(whereClause);
		}

		// Sắp xếp
		if (sortOrder != null && !sortOrder.isEmpty()) { // <--- KIỂM TRA QUAN TRỌNG
			if ("asc".equals(sortOrder)) {
				sql.append(" ORDER BY p.Giaban ASC");
			} else if ("desc".equals(sortOrder)) {
				sql.append(" ORDER BY p.Giaban DESC");
			}
		}

	

		try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {

			for (int i = 0; i < params.size(); i++) {
				ps.setObject(i + 1, params.get(i));
			}

			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					SanPham sp = new SanPham();
					sp.setMaSP(rs.getString("MaSP"));
					sp.setTenSP(rs.getString("TenSP"));
					sp.setSosao(rs.getBigDecimal("Sosao"));
					sp.setSolg(rs.getInt("Solg"));
					sp.setGiagoc(rs.getBigDecimal("Giagoc"));
					sp.setGiaban(rs.getBigDecimal("Giaban"));
					sp.setLoai(rs.getString("Loai"));
					sp.setMota(rs.getString("Mota"));
					sp.setDacdiem(rs.getString("Dacdiem"));

					// Điều chỉnh đường dẫn ảnh
					String anhgoc = rs.getString("Anhsp");
					if (anhgoc != null && !anhgoc.isEmpty()) {
						sp.setAnhsp(adjustImagePath(anhgoc, sp.getLoai()));
					} else {
						sp.setAnhsp("images/placeholder.png");
					}

					list.add(sp);
				}
			}

		} catch (Exception e) {
			System.err.println("❌ Lỗi SQL trong SapXepDAO:");
			e.printStackTrace();
		}

		System.out.println("✅ Found " + list.size() + " products.");
		return list;
	}

	private String adjustImagePath(String dbPath, String category) {
		if (dbPath == null || dbPath.trim().isEmpty() || category == null || category.trim().isEmpty()) {
			return "images/placeholder.png";
		}
		if (dbPath.startsWith("img/")) {
			dbPath = dbPath.substring(4);
		}
		
		return String.format("product/%s/img/%s", category.toLowerCase(), dbPath);
	}
}