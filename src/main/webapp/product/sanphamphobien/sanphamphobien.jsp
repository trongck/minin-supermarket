
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/fmt" prefix = "fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản phẩm phổ biến</title>
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/product/sanphamphobien/css/product.css">
</head>
<body>

    <%-- Đặt locale cho JSTL format (định dạng tiền tệ) --%>
    <fmt:setLocale value="vi_VN"/>

    <div class="container">
        <h1 class="page-title">Sản phẩm phổ biến hiện nay</h1>

        <div class="products-grid">
            
            <%-- 1. Kiểm tra nếu danh sách rỗng --%>
            <c:if test="${empty listSanPham}">
                <p class="empty-message" style="grid-column: 1 / -1; text-align: center;">
                    Hiện không có sản phẩm phổ biến nào.
                </p>
            </c:if>

            <%-- 2. Lặp qua danh sách sản phẩm (listSanPham) --%>
            <c:forEach var="sp" items="${listSanPham}">
                
                <div class="product-card" data-product-id="${sp.maSP}">
                    
                    <div class="product-image">
                        <img src="${pageContext.request.contextPath}/${sp.anhsp}" alt="Ảnh của ${sp.tenSP}">
                        
                        <%-- Logic hiển thị nhãn (badge) (ví dụ: 'HOT' hoặc 'GIẢM GIÁ') --%>
                        <c:if test="${sp.solg > 1000}">
                             <div class="product-badge hot">HOT</div>
                        </c:if>
                        <c:if test="${sp.giagoc > sp.giaban}">
                             <div class="product-badge sale">SALE</div>
                        </c:if>
                    </div>

                    <div class="product-info">
                        <h2 class="product-name" title="${sp.tenSP}">${sp.tenSP}</h2>
                        
                        <div class="product-rating">
                            <%-- Hiển thị sao (sử dụng phương thức getSosaoStr() từ model) --%>
                            <div class="stars">${sp.getSosaoStr().split(" ")[0]}</div>
                            <span class="rating-value">(${sp.sosao != null ? sp.sosao : 'Chưa DG'})</span>
                        </div>
                        
                        <div class="purchase-count">Đã bán: ${sp.solg}</div>

                        <div class="price-section">
                             <span class="sale-price">
                                 <fmt:formatNumber value="${sp.giaban}" type="currency"/>
                             </span>
                             <c:if test="${sp.giagoc > sp.giaban}">
                                 <span class="original-price">
                                     <fmt:formatNumber value="${sp.giagoc}" type="currency"/>
                                 </span>
                             </c:if>
                        </div>
                        
                        <div class="action-buttons">
                          
                            <button class="buy-now-btn" data-masp="${sp.maSP}">Mua ngay</button>
                            <button class="add-to-cart-btn" data-masp="${sp.maSP}">Thêm vào giỏ</button>
                        </div>
                      
                        <a href="#detail-${sp.maSP}" class="xem-chi-tiet">Xem chi tiết</a>
                    </div>
                </div>
            </c:forEach>
        </div> 
    </div>

<div id="modal-chi-tiet" class="modal">
        <div class="noi-dung-modal">
            <!-- Header Modal -->
            <div class="dau-modal">
                <h2 class="tieu-de-modal">Chi Tiết Sản Phẩm</h2>
                <button class="nut-dong" id="nut-dong">&times;</button>
            </div>

            <!-- Body Modal -->
            <div class="than-modal">
                <div class="chi-tiet-san-pham">
                    <!-- Ảnh sản phẩm -->
                    <div class="anh-chi-tiet">
                        <img id="modal-anh" src="" alt="Sản phẩm">
                    </div>

                    <!-- Thông tin chi tiết -->
                    <div class="thong-tin-chi-tiet">
                        <h2 id="modal-ten">Đang tải...</h2>

                        <!-- Đánh giá -->
                        <div class="danh-gia-chi-tiet">
                            <span class="sao-chi-tiet" id="modal-sao">☆☆☆☆☆</span>
                            <span class="rating-value" id="modal-rating-text">(Đang tải)</span>
                        </div>

                        <!-- Giá -->
                        <div class="gia-chi-tiet" id="modal-gia">0₫</div>
                        <div class="gia-goc-chi-tiet" id="modal-gia-goc" style="display: none;">0₫</div>

                        <!-- Nút hành động trong modal -->
                        <div class="nut-hanh-dong">
                            <button class="nut-mua" id="modal-nut-mua" data-masp="${sp.maSP}">Mua Ngay</button>
                            <button class="nut-them-gio" id="modal-nut-them" data-masp="${sp.maSP}">Thêm Giỏ Hàng</button>
                        </div>

                        <!-- Mô tả -->
                        <div class="mo-ta">
                            <h3>Mô Tả Sản Phẩm</h3>
                            <p id="modal-mota">Đang tải mô tả...</p>
                        </div>

                        <!-- Đặc điểm nổi bật -->
                        <div class="dac-diem">
                            <h3>Đặc Điểm Nổi Bật</h3>
                            <ul class="danh-sach-dac-diem" id="modal-dacdiem">
                                <li>Đang tải đặc điểm...</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
</div>
   <script>
    const appContextPath = "${pageContext.request.contextPath}";
</script>
   
    <script src="${pageContext.request.contextPath}/product/sanphamphobien/js/product.js"></script>
    

</body>
</html>