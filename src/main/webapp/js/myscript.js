// HÀM HIỂN THỊ THÔNG BÁO (TOAST) - GLOBAL

function showToast(message, type = 'default') {
	if (typeof $ === 'undefined') {
		console.error('jQuery is not loaded! Toast cannot be shown.');
		return;
	}

	var toast = $('<div class="toast"></div>');
	var title = (type === 'success') ? 'Thành Công' : ((type === 'error') ? 'Lỗi' : 'Thông Báo');
	toast.html('<strong>' + title + ':</strong> ' + message);

	if (type === 'success') {
		toast.addClass('success');
	} else if (type === 'error') {
		toast.addClass('error');
	}

	if ($('#toast-container').length === 0) {
		$('body').append('<div id="toast-container"></div>');
	}
	$('#toast-container').append(toast);

	setTimeout(() => {
		toast.addClass('show');
	}, 100);

	setTimeout(function() {
		toast.removeClass('show');
		setTimeout(() => {
			toast.remove();
		}, 500);
	}, 3000);
}


// HÀM UPDATE CATEGORY  - GLOBAL

function updateCategory(categoryName) {
	console.log('🔄 Updating category to:', categoryName);
	document.getElementById('current-keyword').value = '';

	const categoryInput = document.getElementById('current-category');
	if (categoryInput) {
		categoryInput.value = categoryName;
		console.log('✅ Category input updated:', categoryInput.value);
	}

	//Reset tất cả filters khi chuyển category
	const sortOrderInput = document.getElementById('sort-order-value');
	if (sortOrderInput) {
		sortOrderInput.value = '';
	}

	// Reset star rating
	const starRating = document.getElementById('star-rating-select');
	if (starRating) {
		starRating.value = '';
	}

	// Reset price range
	const priceRange = document.getElementById('price-range-select');
	if (priceRange) {
		priceRange.value = '';
	}

	// Reset các nút sort
	document.querySelectorAll('.sort-button').forEach(btn => {
		btn.classList.remove('active');
	});

	console.log('✅ All filters reset for new category');
}

function updateFilterForSearch() {
	const keyword = document.getElementById('timkiem').value;

	// Cập nhật các trường ẩn của FORM Bộ Lọc
	document.getElementById('current-category').value = 'timkiem';
	document.getElementById('current-keyword').value = keyword;

	return true; // Cho phép form tìm kiếm tiếp tục submit
}

// 3. Gắn sự kiện vào Form Tìm Kiếm khi trang tải xong
document.addEventListener('DOMContentLoaded', function() {
	const searchForm = document.querySelector('.search-form');
	if (searchForm) {
		// Gắn sự kiện onsubmit
		searchForm.onsubmit = updateFilterForSearch;
	}
});


// hàm mở modal, đóng modal, và chuyển đổi qua lại giữa hai form

const authModal = document.getElementById('authModal');
const authContainer = document.getElementById('authContainer');
const loginBtn = document.getElementById('login');
const registerBtn = document.getElementById('register');

function showAuthModal() {
	if (authModal) authModal.classList.add('active');
	document.body.style.overflow = 'hidden';
}

function closeAuthModal() {
	if (authModal) authModal.classList.remove('active');
	document.body.style.overflow = '';
}

function toggleAuthForm() {
	if (authContainer) authContainer.classList.toggle('right-panel-active');
}

// Gắn sự kiện cho nút #login và #register trên header
if (loginBtn) {
	loginBtn.addEventListener('click', function(e) {
		e.preventDefault();
		showAuthModal();
		if (authContainer) authContainer.classList.remove('right-panel-active');
	});
}

if (registerBtn) {
	registerBtn.addEventListener('click', function(e) {
		e.preventDefault();
		showAuthModal();
		if (authContainer) authContainer.classList.add('right-panel-active');
	});
}

if (authModal) {
	authModal.addEventListener('click', function(e) {
		if (e.target === authModal || e.target.classList.contains('auth-modal-overlay')) {
			closeAuthModal();
		}
	});
}

if (authContainer) {
	authContainer.addEventListener('click', function(e) {
		e.stopPropagation();
	});
}

document.addEventListener('keydown', function(e) {
	if (e.key === 'Escape' && authModal && authModal.classList.contains('active')) {
		closeAuthModal();
	}
});

document.querySelectorAll('.mobile-toggle a').forEach(link => {
	link.addEventListener('click', function(e) {
		e.preventDefault();
		toggleAuthForm();
	});
});


//khối logic chính
$(document).ready(function() {

	
	/* LOGIC ĐIỀU KHIỂN IFRAME (Sắp xếp + Lọc)
	 Hàm hiển thị Loading*/
	 
	function showLoadingMessage(message = 'Đang xử lý...') {
		const oldLoading = document.getElementById('global-loading');
		if (oldLoading) oldLoading.remove();

		const loadingOverlay = document.createElement('div');
		loadingOverlay.id = 'global-loading';
		loadingOverlay.style.cssText = `
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.5); display: flex;
            justify-content: center; align-items: center; z-index: 99999;
        `;

		const loadingBox = document.createElement('div');
		loadingBox.style.cssText = `
            background: white; padding: 30px 40px; border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3); text-align: center;
        `;

		loadingBox.innerHTML = `
            <div style="margin-bottom: 15px;">
                <i class="fas fa-spinner fa-spin" style="font-size: 40px; color: #FFD700;"></i>
            </div>
            <p style="font-size: 16px; font-weight: 600; color: #1F2937;">${message}</p>
        `;

		loadingOverlay.appendChild(loadingBox);
		document.body.appendChild(loadingOverlay);
	}

	//Hàm ẩn Loading
	 
	function hideLoadingMessage() {
		const loadingEl = document.getElementById('global-loading');
		if (loadingEl) {
			loadingEl.style.opacity = '0';
			setTimeout(() => loadingEl.remove(), 300);
		}
	}

	
	// Xử Lý NÚT SẮP XẾP

	$('#sort-asc').on('click', function(e) {
		e.preventDefault();
		console.log('✅ Click: Sắp xếp Tăng dần');

		// Cập nhật giá trị sortOrder
		$('#sort-order-value').val('asc');

		// Đánh dấu active
		$('.sort-button').removeClass('active');
		$(this).addClass('active');

		// Hiển thị loading
		showLoadingMessage('Đang sắp xếp...');

		// Submit form
		$('#filter-sort-form').submit();
	});

	$('#sort-desc').on('click', function(e) {
		e.preventDefault();
		console.log('✅ Click: Sắp xếp Giảm dần');

		// Cập nhật giá trị sortOrder
		$('#sort-order-value').val('desc');

		// Đánh dấu active
		$('.sort-button').removeClass('active');
		$(this).addClass('active');

		// Hiển thị loading
		showLoadingMessage('Đang sắp xếp...');

		// Submit form
		$('#filter-sort-form').submit();
	});

	// Xử Lý BỘ LỌC


	const filterBtn = document.getElementById('filter-btn');
	const filterPopup = document.getElementById('filter-popup');

	// Mở/đóng filter popup
	if (filterBtn && filterPopup) {
		filterBtn.addEventListener('click', function(e) {
			e.stopPropagation();
			filterPopup.classList.toggle('hidden');
			filterPopup.classList.toggle('show');
		});
	}

	// Đóng filter popup khi click bên ngoài
	document.addEventListener('click', function(e) {
		if (filterPopup && !filterPopup.contains(e.target) && e.target !== filterBtn) {
			filterPopup.classList.add('hidden');
			filterPopup.classList.remove('show');
		}
	});

	// Nút "Áp dụng" bộ lọc
	$('.apply-filter-btn').on('click', function(e) {
		e.preventDefault();
		console.log('✅ Click: Áp dụng bộ lọc');

		// Hiển thị loading
		showLoadingMessage('Đang lọc sản phẩm...');

		// Đóng popup
		if (filterPopup) {
			filterPopup.classList.add('hidden');
			filterPopup.classList.remove('show');
		}

		// Submit form
		$('#filter-sort-form').submit();
	});

	
	// Xử Lý NÚT HỦY LỌC

	$('#filter-btn2').on('click', function(e) {
		e.preventDefault();
		console.log('✅ Click: Hủy lọc (Reset filters for current view)');

		// 1. Reset tất cả các giá trị lọc và sắp xếp
		$('#sort-order-value').val('');
		$('#star-rating-select').val('');
		$('#price-range-select').val('');
		$('#filter-sort-form').submit();
		// Reset tất cả select trong popup
		$('#filter-popup').find('select').val('');
		$('#timkiem').val('');

		// 2. Reset các nút sort
		$('.sort-button').removeClass('active');

		// 3. Tải lại sản phẩm bằng cách submit form Lọc
		if (typeof showLoadingMessage === 'function') {
			showLoadingMessage('Đang tải lại sản phẩm...');
		}

		// Submit form lọc để tải lại kết quả gốc
		$('#filter-sort-form').submit();

		// 4. Đóng popup bộ lọc
		if (filterPopup) {
			filterPopup.classList.add('hidden');
			filterPopup.classList.remove('show');
		}

		// 5. Hiển thị thông báo
		if (typeof showToast === 'function') {
			showToast('Đã hủy tất cả bộ lọc', 'success');
		}
	});

	
	// LẮNG NGHE SỰ KIỆN LOAD CỦA IFRAME

	const mainIframe = document.querySelector('iframe[name="main"]');
	if (mainIframe) {
		mainIframe.addEventListener('load', function() {
			hideLoadingMessage();
		});
	}

	// SESSION & LOGIN/REGISTER HANDLING
	
	// Hiển thị/ẩn mật khẩu
	$('.password-toggle').on('click', function() {
		$(this).toggleClass('fa-eye-slash fa-eye');
		var input = $(this).prevAll('input[type="password"], input[type="text"]').first();
		if (input.attr('type') === 'password') {
			input.attr('type', 'text');
		} else {
			input.attr('type', 'password');
		}
	});

	// --- Login Form Submit ---
	function handleLogin(event) {
		event.preventDefault();

		const email = document.getElementById('loginEmail').value.trim();
		const password = document.getElementById('loginPassword').value.trim();

		console.log('Login attempt - Email:', email, 'Password length:', password.length);

		// Validation
		if (!email) {
			showToast('Vui lòng nhập Email.', 'error');
			document.getElementById('loginEmail').focus();
			return;
		}

		if (!password) {
			showToast('Vui lòng nhập Mật khẩu.', 'error');
			document.getElementById('loginPassword').focus();
			return;
		}

		// Validate email format
		const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
		if (!emailRegex.test(email)) {
			showToast('Email không hợp lệ.', 'error');
			document.getElementById('loginEmail').focus();
			return;
		}

		console.log('All validation passed, sending request...');

		const params = new URLSearchParams();
		params.append('loginEmail', email);
		params.append('loginPassword', password);

		const submitBtn = document.querySelector('#loginForm button[type="submit"]');
		const originalText = submitBtn.innerHTML;
		submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang xử lý...';
		submitBtn.disabled = true;

		fetch('login', {
			method: 'POST',
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
			},
			body: params.toString()
		})
			.then(response => {
				console.log('Response status:', response.status);

				if (!response.ok) {
					throw new Error('Network response was not ok: ' + response.status);
				}

				return response.json();
			})
			.then(data => {
				console.log('Received JSON data:', data);

				if (data.success) {
					console.log('Login successful, showing success message...');
					const successMsg = document.getElementById('loginSuccess');
					if (successMsg) {
						successMsg.classList.add('show');
						successMsg.style.display = 'flex';
					}

					setTimeout(() => {
						closeAuthModal();
						showToast(data.message || 'Đăng nhập thành công!', 'success');
						checkUserSession();

						// Reset form
						document.getElementById('loginForm').reset();
					}, 1500);
				} else {
					console.log('Login failed with message:', data.message);
					showToast(data.message || 'Đăng nhập thất bại!', 'error');
				}
			})
			.catch(error => {
				console.error('Fetch Error:', error);
				showToast('Đã xảy ra lỗi kết nối. Vui lòng thử lại.', 'error');
			})
			.finally(() => {
				submitBtn.innerHTML = originalText;
				submitBtn.disabled = false;
			});
	}

	// --- Register Form Submit ---
	function handleRegister(event) {
		event.preventDefault();

		const name = document.getElementById('regName').value.trim();
		const email = document.getElementById('regEmail').value.trim();
		const password = document.getElementById('regPassword').value.trim();
		const confirmPassword = document.getElementById('regConfirmPassword').value.trim();
		const terms = document.getElementById('terms').checked;

		console.log('Register attempt:', email);

		// Validation
		if (!name) {
			showToast('Vui lòng nhập Họ và tên.', 'error');
			document.getElementById('regName').focus();
			return;
		}

		if (!email) {
			showToast('Vui lòng nhập Email.', 'error');
			document.getElementById('regEmail').focus();
			return;
		}

		const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
		if (!emailRegex.test(email)) {
			showToast('Email không hợp lệ.', 'error');
			document.getElementById('regEmail').focus();
			return;
		}

		if (!password) {
			showToast('Vui lòng nhập Mật khẩu.', 'error');
			document.getElementById('regPassword').focus();
			return;
		}

		if (password.length < 8) {
			showToast('Mật khẩu phải có ít nhất 8 ký tự.', 'error');
			document.getElementById('regPassword').focus();
			return;
		}

		if (!confirmPassword) {
			showToast('Vui lòng xác nhận mật khẩu.', 'error');
			document.getElementById('regConfirmPassword').focus();
			return;
		}

		if (password !== confirmPassword) {
			showToast('Mật khẩu xác nhận không khớp.', 'error');
			document.getElementById('regConfirmPassword').focus();
			return;
		}

		if (!terms) {
			showToast('Bạn phải đồng ý với điều khoản.', 'error');
			document.getElementById('terms').focus();
			return;
		}

		console.log('All registration validation passed, sending request...');

		const params = new URLSearchParams();
		params.append('regName', name);
		params.append('regEmail', email);
		params.append('regPassword', password);
		params.append('regConfirmPassword', confirmPassword);
		params.append('terms', 'on');

		const submitBtn = document.querySelector('#registerForm button[type="submit"]');
		const originalText = submitBtn.innerHTML;
		submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang xử lý...';
		submitBtn.disabled = true;

		fetch('register', {
			method: 'POST',
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
			},
			body: params.toString()
		})
			.then(response => response.json())
			.then(data => {
				console.log('Received registration data:', data);

				if (data.success) {
					const successMsg = document.getElementById('registerSuccess');
					if (successMsg) {
						successMsg.classList.add('show');
						successMsg.style.display = 'flex';
					}
					document.getElementById('registerForm').reset();

					setTimeout(() => {
						toggleAuthForm();
						if (successMsg) {
							successMsg.classList.remove('show');
							successMsg.style.display = 'none';
						}
						showToast(data.message || 'Đăng ký thành công! Vui lòng đăng nhập.', 'success');
					}, 1500);
				} else {
					showToast(data.message || 'Đăng ký thất bại!', 'error');
				}
			})
			.catch(error => {
				console.error('Register Fetch Error:', error);
				showToast('Đã xảy ra lỗi kết nối. Vui lòng thử lại.', 'error');
			})
			.finally(() => {
				submitBtn.innerHTML = originalText;
				submitBtn.disabled = false;
			});
	}

	// Gắn sự kiện submit
	$('#loginForm').on('submit', handleLogin);
	$('#registerForm').on('submit', handleRegister);

	// --- Session Check Function ---
	function checkUserSession() {
		$.ajax({
			type: 'GET',
			url: 'checkSession',
			dataType: 'json',
			success: function(response) {
				console.log('Session check response:', response);
				if (response.loggedIn) {
					var userName = response.userName;
					var userHTML = '<div class="user-info" style="display: flex; align-items: center; gap: 15px;">' +
						'<span style="color: var(--primary-gold); font-weight: 600;">Chào, ' + userName + '</span>' +
						'<a href="#" id="logout-link" style="color: var(--text-primary); text-decoration: none; padding: 8px 16px; border: 1px solid var(--primary-gold); border-radius: 20px; transition: all 0.3s;">Đăng xuất</a>' +
						'</div>' +
						'<a href="#"><i class="fas fa-cart-shopping"></i>Giỏ hàng</a>';
					$('header .right').html(userHTML);

					$('#logout-link').on('click', handleLogout);
				}
			},
			error: function(xhr, status, error) {
				console.log("Chưa đăng nhập hoặc session hết hạn.", error);
				var originalAuthHTML = '<button name="login" id="login">Đăng nhập</button>' +
					'<button name="register" id="register">Đăng ký</button>' +
					'<a href="#"><i class="fas fa-cart-shopping"></i>Giỏ hàng</a>';
				$('header .right').html(originalAuthHTML);

				$('#login').on('click', function(e) {
					e.preventDefault();
					showAuthModal();
					if (authContainer) authContainer.classList.remove('right-panel-active');
				});
				$('#register').on('click', function(e) {
					e.preventDefault();
					showAuthModal();
					if (authContainer) authContainer.classList.add('right-panel-active');
				});
			}
		});
	}

	// --- Hàm xử lý đăng xuất ---
	function handleLogout(e) {
		e.preventDefault();

		const logoutLink = document.getElementById('logout-link');
		const originalText = logoutLink.innerHTML;
		logoutLink.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang xử lý...';
		logoutLink.style.pointerEvents = 'none';

		$.ajax({
			type: 'POST',
			url: 'logout',
			dataType: 'json',
			success: function(response) {
				if (response.success) {
					showToast(response.message, 'success');

					setTimeout(() => {
						location.reload();
					}, 1000);

				} else {
					showToast(response.message, 'error');
					logoutLink.innerHTML = originalText;
					logoutLink.style.pointerEvents = 'auto';
				}
			},
			error: function() {
				showToast('Lỗi đăng xuất. Vui lòng thử lại.', 'error');
				logoutLink.innerHTML = originalText;
				logoutLink.style.pointerEvents = 'auto';
			}
		});
	}

	// Chạy Session Check khi tải trang
	checkUserSession();


	// Xử Lý MENU THÔNG BÁO


	const btnThongBao = $('#btnthongbao');
	const menuThongBao = $('.thongbao');

	btnThongBao.on('click', function(e) {
		e.preventDefault();
		e.stopPropagation();
		menuThongBao.toggleClass('show');
	});

	$(document).on('click', function(e) {
		if (!btnThongBao.is(e.target) &&
			btnThongBao.has(e.target).length === 0 &&
			!menuThongBao.is(e.target) &&
			menuThongBao.has(e.target).length === 0) {
			menuThongBao.removeClass('show');
		}
	});

	menuThongBao.on('click', function(e) {
		e.stopPropagation();
	});


	// Xử Lý TÌM KIẾM SẢN PHẨM
	
	$('.search-form').on('submit', function(e) {
		const keyword = $('#timkiem').val().trim();

		if (!keyword) {
			e.preventDefault();
			if (typeof showToast === 'function') {
				showToast('Vui lòng nhập từ khóa tìm kiếm', 'error');
			}
			return false;
		}

		if (typeof updateCategory === 'function') {
			updateCategory('timkiem');
		}

		$('#current-keyword').val(keyword);

		// Hiển thị loading
		if (typeof showLoadingMessage === 'function') {
			showLoadingMessage('Đang tìm kiếm sản phẩm...');
		}

		// Set target là iframe main
		this.setAttribute('target', 'main');
	});

	// Lắng nghe message từ iframe để xem chi tiết sản phẩm
	window.addEventListener('message', function(event) {
		if (event.data.action === 'viewProduct') {
			const productId = event.data.productId;
			console.log('View product detail:', productId);
		}
	});

	
	// Js GIỎ HÀNG
	

	// --- Khai báo các biến DOM ---
	const cartOverlay = document.getElementById('cart-overlay');
	const closeCartBtn = document.getElementById('close-cart-btn');
	const cartBackHomeBtn = document.getElementById('cart-back-home');
	const cartCheckoutBtn = document.getElementById('cart-checkout-btn');
	const cartItemsContainer = document.getElementById('cart-items-container');
	const cartTotalPriceEl = document.getElementById('cart-total-price');

	// --- Các hàm xử lý ---

	// 1. Hàm Mở Giỏ hàng
	function openCart() {
		fetch('checkSession')
			.then(response => response.json())
			.then(data => {
				if (data.loggedIn) {
					if (cartOverlay) {
						cartOverlay.style.display = 'block';
						loadCartItems();
					}
				} else {
					showToast('Bạn chưa đăng nhập hãy đăng nhập để xem giỏ hàng của mình!', 'error');
				}
			})
			.catch(err => console.error('Lỗi kiểm tra session:', err));
	}

	// 2. Hàm Đóng Giỏ hàng
	function closeCart() {
		if (cartOverlay) {
			cartOverlay.style.display = 'none';
		}
	}

	// 3. Hàm Thêm vào Giỏ hàng (AJAX POST)
	function addToCart(maSP) {
		fetch('GioHangServlet', {
			method: 'POST',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
			body: `action=add&maSP=${maSP}`
		})
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success') {
					showToast('Đã thêm sản phẩm vào giỏ hàng!', 'success');
				} else if (data.status === 'not_logged_in') {
					alert('Vui lòng đăng nhập để thêm sản phẩm!');
					showAuthModal();
					if (authContainer) authContainer.classList.remove('right-panel-active');
				} else {
					showToast('Lỗi: ' + data.message, 'error');
				}
			})
			.catch(err => console.error('Lỗi AddToCart:', err));
	}

	// 4. Hàm Tải các sản phẩm trong giỏ (AJAX GET)
	function loadCartItems() {
		fetch('GioHangServlet?action=view')
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success') {
					renderCartItems(data.items);
				} else if (data.status === 'empty') {
					cartItemsContainer.innerHTML = '<p style="text-align: center; color: #777;">Giỏ hàng của bạn đang trống.</p>';
					updateTotalPrice();
				} else if (data.status === 'not_logged_in') {
					cartItemsContainer.innerHTML = '<p style="text-align: center; color: #777;">Vui lòng đăng nhập.</p>';
				}
			})
			.catch(err => {
				console.error('Lỗi LoadCartItems:', err);
				cartItemsContainer.innerHTML = '<p style="text-align: center; color: red;">Không thể tải giỏ hàng.</p>';
			});
	}

	//  Hàm render giỏ hàng với input số lượng có thể thay đổi
	function renderCartItems(items) {
		cartItemsContainer.innerHTML = '';
		if (items.length === 0) {
			cartItemsContainer.innerHTML = '<p style="text-align: center; color: #777;">Giỏ hàng của bạn đang trống.</p>';
		} else {
			items.forEach(item => {
				let imagePath = item.anhSP;

				if (!imagePath || imagePath === 'null') {
					imagePath = 'images/placeholder.png';
				} else if (!imagePath.startsWith('product/') && !imagePath.startsWith('images/')) {
					imagePath = 'images/' + imagePath;
				}

				const itemHtml = `
	                <div class="cart-item" id="cart-item-${item.maSP}">
	                    <input type="checkbox" class="cart-item-checkbox" 
	                           data-masp="${item.maSP}" 
	                           data-price="${item.giaBan}" 
	                           data-quantity="${item.soLuong}" checked>
	                    <img src="${imagePath}" 
	                         alt="${item.tenSP}" 
	                         onerror="this.src='images/placeholder.png'">
	                    <div class="cart-item-info">
	                        <h4>${item.tenSP}</h4>
							
	                        <p>Số lượng:</p>
							<input type="number" 
							       class="quantity-input" 
							       data-masp="${item.maSP}"
							       value="${item.soLuong}" 
							       min="1" 
							       max="999">
	                        <p class="cart-item-price">${new Intl.NumberFormat('vi-VN').format(item.giaBan)}đ</p>
	                    </div>
	                    <button class="cart-item-delete" data-masp="${item.maSP}">Xóa</button>
	                </div>
	            `;
				cartItemsContainer.insertAdjacentHTML('beforeend', itemHtml);
			});
		}
		updateTotalPrice();
		addCartItemListeners();
	}

	// Hàm Cập nhật tổng tiền dựa trên số lượng thực tế
	function updateTotalPrice() {
		let total = 0;
		const checkboxes = document.querySelectorAll('.cart-item-checkbox:checked');

		checkboxes.forEach(cb => {
			const price = parseFloat(cb.getAttribute('data-price'));
			const maSP = cb.getAttribute('data-masp');

			// Lấy số lượng từ input thực tế
			const quantityInput = document.querySelector(`.quantity-input[data-masp="${maSP}"]`);
			const quantity = quantityInput ? parseInt(quantityInput.value) : 1;

			total += price * quantity;
		});

		cartTotalPriceEl.innerText = new Intl.NumberFormat('vi-VN').format(total);
	}

	// Hàm cập nhật số lượng lên server
	function updateCartQuantity(maSP, newQuantity) {
		fetch('GioHangServlet', {
			method: 'POST',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
			body: `action=update&maSP=${maSP}&quantity=${newQuantity}`
		})
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success') {
					console.log('✅ Đã cập nhật số lượng trên server');

					// Cập nhật lại data-quantity của checkbox
					const checkbox = document.querySelector(`.cart-item-checkbox[data-masp="${maSP}"]`);
					if (checkbox) {
						checkbox.setAttribute('data-quantity', newQuantity);
					}

					updateTotalPrice();
				} else {
					showToast('Lỗi cập nhật số lượng: ' + data.message, 'error');
				}
			})
			.catch(err => console.error('Lỗi updateCartQuantity:', err));
	}

	// Gắn Listener cho các nút Xóa, Checkbox, và Input số lượng
	function addCartItemListeners() {
		// Nút Xóa
		document.querySelectorAll('.cart-item-delete').forEach(btn => {
			btn.replaceWith(btn.cloneNode(true));
		});
		document.querySelectorAll('.cart-item-delete').forEach(btn => {
			btn.addEventListener('click', function() {
				const maSP = this.getAttribute('data-masp');
				removeFromCart(maSP);
			});
		});

		// Checkbox - cập nhật tổng tiền khi check/uncheck
		document.querySelectorAll('.cart-item-checkbox').forEach(cb => {
			cb.addEventListener('change', updateTotalPrice);
		});

		//  Input số lượng - cập nhật khi thay đổi
		document.querySelectorAll('.quantity-input').forEach(input => {
			input.addEventListener('change', function() {
				const maSP = this.getAttribute('data-masp');
				let newQuantity = parseInt(this.value);

				// Kiểm tra giá trị hợp lệ
				if (isNaN(newQuantity) || newQuantity < 1) {
					newQuantity = 1;
					this.value = 1;
				}

				// Gọi hàm cập nhật lên server
				updateCartQuantity(maSP, newQuantity);
			});

			// Cập nhật tổng tiền ngay khi gõ (không cần chờ blur)
			input.addEventListener('input', function() {
				const newQuantity = parseInt(this.value);
				if (!isNaN(newQuantity) && newQuantity > 0) {
					const maSP = this.getAttribute('data-masp');
					const checkbox = document.querySelector(`.cart-item-checkbox[data-masp="${maSP}"]`);
					if (checkbox) {
						checkbox.setAttribute('data-quantity', newQuantity);
					}
					updateTotalPrice();
				}
			});
		});
	}

	// 8. Hàm Xóa sản phẩm khỏi giỏ (AJAX POST)
	function removeFromCart(maSP) {
		if (!confirm('Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?')) {
			return;
		}

		fetch('GioHangServlet', {
			method: 'POST',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
			body: `action=remove&maSP=${maSP}`
		})
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success') {
					showToast('Đã xóa sản phẩm.', 'success');
					loadCartItems();
				} else {
					showToast('Lỗi: ' + data.message, 'error');
				}
			})
			.catch(err => console.error('Lỗi RemoveFromCart:', err));
	}

	//  hàm xử lý Thanh toán - KIỂM TRA ĐỊA CHỈ
	function processCheckout() {
		const selectedItems = [];

		document.querySelectorAll('.cart-item-checkbox:checked').forEach(cb => {
			selectedItems.push(cb.getAttribute('data-masp'));
		});

		if (selectedItems.length === 0) {
			showToast('Vui lòng chọn ít nhất một sản phẩm để thanh toán.', 'error');
			return;
		}

		// Kiểm tra địa chỉ trước
		fetch('UserInfoServlet?action=checkAddress')
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success' && !data.hasDiaChi) {
					// Chưa có địa chỉ - yêu cầu cập nhật
					if (confirm('Bạn chưa cập nhật địa chỉ giao hàng. Vui lòng cập nhật thông tin trước khi thanh toán.')) {
						closeCart();
						openUserInfo();

						// Tự động mở form chỉnh sửa
						setTimeout(() => {
							showEditForm();
							// Focus vào trường địa chỉ
							$('textarea[name="diaChi"]').focus();
						}, 500);
					}
					return;
				}

				// Đã có địa chỉ - tiếp tục thanh toán
				const phuongThucTT = document.querySelector('input[name="payment-method"]:checked');

				if (!phuongThucTT) {
					showToast('Vui lòng chọn phương thức thanh toán!', 'error');
					return;
				}

				const phuongThuc = phuongThucTT.value;
				const phuongThucText = phuongThucTT.parentElement.querySelector('label').textContent.trim();

				// Xác nhận thanh toán
				if (!confirm(`Xác nhận thanh toán bằng ${phuongThucText}?`)) {
					return;
				}

				fetch('GioHangServlet', {
					method: 'POST',
					headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
					body: `action=checkout&items=${selectedItems.join(',')}&phuongThucTT=${phuongThuc}`
				})
					.then(response => response.json())
					.then(data => {
						if (data.status === 'success') {
							showToast(data.message + ` (${phuongThucText})`, 'success');
							loadCartItems();
						} else {
							showToast('Lỗi thanh toán: ' + data.message, 'error');
						}
					})
					.catch(err => console.error('Lỗi Checkout:', err));
			})
			.catch(err => {
				console.error('Lỗi kiểm tra địa chỉ:', err);
				showToast('Không thể kiểm tra địa chỉ', 'error');
			});
	}

	// --- GẮN CÁC EVENT LISTENERS CHÍNH ---

	// Gắn sự kiện click cho nút Đóng (X)
	if (closeCartBtn) {
		closeCartBtn.addEventListener('click', closeCart);
	}

	// Gắn sự kiện click cho nút "Quay lại trang chủ"
	if (cartBackHomeBtn) {
		cartBackHomeBtn.addEventListener('click', closeCart);
	}

	// Gắn sự kiện click cho nút "Thanh toán"
	if (cartCheckoutBtn) {
		cartCheckoutBtn.addEventListener('click', processCheckout);
	}

	// Gắn sự kiện click cho TẤT CẢ các nút "Thêm vào giỏ" trên trang
	document.body.addEventListener('click', function(e) {
		if (e.target && e.target.classList.contains('add-to-cart-btn')) {
			e.preventDefault();
			const maSP = e.target.getAttribute('data-masp');
			if (maSP) {
				addToCart(maSP);
			} else {
				console.error("Nút 'Thêm vào giỏ' thiếu thuộc tính 'data-masp'");
			}
		}
	});

	// Gắn sự kiện click cho Thẻ A giỏ hàng (trong header)
	document.body.addEventListener('click', function(e) {
		let target = e.target;
		let cartLink = null;

		if (target.classList.contains('fa-cart-shopping')) {
			cartLink = target.closest('a');
		} else if (target.tagName === 'A' && target.querySelector('.fa-cart-shopping')) {
			cartLink = target;
		} else if (target.nodeType === Node.TEXT_NODE && target.nodeValue && target.nodeValue.includes('Giỏ hàng')) {
			cartLink = target.closest('a');
		}

		if (cartLink && cartLink.querySelector('.fa-cart-shopping') && !cartLink.classList.contains('add-to-cart-btn')) {
			e.preventDefault();
			openCart();
		}
	});

	//  Xử lý nút "Mua ngay" - thêm vào giỏ và mở giỏ hàng ngay
	document.body.addEventListener('click', function(e) {
		if (e.target && e.target.classList.contains('buy-now-btn')) {
			e.preventDefault();
			e.stopPropagation();

			const maSP = e.target.getAttribute('data-masp');
			if (!maSP) {
				console.error('Nút Mua ngay thiếu data-masp');
				return;
			}

			// Kiểm tra đăng nhập
			fetch('checkSession')
				.then(response => response.json())
				.then(data => {
					if (!data.loggedIn) {
						showToast('Vui lòng đăng nhập để mua hàng!', 'error');
						showAuthModal();
						if (authContainer) authContainer.classList.remove('right-panel-active');
						return;
					}

					// Thêm vào giỏ hàng
					fetch('GioHangServlet', {
						method: 'POST',
						headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
						body: `action=add&maSP=${maSP}`
					})
						.then(response => response.json())
						.then(data => {
							if (data.status === 'success') {
								// Mở giỏ hàng
								if (cartOverlay) {
									cartOverlay.style.display = 'block';

									// Load giỏ hàng và tự động chọn sản phẩm vừa thêm
									fetch('GioHangServlet?action=view')
										.then(response => response.json())
										.then(data => {
											if (data.status === 'success') {
												renderCartItems(data.items);

												// Bỏ chọn tất cả checkbox
												document.querySelectorAll('.cart-item-checkbox').forEach(cb => {
													cb.checked = false;
												});

												// Chỉ chọn sản phẩm vừa thêm
												const targetCheckbox = document.querySelector(`.cart-item-checkbox[data-masp="${maSP}"]`);
												if (targetCheckbox) {
													targetCheckbox.checked = true;
												}

												updateTotalPrice();
												showToast('Đã thêm vào giỏ hàng. Vui lòng kiểm tra và thanh toán!', 'success');
											}
										});
								}
							} else if (data.status === 'not_logged_in') {
								showToast('Vui lòng đăng nhập!', 'error');
								showAuthModal();
							} else {
								showToast('Lỗi: ' + data.message, 'error');
							}
						})
						.catch(err => {
							console.error('Lỗi khi thêm vào giỏ:', err);
							showToast('Lỗi kết nối server', 'error');
						});
				})
				.catch(err => {
					console.error('Lỗi kiểm tra session:', err);
				});
		}
	});

	
	// LẮNG NGHE MESSAGE TỪ IFRAME (product.js)

	window.addEventListener('message', function(event) {
		// Kiểm tra action từ iframe
		if (event.data && event.data.action === 'buyNow') {
			const maSP = event.data.maSP;
			const tenSP = event.data.tenSP;

			console.log('📨 Parent nhận message buyNow:', maSP, tenSP);

			// Kiểm tra đăng nhập
			fetch('checkSession')
				.then(response => response.json())
				.then(data => {
					if (!data.loggedIn) {
						showToast('Vui lòng đăng nhập để mua hàng!', 'error');
						showAuthModal();
						if (authContainer) authContainer.classList.remove('right-panel-active');
						return;
					}

					// ✅ ĐÃ ĐĂNG NHẬP - Thêm vào giỏ hàng
					fetch('GioHangServlet', {
						method: 'POST',
						headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
						body: `action=add&maSP=${maSP}`
					})
						.then(response => response.json())
						.then(data => {
							if (data.status === 'success') {
								console.log('✅ Đã thêm sản phẩm, mở giỏ hàng...');

								// ✅ MỞ GIỎ HÀNG
								if (cartOverlay) {
									cartOverlay.style.display = 'block';

									// Load giỏ hàng
									fetch('GioHangServlet?action=view')
										.then(response => response.json())
										.then(cartData => {
											if (cartData.status === 'success') {
												// Render giỏ hàng
												renderCartItems(cartData.items);

												// Đợi render xong
												setTimeout(() => {
													// ✅ BỎ CHỌN TẤT CẢ
													document.querySelectorAll('.cart-item-checkbox').forEach(cb => {
														cb.checked = false;
													});

													// ✅ CHỈ CHỌN SẢN PHẨM VỪA THÊM
													const targetCheckbox = document.querySelector(`.cart-item-checkbox[data-masp="${maSP}"]`);
													if (targetCheckbox) {
														targetCheckbox.checked = true;
														console.log('✅ Đã chọn sản phẩm:', maSP);
													} else {
														console.warn('⚠️ Không tìm thấy checkbox cho sản phẩm:', maSP);
													}

													// Cập nhật tổng tiền
													updateTotalPrice();

												}, 200); // Tăng thời gian chờ lên 200ms

												// Hiển thị thông báo
												showToast('Vui lòng kiểm tra và thanh toán!', 'success');
											}
										})
										.catch(err => {
											console.error('Lỗi load giỏ hàng:', err);
											showToast('Lỗi tải giỏ hàng', 'error');
										});
								} else {
									console.error('❌ Không tìm thấy cartOverlay');
								}

							} else if (data.status === 'not_logged_in') {
								showToast('Vui lòng đăng nhập!', 'error');
								showAuthModal();
							} else {
								showToast('Lỗi: ' + data.message, 'error');
							}
						})
						.catch(err => {
							console.error('Lỗi thêm vào giỏ:', err);
							showToast('Lỗi kết nối server', 'error');
						});
				})
				.catch(err => {
					console.error('Lỗi kiểm tra session:', err);
				});
		}
	});

	console.log('✅ Message listener đã được thêm!');

	//  Xử lý hiệu ứng chọn phương thức thanh toán
	document.body.addEventListener('change', function(e) {
		if (e.target && e.target.name === 'payment-method') {
			// Xóa class selected khỏi tất cả
			document.querySelectorAll('.payment-option').forEach(opt => {
				opt.classList.remove('selected');
			});

			// Thêm class selected cho option được chọn
			const selectedOption = e.target.closest('.payment-option');
			if (selectedOption) {
				selectedOption.classList.add('selected');
			}
		}
	});

	// Đặt mặc định COD được chọn khi load
	document.addEventListener('DOMContentLoaded', function() {
		const codOption = document.querySelector('.payment-option.cod');
		if (codOption) {
			codOption.classList.add('selected');
		}
	});

	
	// XỬ LÝ MODAL THÔNG TIN NGƯỜI DÙNG


	// KHAI BÁO CÁC HÀM Ở PHẠM VI GLOBAL
	window.openUserInfo = function() {
		// Kiểm tra đăng nhập
		fetch('checkSession')
			.then(response => response.json())
			.then(data => {
				if (data.loggedIn) {
					$('#userInfoModal').addClass('show');
					loadUserInfo();
				} else {
					showToast('Vui lòng đăng nhập để xem thông tin!', 'error');
					showAuthModal();
					if (authContainer) authContainer.classList.remove('right-panel-active');
				}
			})
			.catch(err => console.error('Lỗi kiểm tra session:', err));
	};

	window.closeUserInfo = function() {
		$('#userInfoModal').removeClass('show');
	};

	window.showEditForm = function() {
		$('#view-mode').hide();
		$('#edit-mode').addClass('active');
	};

	window.cancelEdit = function() {
		$('#edit-mode').removeClass('active');
		$('#view-mode').show();
	};

	window.changeAvatar = function() {

		showToast('Chức năng upload avatar đang phát triển', 'error');

	};

	window.goToOrderTracking = function() {
		window.location.href = 'orderTracking.jsp';
	};

	// Hàm load thông tin user (không cần window vì chỉ dùng nội bộ)
	function loadUserInfo() {
		$('#user-info-body').html('<div class="loading-spinner"><i class="fas fa-spinner fa-spin"></i><p>Đang tải thông tin...</p></div>');

		fetch('UserInfoServlet?action=getInfo')
			.then(response => response.json())
			.then(user => {
				if (user.email) {
					renderUserInfo(user);
				} else {
					$('#user-info-body').html('<p style="text-align: center; color: #999;">Không thể tải thông tin</p>');
				}
			})
			.catch(err => {
				console.error('Lỗi load user info:', err);
				$('#user-info-body').html('<p style="text-align: center; color: red;">Lỗi kết nối</p>');
			});
	}

	function renderUserInfo(user) {
		const avatarUrl = user.avatar || 'images/default-avatar.png';
		const ngaySinh = user.ngaySinh ? new Date(user.ngaySinh).toLocaleDateString('vi-VN') : 'Chưa cập nhật';
		const gioiTinh = user.gioiTinh || 'Chưa cập nhật';
		const diaChi = user.diaChi || 'Chưa cập nhật';
		const soDienThoai = user.soDienThoai || 'Chưa cập nhật';

		const html = `
	        <div class="user-profile-header">
	            <div class="avatar-container">
	                <img src="${avatarUrl}" alt="Avatar" class="user-avatar" id="user-avatar-img" onerror="this.src='images/default-avatar.png'">
	                <button class="avatar-upload-btn" onclick="changeAvatar()">
	                    <i class="fas fa-camera"></i>
	                </button>
	            </div>
	            <div class="user-name-display">${user.name || 'Người dùng'}</div>
	            <div class="user-email-display">${user.email}</div>
	        </div>
	        
	        <!-- View Mode -->
	        <div id="view-mode">
	            <div class="info-section">
	                <h3><i class="fas fa-user-circle"></i> Thông tin cá nhân</h3>
	                <div class="info-item">
	                    <span class="info-label"><i class="fas fa-birthday-cake"></i> Ngày sinh</span>
	                    <span class="info-value ${user.ngaySinh ? '' : 'empty'}">${ngaySinh}</span>
	                </div>
	                <div class="info-item">
	                    <span class="info-label"><i class="fas fa-venus-mars"></i> Giới tính</span>
	                    <span class="info-value ${user.gioiTinh ? '' : 'empty'}">${gioiTinh}</span>
	                </div>
	                <div class="info-item">
	                    <span class="info-label"><i class="fas fa-phone"></i> Số điện thoại</span>
	                    <span class="info-value ${user.soDienThoai ? '' : 'empty'}">${soDienThoai}</span>
	                </div>
	                <div class="info-item">
	                    <span class="info-label"><i class="fas fa-map-marker-alt"></i> Địa chỉ</span>
	                    <span class="info-value ${user.diaChi ? '' : 'empty'}">${diaChi}</span>
	                </div>
	            </div>
	            
	            <div class="action-buttons">
	                <button class="btn-primary" onclick="showEditForm()">
	                    <i class="fas fa-edit"></i> Chỉnh sửa
	                </button>
	                <button class="btn-secondary" onclick="goToOrderTracking()">
	                    <i class="fas fa-box"></i> Đơn hàng
	                </button>
	            </div>
	        </div>
	        
	        <!-- Edit Mode -->
	        <div id="edit-mode" class="edit-form">
	            <form id="edit-user-form">
	                <div class="form-group">
	                    <label><i class="fas fa-user"></i> Họ và tên</label>
	                    <input type="text" name="name" value="${user.name || ''}" required>
	                </div>
	                
	                <div class="form-group">
	                    <label><i class="fas fa-birthday-cake"></i> Ngày sinh</label>
	                    <input type="date" name="ngaySinh" value="${user.ngaySinh ? user.ngaySinh.split('T')[0] : ''}">
	                </div>
	                
	                <div class="form-group">
	                    <label><i class="fas fa-venus-mars"></i> Giới tính</label>
	                    <select name="gioiTinh">
	                        <option value="">-- Chọn giới tính --</option>
	                        <option value="Nam" ${user.gioiTinh === 'Nam' ? 'selected' : ''}>Nam</option>
	                        <option value="Nữ" ${user.gioiTinh === 'Nữ' ? 'selected' : ''}>Nữ</option>
	                        <option value="Khác" ${user.gioiTinh === 'Khác' ? 'selected' : ''}>Khác</option>
	                    </select>
	                </div>
	                
	                <div class="form-group">
	                    <label><i class="fas fa-phone"></i> Số điện thoại</label>
	                    <input type="tel" name="soDienThoai" value="${user.soDienThoai || ''}" placeholder="0123456789">
	                </div>
	                
	                <div class="form-group">
	                    <label><i class="fas fa-map-marker-alt"></i> Địa chỉ</label>
	                    <textarea name="diaChi" placeholder="Nhập địa chỉ đầy đủ">${user.diaChi || ''}</textarea>
	                </div>
	                
	                <div class="form-actions">
	                    <button type="submit" class="btn-save">
	                        <i class="fas fa-save"></i> Lưu thay đổi
	                    </button>
	                    <button type="button" class="btn-cancel" onclick="cancelEdit()">
	                        <i class="fas fa-times"></i> Hủy
	                    </button>
	                </div>
	            </form>
	        </div>
	    `;

		$('#user-info-body').html(html);

		// Gắn sự kiện submit form
		$('#edit-user-form').on('submit', function(e) {
			e.preventDefault();
			saveUserInfo();
		});
	}

	function saveUserInfo() {
		const formData = $('#edit-user-form').serialize();

		// Hiển thị loading
		const submitBtn = $('#edit-user-form button[type="submit"]');
		const originalText = submitBtn.html();
		submitBtn.html('<i class="fas fa-spinner fa-spin"></i> Đang lưu...').prop('disabled', true);

		fetch('UserInfoServlet?action=updateInfo', {
			method: 'POST',
			headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
			body: formData
		})
			.then(response => response.json())
			.then(data => {
				if (data.status === 'success') {
					showToast(data.message, 'success');

					// Reload thông tin
					setTimeout(() => {
						loadUserInfo();
					}, 1000);
				} else {
					showToast(data.message || 'Không thể cập nhật thông tin', 'error');
					submitBtn.html(originalText).prop('disabled', false);
				}
			})
			.catch(err => {
				console.error('Lỗi cập nhật:', err);
				showToast('Lỗi kết nối server', 'error');
				submitBtn.html(originalText).prop('disabled', false);
			});
	}

	// Gắn sự kiện click cho nút profile
	$('.profile-button').on('click', function(e) {
		e.preventDefault();
		openUserInfo();
	});

	// Đóng modal khi click bên ngoài
	$('#userInfoModal').on('click', function(e) {
		if (e.target.id === 'userInfoModal') {
			closeUserInfo();
		}
	});

	// Đóng modal khi nhấn ESC
	$(document).on('keydown', function(e) {
		if (e.key === 'Escape' && $('#userInfoModal').hasClass('show')) {
			closeUserInfo();
		}
	});
}); 
