// ==================== CÁC HÀM TIỆN ÍCH ====================

function formatCurrency(value) {
    if (value == null || isNaN(value)) return '0₫';
    return new Intl.NumberFormat('vi-VN', { 
        style: 'currency', 
        currency: 'VND' 
    }).format(value);
}

/**
 * Tạo chuỗi sao rating
 */
function taoSao(rating) {
    if (rating == null || rating < 0 || rating > 5) {
        rating = 0;
    }
    const soNguyen = Math.floor(rating);
    const phanThapPhan = rating - soNguyen;
    let saoHtml = '';

    for (let i = 0; i < 5; i++) {
        if (i < soNguyen) {
            saoHtml += '★';
        } else if (i === soNguyen && phanThapPhan >= 0.5) {
            saoHtml += '★';
        } else {
            saoHtml += '☆';
        }
    }
    return saoHtml;
}

/**
 * Parse đặc điểm từ chuỗi hoặc JSON
 */
function parseDacDiem(dacDiem) {
    if (!dacDiem || typeof dacDiem !== 'string' || dacDiem.trim() === '' || dacDiem === 'null') {
        return taoDefaultDacDiem();
    }

    let dacDiemArray = [];
    
    // Thử parse JSON
    if (dacDiem.startsWith('[') && dacDiem.endsWith(']')) {
        try {
            dacDiemArray = JSON.parse(dacDiem);
            if (!Array.isArray(dacDiemArray)) {
                dacDiemArray = [];
            }
        } catch (e) {
            dacDiemArray = [];
        }
    }

    // Nếu không phải JSON, tách chuỗi
    if (dacDiemArray.length === 0) {
        const delimiters = /[;\n,]/;
        dacDiemArray = dacDiem.split(delimiters)
            .map(dd => dd.trim())
            .filter(dd => dd.length > 0);
    }

    if (dacDiemArray.length > 0) {
        return dacDiemArray.map(dd => `<li>${dd}</li>`).join('');
    } else {
        return taoDefaultDacDiem();
    }
}

/**
 * Tạo đặc điểm mặc định
 */
function taoDefaultDacDiem() {
    return `
        <li>Chất lượng cao cấp</li>
        <li>Thiết kế hiện đại</li>
        <li>Dễ dàng sử dụng</li>
        <li>Bền đẹp theo thời gian</li>
    `;
}

// ==================== XỬ LÝ GIỎ HÀNG ====================

function addToCart(maSP) {
    console.log('🛒 addToCart được gọi với mã SP:', maSP);
    
    // ✅ KIỂM TRA: Đảm bảo maSP hợp lệ
    if (!maSP) {
        console.error('❌ Mã sản phẩm không hợp lệ');
        alert('Lỗi: Không có mã sản phẩm');
        return;
    }
    
    fetch('GioHangServlet', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `action=add&maSP=${maSP}`
    })
    .then(response => {
        console.log('📨 Response status:', response.status);
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        return response.json();
    })
    .then(data => {
        console.log('📊 Response data:', data);
        
        if (data.status === 'success') {
            // Gọi hàm showToast của trang cha (index.jsp)
            if (window.parent && typeof window.parent.showToast === 'function') {
                window.parent.showToast('Đã thêm sản phẩm vào giỏ hàng!', 'success');
            } else {
                alert('Đã thêm sản phẩm vào giỏ hàng!');
            }
        } else if (data.status === 'not_logged_in') {
            if (window.parent && typeof window.parent.showToast === 'function') {
                window.parent.showToast('Vui lòng đăng nhập để thêm sản phẩm!', 'error');
            } else {
                alert('Vui lòng đăng nhập để thêm sản phẩm!');
            }
            
            // Mở modal login
            if (window.parent && typeof window.parent.showAuthModal === 'function') {
                window.parent.showAuthModal();
            }
        } else {
            const errorMsg = data.message || 'Lỗi không xác định';
            if (window.parent && typeof window.parent.showToast === 'function') {
                window.parent.showToast('Lỗi: ' + errorMsg, 'error');
            } else {
                alert('Lỗi: ' + errorMsg);
            }
        }
    })
    .catch(err => {
        console.error('💥 Lỗi fetch addToCart:', err);
        if (window.parent && typeof window.parent.showToast === 'function') {
            window.parent.showToast('Lỗi kết nối đến server.', 'error');
        } else {
            alert('Lỗi kết nối đến server.');
        }
    });
}


/**
 * Xử lý khi nhấn Thêm Giỏ Hàng
 */
function xuLyThemGioHang(maSP, tenSP) {
    console.log('Xử lý THÊM GIỎ HÀNG:', maSP, tenSP);
    
    // Gọi hàm addToCart để xử lý thêm vào giỏ hàng
    addToCart(maSP);
    dongModal();
}

// ==================== ✅ THÊM XỬ LÝ NÚT MUA NGAY ====================

/**
 * Xử lý nút "Mua Ngay" - Gửi message đến parent window
 */
function xuLyMuaNgay(maSP, tenSP) {
    console.log('🚀 Xử lý MUA NGAY:', maSP, tenSP);
    
    // ✅ KIỂM TRA: Đảm bảo maSP hợp lệ
    if (!maSP) {
        console.error('❌ Mã sản phẩm không hợp lệ');
        if (window.parent && typeof window.parent.showToast === 'function') {
            window.parent.showToast('Lỗi: Không có mã sản phẩm', 'error');
        } else {
            alert('Lỗi: Không có mã sản phẩm');
        }
        return;
    }
    
    // ✅ GỬI MESSAGE ĐẾN PARENT WINDOW để xử lý "Mua Ngay"
    try {
        window.parent.postMessage({
            action: 'buyNow',
            maSP: maSP,
            tenSP: tenSP
        }, '*');
        
        console.log('✅ Đã gửi message buyNow đến parent:', maSP);
        
    } catch (error) {
        console.error('❌ Lỗi khi gửi message đến parent:', error);
        alert('Lỗi: Không thể thực hiện mua ngay');
    }
    
    // Đóng modal nếu đang mở
    dongModal();
}

// ==================== XỬ LÝ MODAL ====================

/**
 * Hiển thị modal và fetch dữ liệu từ server
 */
function hienThiModalTuServer(maSP) {
    const modal = document.getElementById('modal-chi-tiet');
    if (!modal || !maSP) {
        console.error('Không tìm thấy modal hoặc mã sản phẩm không hợp lệ');
        return;
    }

    console.log('Đang lấy chi tiết sản phẩm:', maSP);
    
    // Hiển thị modal ngay
    modal.style.display = 'flex';
    requestAnimationFrame(() => {
        modal.style.opacity = '1';
    });
    document.body.style.overflow = 'hidden';

    // Reset nội dung về trạng thái đang tải
    document.getElementById('modal-ten').textContent = 'Đang tải...';
    document.getElementById('modal-anh').src = appContextPath + '/img/placeholder.png';
    document.getElementById('modal-gia').textContent = '0₫';
    document.getElementById('modal-gia-goc').style.display = 'none';
    document.getElementById('modal-sao').textContent = '☆☆☆☆☆';
    document.getElementById('modal-rating-text').textContent = '(Đang tải)';
    document.getElementById('modal-mota').textContent = 'Đang tải mô tả...';
    document.getElementById('modal-dacdiem').innerHTML = '<li>Đang tải đặc điểm...</li>';

    // Fetch dữ liệu từ servlet
    fetch(`${appContextPath}/productDetail?maSP=${encodeURIComponent(maSP)}`)
        .then(response => {
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            return response.json();
        })
        .then(sanPham => {
            console.log('Nhận được dữ liệu sản phẩm:', sanPham);

            // Cập nhật ảnh
            const modalAnh = document.getElementById('modal-anh');
            if (modalAnh) {
                modalAnh.src = `${appContextPath}/${sanPham.anhsp}`;
                modalAnh.alt = sanPham.tenSP || 'Sản phẩm';
                // Xử lý lỗi ảnh
                modalAnh.onerror = function() {
                    this.src = `${appContextPath}/images/placeholder.png`;
                };
            }

            // Cập nhật tên
            document.getElementById('modal-ten').textContent = sanPham.tenSP || 'Sản phẩm';

            // Cập nhật giá
            document.getElementById('modal-gia').textContent = formatCurrency(sanPham.giaban);
            
            const giaGocElement = document.getElementById('modal-gia-goc');
            if (sanPham.giagoc && sanPham.giagoc > sanPham.giaban) {
                giaGocElement.textContent = formatCurrency(sanPham.giagoc);
                giaGocElement.style.display = 'inline';
            } else {
                giaGocElement.style.display = 'none';
            }

            // Cập nhật rating
            const soSao = sanPham.sosao || 0;
            document.getElementById('modal-sao').textContent = taoSao(soSao);
            document.getElementById('modal-rating-text').textContent = 
                `(${sanPham.sosao != null ? `${sanPham.sosao}/5` : 'Chưa ĐG'})`;

            // Cập nhật mô tả
            document.getElementById('modal-mota').textContent = 
                sanPham.mota || 'Sản phẩm chất lượng cao, được nhiều khách hàng tin dùng.';

            // Cập nhật đặc điểm
            document.getElementById('modal-dacdiem').innerHTML = parseDacDiem(sanPham.dacdiem);
            
            // Lưu thông tin sản phẩm vào modal
            modal.dataset.currentProductId = sanPham.maSP;
            modal.dataset.currentProductName = sanPham.tenSP;

        })
        .catch(error => {
            console.error('Lỗi khi fetch chi tiết sản phẩm:', error);
            alert('Không thể tải chi tiết sản phẩm. Vui lòng thử lại sau.');
            dongModal();
        });
}

/**
 * Đóng modal
 */
function dongModal() {
    const modal = document.getElementById('modal-chi-tiet');
    if (modal) {
        modal.style.opacity = '0';
        setTimeout(() => {
            modal.style.display = 'none';
        }, 300);
    }
    document.body.style.overflow = 'auto';
}

// ==================== XỬ LÝ NÚT HÀNH ĐỘNG ====================

/**
 * Hiệu ứng button khi thêm vào giỏ
 */
function hienThiHieuUngThemGio(button) {
    if (!button) return;
    
    const textGoc = button.textContent;
    const bgGoc = button.style.background;
    
    button.textContent = '✓ Đã thêm';
    button.style.background = '#27ae60';
    button.disabled = true;
    
    setTimeout(() => {
        button.textContent = textGoc;
        button.style.background = bgGoc;
        button.disabled = false;
    }, 2000);
}

// ==================== KHỞI TẠO ====================

/**
 * Gán sự kiện cho tất cả các thành phần
 */
function khoiTao() {
    console.log('✓ Khởi tạo product page...');
    
    const modal = document.getElementById('modal-chi-tiet');
    if (!modal) {
        console.error('Không tìm thấy #modal-chi-tiet');
        return;
    }

    // Thiết lập transition cho modal
    modal.style.transition = 'opacity 0.3s ease';
    modal.style.opacity = '0';

    // === 1. Gán sự kiện cho link "Xem chi tiết" ===
    document.querySelectorAll('.xem-chi-tiet').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            const productCard = this.closest('.product-card');
            const maSP = productCard ? productCard.dataset.productId : null;
            
            if (maSP) {
                hienThiModalTuServer(maSP);
            } else {
                console.error('Không tìm thấy data-product-id');
            }
        });
    });

    // === 2. Gán sự kiện cho thẻ sản phẩm (click vào card) ===
    document.querySelectorAll('.product-card').forEach(card => {
        card.style.cursor = 'pointer';
        card.addEventListener('click', function(e) {
            // Không mở modal nếu click vào button
            if (e.target.closest('button') || e.target.closest('.xem-chi-tiet')) {
                return;
            }
            
            const maSP = this.dataset.productId;
            if (maSP) {
                hienThiModalTuServer(maSP);
            }
        });
    });

    // === 3. ✅ Gán sự kiện cho nút "Mua ngay" TRÊN CARD ===
    document.querySelectorAll('.buy-now-btn').forEach(btn => {
        if (!btn.closest('#modal-chi-tiet')) {
            btn.addEventListener('click', function(e) {
                e.preventDefault();
                e.stopPropagation();
                
                const card = this.closest('.product-card');
                const maSP = card ? card.dataset.productId : this.getAttribute('data-masp');
				const tenSPElement = card ? card.querySelector('.product-name') : null;
				const tenSP = (tenSPElement && tenSPElement.textContent) ? tenSPElement.textContent : 'Sản phẩm';
                
                console.log('🔵 Click Mua Ngay trên CARD:', maSP);
                
                if (maSP) {
                    xuLyMuaNgay(maSP, tenSP);
                } else {
                    console.error('❌ Không tìm thấy mã sản phẩm');
                }
            });
        }
    });

    // === 4. Gán sự kiện cho TẤT CẢ các nút "Thêm vào giỏ" ===
	 document.body.addEventListener('click', function(e) {
	        // Tìm nút .add-to-cart-btn gần nhất
	        const button = e.target.closest('.add-to-cart-btn');
	        
	        if (button) {
	            e.preventDefault();
	            e.stopPropagation();
	            
	            const maSP = button.getAttribute('data-masp');
	            console.log('🔍 Nút được click, maSP:', maSP);
	            
	            if (maSP) {
	                addToCart(maSP);
	            } else {
	                console.error('❌ Nút thiếu data-masp');
	            }
	        }
	    });
	    
	    console.log('✅ Đã gán event listener cho giỏ hàng!');
	
    // === 5. Gán sự kiện đóng modal ===
    const nutDong = document.getElementById('nut-dong');
    if (nutDong) {
        nutDong.addEventListener('click', dongModal);
    }

    // Click vào nền mờ
    modal.addEventListener('click', function(e) {
        if (e.target === modal) {
            dongModal();
        }
    });

    // Phím ESC
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && modal.style.display === 'flex') {
            dongModal();
        }
    });

    // === 6. ✅ Gán sự kiện cho nút TRONG MODAL ===
    const nutMuaModal = document.getElementById('modal-nut-mua');
    if (nutMuaModal) {
        nutMuaModal.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            const maSP = modal.dataset.currentProductId;
            const tenSP = modal.dataset.currentProductName;
            
            console.log('🔵 Click Mua Ngay TRONG MODAL:', maSP);
            
            if (maSP) {
                xuLyMuaNgay(maSP, tenSP);
            } else {
                console.error('❌ Không có thông tin sản phẩm trong modal');
            }
        });
    }

    const nutThemModal = document.getElementById('modal-nut-them');
    if (nutThemModal) {
        nutThemModal.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            const maSP = modal.dataset.currentProductId;
            const tenSP = modal.dataset.currentProductName;
            if (maSP) {
                hienThiHieuUngThemGio(this);
                xuLyThemGioHang(maSP, tenSP);
            }
        });
    }

    console.log('✓ Gán sự kiện thành công!');
}

// Chờ DOM load xong rồi khởi tạo
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', khoiTao);
} else {
    khoiTao();
}