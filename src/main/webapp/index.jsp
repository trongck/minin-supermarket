<%@ page language="java" contentType="text/html; charset=UTF8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trang chủ</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" type="text/css" href="css/mystyle.css">
</head>
<body>
	<header>
		<div class="left">
			<button class="profile-button">
				<i class="fas fa-user"></i>
			</button>
			<a href="#" id="btnthongbao">Thông báo <i class="far fa-bell"></i></a>
			<div class="thongbao">
				<i class="far fa-bell-slash"></i>
				<p>Hiện chưa có thông báo nào</p>
			</div>
		</div>
		<div class="center">
			<img src="images/logo.png">
			<h1>GOLDEN MIRROR</h1>
		</div>
		<div class="search-container">
			<form action="timkiem" method="get" class="search-form" target="main" onsubmit="return updateFilterForSearch()">
  				<input type="text" name="timkiem" id="timkiem" placeholder="Tìm kiếm sản phẩm..." class="search-input">
				  <button type="submit" class="search-btn">
				    <i class="fas fa-search"></i>
				  </button>
			</form>

		</div>
		<form class="right">
			<button name="login" id="login">Đăng nhập</button>
			<button name="register" id="register">Đăng ký</button>
			<a href="#"><i class="fas fa-cart-shopping"></i>Giỏ hàng</a>
		</form>
	</header>

	<section>
		<div class="container-left">
			<h2>Các danh mục sản phẩm</h2>
			<div class="hangmuc">
				<a href="products?category=tatcasanpham" target="main" onclick="updateCategory('tatcasanpham')">Toàn bộ sản phẩm</a>
				<a href="products?category=dientu" target="main" onclick="updateCategory('dientu')">Đồ điện tử</a> <a
					href="products?category=mipham" target="main" onclick="updateCategory('mipham')">Mĩ phẩm</a> <a
					href="products?category=quanao" target="main" onclick="updateCategory('quanao')">Quần áo</a> <a
					href="products?category=dogiadung" target="main" onclick="updateCategory('dogiadung')">Đồ gia dụng</a> 
					<a href="products?category=phukienthoitrang" target="main" onclick="updateCategory('phukienthoitrang')">Phụ
					kiện thời trang</a>
					<a href="products?category=timkiem" target="main" onclick="updateCategory('timkiem')" hidden="">Kết quả tìm kiếm</a>
			</div>
		</div>

		<div class="container-center-top">
			<div class="container-flex">
				<iframe src="Voucher/uudai.html" id="thongbaosale"></iframe>
				<iframe src="Voucher/voucher.html" id="voucher"></iframe>
			</div>
		</div>

		<div class="container-center">
			<a href="products?category=phobien" target="main" onclick="updateCategory('phobien')">Sản phẩm phổ
				biến</a> 
				<a href="products?category=hot" target="main" onclick="updateCategory('hot')">Top sản phẩm
				bán chạy</a>
				 <a href="products?category=flastsale" target="main" onclick="updateCategory('flastsale')">FlastSale</a>

			<form id="filter-sort-form"
    action="${pageContext.request.contextPath}/SapXepServlet"
    method="GET" target="main">
	
	<input type="hidden" id="current-keyword" name="keyword" value="">
	
    <!-- Input ẩn lưu category hiện tại -->
    <input type="hidden" id="current-category" name="category" value="tatcasanpham">
    
    <!-- Input ẩn lưu sortOrder  -->
    <input type="hidden" id="sort-order-value" name="sortOrder" value="">

    <div class="filter-wrapper">
        <button type="button" id="filter-btn" class="filter-button">
            <i class="fas fa-filter"></i> Bộ lọc
        </button>

        <div id="filter-popup" class="filter-popup hidden">
            <div class="filter-group">
                <h4>Đánh giá Sao</h4>
                <select id="star-rating-select" name="rating">
                    <option value="">-- Chọn Đánh giá --</option>
                    <option value="5">⭐⭐⭐⭐⭐ (5 Sao)</option>
                    <option value="4">⭐⭐⭐⭐ (Từ 4 Sao)</option>
                    <option value="3">⭐⭐⭐ (Từ 3 Sao)</option>
                    <option value="2">⭐⭐ (Từ 2 Sao)</option>
                </select>
            </div>

            <div class="filter-group">
                <h4>Mức Giá</h4>
                <select id="price-range-select" name="priceRange">
                    <option value="">-- Chọn Mức giá --</option>
                    <option value="0-50000">Dưới 50.000 VNĐ</option>
                    <option value="50000-100000">50.000 - 100.000 VNĐ</option>
                    <option value="100000-300000">100.000 - 300.000 VNĐ</option>
                    <option value="300000-1000000">300.000 - 1.000.000 VNĐ</option>
                    <option value="1000000-5000000">1.000.000 - 5.000.000 VNĐ</option>
                    <option value="5000000-15000000">5.000.000 - 15.000.000 VNĐ</option>
                    <option value="15000000-50000000">15.000.000 - 50.000.000 VNĐ</option>
                    <option value="50000000-999999999">Trên 50.000.000 VNĐ</option>
                </select>
            </div>
            <button type="submit" class="apply-filter-btn">Áp dụng</button>
        </div>
    </div>
    
    <div class="sort-controls">
        <!-- ĐỔI type thành "button" để không submit form ngay lập tức -->
        <button type="button" id="sort-asc" class="sort-button" data-sort="asc">
            Giá: Thấp &rarr; Cao <i class="fas fa-arrow-up"></i>
        </button>
        <button type="button" id="sort-desc" class="sort-button" data-sort="desc">
            Giá: Cao &rarr; Thấp <i class="fas fa-arrow-down"></i>
        </button>
    </div>
    <div>
    	 <button type="button" id="filter-btn2" name="huy" >Hủy lọc</button>
    </div>
</form>		</div>
		<div class="content-main">
			<iframe src="products?category=tatcasanpham" name="main" width="100%"
				height="100%"></iframe>
		</div>
	</section>

	<footer>
		<div class="footer-container">
			<div class="footer-section">
				<h3>Hệ thống phân phối sản phẩm chính hãng</h3>
				<div class="store-info">
					<p>Hệ thống cửa hàng của Golden Mirror:</p>
					<p>
						<a href="https://goldenmirror.com/cua-hang" target="_blank">https://goldenmirror.com/cua-hang</a>
					</p>
					<p>
						Hotline: <a href="tel:01234578789">01234578789</a>
					</p>
					<p>
						Email: <a href="mailto:cskhgoldenmirror@gmail.com">cskhgoldenmirror@gmail.com</a>
					</p>
				</div>
			</div>

			<div class="footer-section">
				<h4>Thông tin công ty</h4>
				<div class="company-info">
					<p>Công Ty TNHH Thương Mại Và Đầu Tư Xuất Nhập Khẩu Việt Nam</p>
					<p>Địa Chỉ Trụ Sở Chính: Số 10 Phố Chùa Bộc, Phường Kim Liên,
						Thành phố Hà Nội, Việt Nam</p>
					<p>Đăng ký lần đầu ngày 10/05/2025</p>
					<p>Đăng ký thay đổi lần thứ 4 ngày 31/08/2025</p>
					<p>MST: 0123456</p>
				</div>
			</div>

			<div class="footer-section connection">
				<h4>Kết nối</h4>
				<div class="social-links">
					<a href="https://www.facebook.com/trong.ez.2005" target="_blank"
						class="social-btn facebook"> <i class="fab fa-facebook-f"></i>
					</a> <a href="https://github.com/trongck" target="_blank"
						class="social-btn github"> <i class="fab fa-github"></i>
					</a> <a href="https://zalo.me/g/nrxnwk798" target="_blank"
						class="social-btn zalo"> <i class="fas fa-phone"></i>
					</a>
				</div>

				<div class="language-selector">
					<span>Tiếng việt</span> <select>
						<option value="vi">Tiếng Việt</option>
						<option value="en">English</option>
					</select>
				</div>
			</div>
		</div>

		<div class="footer-bottom">
			<p>Copyright &copy; 2010-2025 Golden Mirror Cosmetics S.L. All
				rights reserved.</p>
		</div>
	</footer>
	<!-- Modal Overlay -->
	<div class="auth-modal-overlay" id="authModal">
		<div class="auth-container" id="authContainer">
			<!-- Decorative Elements -->
			<div class="decoration decoration-1"></div>
			<div class="decoration decoration-2"></div>
			<div class="decoration decoration-3"></div>

			<!-- Close Button -->
			<div class="close-modal" onclick="closeAuthModal()">
				<i class="fas fa-times"></i>
			</div>

			<!-- Register Form -->
			<div class="form-container register-container">
				<form id="registerForm" action="register" method="post">
					<h2>Tạo Tài Khoản</h2>
					<p class="subtitle">Bắt đầu hành trình của bạn</p>

					<div class="social-container">
						<a href="#" class="social-btn"><i class="fab fa-facebook-f"></i></a>
						<a href="#" class="social-btn"><i class="fab fa-google"></i></a> <a
							href="#" class="social-btn"><i class="fab fa-github"></i></a>
					</div>

					<span class="divider">hoặc dùng email</span>

					<div class="success-message" id="registerSuccess">
						<i class="fas fa-check-circle"></i> Đăng ký thành công!
					</div>

					<div class="input-group">
						<input type="text" id="regName" name="regName"
							placeholder="Họ và tên" required> <i class="fas fa-user"></i>
						<span class="error-message" id="nameError">Vui lòng nhập họ
							tên</span>
					</div>

					<div class="input-group">
						<input type="email" id="regEmail" name="regEmail"
							placeholder="Email" required> <i class="fas fa-envelope"></i>
						<span class="error-message" id="emailError">Email không hợp
							lệ</span>
					</div>

					<div class="input-group">
						<input type="password" id="regPassword" name="regPassword"
							placeholder="Mật khẩu" required> <i class="fas fa-lock"></i>
						<i class="fas fa-eye password-toggle"></i>
						<div class="strength-meter">
							<div class="strength-meter-fill" id="strengthMeter"></div>
						</div>
						<span class="error-message" id="passwordError">Mật khẩu
							phải có ít nhất 8 ký tự</span>
					</div>

					<div class="input-group">
						<input type="password" id="regConfirmPassword"
							name="regConfirmPassword" placeholder="Xác nhận mật khẩu"
							required> <i class="fas fa-lock"></i> <i
							class="fas fa-eye password-toggle"></i> <span
							class="error-message" id="confirmError">Mật khẩu không
							khớp</span>
					</div>

					<div class="checkbox-group">
						<input type="checkbox" id="terms" name="terms" required> <label
							for="terms">Tôi đồng ý với <a href="#">điều khoản</a></label>
					</div>

					<button type="submit" class="btn btn-primary">
						<span>Đăng Ký</span>
					</button>
					<div class="mobile-toggle">
						Đã có tài khoản? <a href="#">Đăng nhập ngay</a>
					</div>
				</form>
			</div>

			<!-- Login Form -->
			<div class="form-container login-container">
				<!-- Close Button -->
				<div class="close-modal" onclick="closeAuthModal()">
					<i class="fas fa-times"></i>
				</div>
				<form id="loginForm" action="login" method="post">
					<h2>Chào Mừng</h2>
					<p class="subtitle">Đăng nhập để tiếp tục</p>

					<div class="social-container">
						<a href="#" class="social-btn"><i class="fab fa-facebook-f"></i></a>
						<a href="#" class="social-btn"><i class="fab fa-google"></i></a> <a
							href="#" class="social-btn"><i class="fab fa-github"></i></a>
					</div>

					<span class="divider">hoặc dùng email</span>

					<div class="success-message" id="loginSuccess">
						<i class="fas fa-check-circle"></i> Đăng nhập thành công!
					</div>

					<div class="input-group">
						<input type="email" name="loginEmail" id="loginEmail"
							placeholder="Email" required> <i class="fas fa-envelope"></i>
					</div>

					<div class="input-group">
						<input type="password" id="loginPassword" name="loginPassword"
							placeholder="Mật khẩu" required> <i class="fas fa-lock"></i>
						<i class="fas fa-eye password-toggle"></i>
					</div>

					<a href="#" class="forgot-password">Quên mật khẩu?</a>

					<div class="checkbox-group">
						<input type="checkbox" id="remember"> <label
							for="remember">Ghi nhớ đăng nhập</label>
					</div>

					<button type="submit" class="btn btn-primary">
						<span>Đăng Nhập</span>
					</button>
					<div class="mobile-toggle">
						Chưa có tài khoản? <a href="#">Đăng ký ngay</a>
					</div>
				</form>
			</div>

			<!-- Overlay -->
			<div class="overlay-container">
				<div class="overlay">
					<div class="overlay-panel overlay-left">
						<h2>Chào Bạn!</h2>
						<p>
							Đã có tài khoản?<br>Đăng nhập để khám phá thêm nhiều điều
							thú vị
						</p>
						<button class="btn btn-ghost" onclick="toggleAuthForm()">
							<span>Đăng Nhập</span>
						</button>
					</div>
					<div class="overlay-panel overlay-right">
						<h2>Xin Chào!</h2>
						<p>
							Chưa có tài khoản?<br>Tạo tài khoản ngay để bắt đầu trải
							nghiệm
						</p>
						<button class="btn btn-ghost" onclick="toggleAuthForm()">
							<span>Đăng Ký</span>
						</button>
					</div>
				</div>
			</div>
		</div>
	</div>
	
	<!-- Giỏ hàng -->
<div id="cart-overlay" class="cart-overlay">
    <div class="cart-modal">
        <div class="cart-header">
            <h2>Giỏ hàng của bạn</h2>
            <button id="close-cart-btn" class="close-cart-btn">&times;</button>
        </div>
        
        <div id="cart-items-container" class="cart-items-container">
        </div>
        
        <!-- CHỌN PHƯƠNG THỨC THANH TOÁN -->
        <div class="payment-method-section">
            <h3>Chọn phương thức thanh toán</h3>
            <div class="payment-options">
                <div class="payment-option cod">
                    <input type="radio" name="payment-method" id="payment-cod" value="COD" checked>
                    <label for="payment-cod">
                        <i class="fas fa-hand-holding-usd"></i>
                        COD
                    </label>
                </div>
                <div class="payment-option bank">
                    <input type="radio" name="payment-method" id="payment-bank" value="BANK">
                    <label for="payment-bank">
                        <i class="fas fa-university"></i>
                        Chuyển khoản
                    </label>
                </div>
                <div class="payment-option qr">
                    <input type="radio" name="payment-method" id="payment-qr" value="QR">
                    <label for="payment-qr">
                        <i class="fas fa-qrcode"></i>
                        Mã QR
                    </label>
                </div>
                <div class="payment-option card">
                    <input type="radio" name="payment-method" id="payment-card" value="CARD">
                    <label for="payment-card">
                        <i class="fas fa-credit-card"></i>
                        Thẻ tín dụng
                    </label>
                </div>
                <div class="payment-option wallet">
                    <input type="radio" name="payment-method" id="payment-wallet" value="WALLET">
                    <label for="payment-wallet">
                        <i class="fas fa-wallet"></i>
                        Ví điện tử
                    </label>
                </div>
            </div>
        </div>
        
        <div class="cart-footer">
            <div class="cart-total">
                <h4>Tổng tiền (sản phẩm đã chọn): 
                    <span id="cart-total-price">0</span>đ
                </h4>
            </div>
            <div class="cart-buttons">
                <button id="cart-back-home" class="btn-back">Quay lại trang chủ</button>
                <button id="cart-checkout-btn" class="btn-checkout">Thanh toán</button>
            </div>
        </div>
    </div>
</div>

	<div id="toast-container"></div>

<!-- ===== Modal Thông tin Người dùng ===== -->
<div id="userInfoModal" class="user-info-modal">
    <div class="user-info-content">
        <span class="close-user-modal" onclick="closeUserInfo()">&times;</span>
        
        <div id="user-info-body">
            <!-- Nội dung sẽ được load bằng JavaScript -->
        </div>
    </div>
</div>
	
	<!-- Nút mở chatbot -->
<button class="chatbot-button" id="chatbot-toggle">
    <i class="fas fa-comments"></i>
</button>

<!-- Container chatbot -->
<div class="chatbot-container" id="chatbot-container">
    <div class="chatbot-header">
        <h3>
            <i class="fas fa-robot"></i>
            Trợ lý Golden Mirror
        </h3>
        <button class="close-btn" id="chatbot-close">
            <i class="fas fa-times"></i>
        </button>
    </div>

    <div class="chatbot-messages" id="chatbot-messages">
        <!-- thông báo -->
    </div>

    <div class="chatbot-input">
        <input 
            type="text" 
            id="chatbot-input" 
            placeholder="Nhập câu hỏi của bạn..."
            autocomplete="off"
        >
        <button id="chatbot-send" disabled>
            <i class="fas fa-paper-plane"></i>
        </button>
    </div>
</div>
	
	<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
	<script src="js/myscript.js"></script>

	
	<script src="js/chatbot.js"></script>
</body>
</html>