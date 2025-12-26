 function saveVoucher(btn, code) {
            if (btn.classList.contains('saved')) {
                btn.textContent = 'Lưu';
                btn.classList.remove('saved');
            } else {
                btn.textContent = '✓ Đã lưu';
                btn.classList.add('saved');
                
                // Thông báo đã lưu
                console.log('Đã lưu voucher:', code);
            }
        }