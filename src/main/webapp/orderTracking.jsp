<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Theo dõi đơn hàng</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="css/mystyle.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            padding: 30px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #FFD700;
        }

        .header h1 {
            color: #333;
            font-size: 28px;
        }

        .btn-back {
            background: #FFD700;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }

        .btn-back:hover {
            background: #FFA500;
            transform: translateY(-2px);
        }

        .orders-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .order-card {
            border: 2px solid #eee;
            border-radius: 12px;
            padding: 20px;
            transition: all 0.3s;
        }

        .order-card:hover {
            border-color: #FFD700;
            box-shadow: 0 5px 20px rgba(255, 215, 0, 0.2);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #f0f0f0;
        }

        .order-id {
            font-weight: bold;
            color: #333;
            font-size: 16px;
        }

        .order-date {
            color: #666;
            font-size: 14px;
        }

        .order-status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-processing {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-shipped {
            background: #d4edda;
            color: #155724;
        }

        .status-delivered {
            background: #d4edda;
            color: #155724;
        }

        .status-cancelled {
            background: #f8d7da;
            color: #721c24;
        }

        .order-items {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-bottom: 15px;
        }

        .order-item {
            display: flex;
            gap: 15px;
            padding: 10px;
            background: #f9f9f9;
            border-radius: 8px;
        }

        .item-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .item-quantity {
            color: #666;
            font-size: 14px;
        }

        .item-price {
            color: #d00000;
            font-weight: bold;
            font-size: 16px;
        }

        .order-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #f0f0f0;
            flex-wrap: wrap;
            gap: 15px;
        }

        .order-total {
            font-size: 18px;
            font-weight: bold;
            color: #d00000;
        }

        .order-actions {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .btn-cancel {
            background: #dc3545;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-cancel:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(220, 53, 69, 0.3);
        }

        .btn-cancel:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
        }

        .btn-cancel i {
            font-size: 14px;
        }

        .payment-method {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            background: #f0f0f0;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            color: #555;
            margin-top: 8px;
        }

        .payment-method i {
            font-size: 16px;
        }

        .payment-cod { background: #d4edda; color: #155724; }
        .payment-bank { background: #d1ecf1; color: #0c5460; }
        .payment-qr { background: #fff3cd; color: #856404; }
        .payment-card { background: #e7d4f8; color: #6a1b9a; }
        .payment-wallet { background: #d1f4f7; color: #00838f; }

        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .empty-message i {
            font-size: 80px;
            margin-bottom: 20px;
            color: #ddd;
        }

        .loading {
            text-align: center;
            padding: 40px;
            color: #666;
        }

        .loading i {
            font-size: 40px;
            color: #FFD700;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-shopping-bag"></i> Đơn hàng của tôi</h1>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn-back">
                <i class="fas fa-arrow-left"></i> Quay lại
            </a>
        </div>

        <div id="orders-container" class="orders-list">
            <div class="loading">
                <i class="fas fa-spinner fa-spin"></i>
                <p>Đang tải đơn hàng...</p>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            loadOrders();
        });

        function loadOrders() {
            $.ajax({
                url: 'OrderTrackingServlet',
                type: 'GET',
                dataType: 'json',
                success: function(response) {
                    console.log('Response:', response);
                    if (response.status === 'success') {
                        renderOrders(response.orders);
                    } else if (response.status === 'not_logged_in') {
                        $('#orders-container').html(
                            '<div class="empty-message">' +
                            '<i class="fas fa-user-lock"></i>' +
                            '<h3>Vui lòng đăng nhập để xem đơn hàng</h3>' +
                            '</div>'
                        );
                    } else {
                        $('#orders-container').html(
                            '<div class="empty-message">' +
                            '<i class="fas fa-exclamation-triangle"></i>' +
                            '<h3>Không thể tải đơn hàng</h3>' +
                            '</div>'
                        );
                    }
                },
                error: function(xhr, status, error) {
                    console.error('Error:', error);
                    $('#orders-container').html(
                        '<div class="empty-message">' +
                        '<i class="fas fa-exclamation-triangle"></i>' +
                        '<h3>Lỗi kết nối server</h3>' +
                        '<p>' + error + '</p>' +
                        '</div>'
                    );
                }
            });
        }

        function renderOrders(orders) {
            console.log('Rendering orders:', orders);
            
            if (!orders || orders.length === 0) {
                $('#orders-container').html(
                    '<div class="empty-message">' +
                    '<i class="fas fa-box-open"></i>' +
                    '<h3>Bạn chưa có đơn hàng nào</h3>' +
                    '<p>Hãy đi mua sắm thôi!</p>' +
                    '</div>'
                );
                return;
            }

            var html = '';
            orders.forEach(function(order) {
                html += renderOrderCard(order);
            });
            $('#orders-container').html(html);
        }

        function renderOrderCard(order) {
            var statusClass = 'status-' + order.trangThai;
            var statusText = getStatusText(order.trangThai);
            
            // Lấy thông tin phương thức thanh toán
            var paymentInfo = getPaymentMethodInfo(order.phuongThucTT);
            
            var itemsHtml = '';
            if (order.danhSachChiTiet && order.danhSachChiTiet.length > 0) {
                order.danhSachChiTiet.forEach(function(item) {
                    var imagePath = item.anhSP || 'images/placeholder.png';
                    itemsHtml += 
                        '<div class="order-item">' +
                            '<img src="' + imagePath + '" alt="' + item.tenSP + '" class="item-image" onerror="this.src=\'images/placeholder.png\'">' +
                            '<div class="item-info">' +
                                '<div class="item-name">' + item.tenSP + '</div>' +
                                '<div class="item-quantity">Số lượng: ' + item.soLuong + '</div>' +
                            '</div>' +
                            '<div class="item-price">' + formatCurrency(item.donGia) + '</div>' +
                        '</div>';
                });
            }

            return '<div class="order-card">' +
                    '<div class="order-header">' +
                        '<div>' +
                            '<div class="order-id">Mã đơn: ' + order.maHoaDon + '</div>' +
                            '<div class="order-date">' + formatDate(order.ngayTao) + '</div>' +
                        '</div>' +
                        '<span class="order-status ' + statusClass + '">' + statusText + '</span>' +
                    '</div>' +
                    '<div class="order-items">' +
                        itemsHtml +
                    '</div>' +
                    '<div class="order-footer">' +
                        '<div>' +
                            '<div class="order-total">' +
                                'Tổng tiền: ' + formatCurrency(order.tongTien) +
                            '</div>' +
                            '<div class="payment-method payment-' + paymentInfo.className + '">' +
                                '<i class="' + paymentInfo.icon + '"></i>' +
                                '<span>' + paymentInfo.text + '</span>' +
                            '</div>' +
                        '</div>' +
                        '<div class="order-actions">' +
                            getCancelButton(order.maHoaDon, order.trangThai) +
                        '</div>' +
                    '</div>' +
                '</div>';
        }

        function getStatusText(status) {
            var statusMap = {
                'pending': 'Chờ xử lý',
                'processing': 'Đang xử lý',
                'shipped': 'Đang giao',
                'delivered': 'Đã giao',
                'cancelled': 'Đã hủy'
            };
            return statusMap[status] || status;
        }

        function getPaymentMethodInfo(method) {
            var paymentMap = {
                'COD': {
                    text: 'Thanh toán khi nhận hàng (COD)',
                    icon: 'fas fa-hand-holding-usd',
                    className: 'cod'
                },
                'BANK': {
                    text: 'Chuyển khoản ngân hàng',
                    icon: 'fas fa-university',
                    className: 'bank'
                },
                'QR': {
                    text: 'Thanh toán mã QR',
                    icon: 'fas fa-qrcode',
                    className: 'qr'
                },
                'CARD': {
                    text: 'Thẻ tín dụng/ghi nợ',
                    icon: 'fas fa-credit-card',
                    className: 'card'
                },
                'WALLET': {
                    text: 'Ví điện tử',
                    icon: 'fas fa-wallet',
                    className: 'wallet'
                }
            };
            
            return paymentMap[method] || {
                text: 'Chưa xác định',
                icon: 'fas fa-question-circle',
                className: 'cod'
            };
        }

        function getCancelButton(maHoaDon, trangThai) {
            // Chỉ cho phép hủy đơn hàng ở trạng thái 'pending' hoặc 'processing'
            if (trangThai === 'pending' || trangThai === 'processing') {
                return '<button class="btn-cancel" onclick="cancelOrder(\'' + maHoaDon + '\')">' +
                       '<i class="fas fa-times-circle"></i> Hủy đơn hàng' +
                       '</button>';
            }
            return '';
        }

        function cancelOrder(maHoaDon) {
            if (!confirm('Bạn có chắc chắn muốn hủy đơn hàng ' + maHoaDon + ' không?')) {
                return;
            }

            $.ajax({
                url: 'CancelOrderServlet',
                type: 'POST',
                data: { maHoaDon: maHoaDon },
                dataType: 'json',
                success: function(response) {
                    if (response.status === 'success') {
                    	showToast('Hủy đơn hàng thành công!', 'success');
                        loadOrders(); 
                    } else {
                        alert('Lỗi: ' + response.message);
                    }
                },
                error: function(xhr, status, error) {
                    console.error('Error:', error);
                    alert('Không thể hủy đơn hàng. Vui lòng thử lại sau.');
                }
            });
        }

        function formatCurrency(value) {
            if (value == null || isNaN(value)) return '0₫';
            return new Intl.NumberFormat('vi-VN', { 
                style: 'currency', 
                currency: 'VND' 
            }).format(value);
        }

        function formatDate(dateString) {
            if (!dateString) return '';
            var date = new Date(dateString);
            return date.toLocaleString('vi-VN');
        }
        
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
        
    </script>
</body>
</html>