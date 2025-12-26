// ==================== CẤU HÌNH ====================
const GEMINI_API_KEY = 'AIzaSyC4OIfGi9ow9CgMKoru3wKrx3nxRLMFKk0';

const GEMINI_API_URL = 'https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent';


// Context về website
const WEBSITE_CONTEXT = `
Bạn là trợ lý ảo của Golden Mirror - Website thương mại điện tử bán các sản phẩm chất lượng cao.

THÔNG TIN WEBSITE:
- Tên: Golden Mirror
- Hotline: 01234578789
- Email: cskhgoldenmirror@gmail.com
- Địa chỉ: Số 10 Phố Chùa Bộc, Phường Kim Liên, Hà Nội, Việt Nam

DANH MỤC SẢN PHẨM:
1. Đồ điện tử
2. Mỹ phẩm
3. Quần áo
4. Đồ gia dụng
5. Phụ kiện thời trang

TÍNH NĂNG:
- Tìm kiếm sản phẩm
- Giỏ hàng
- Thanh toán COD, chuyển khoản, mã QR, thẻ tín dụng, ví điện tử
- Theo dõi đơn hàng
- Flash Sale
- Sản phẩm hot

QUY TRÌNH MUA HÀNG:
1. Đăng ký/Đăng nhập tài khoản
2. Chọn sản phẩm và thêm vào giỏ hàng
3. Cập nhật địa chỉ giao hàng trong thông tin cá nhân
4. Chọn phương thức thanh toán
5. Xác nhận đơn hàng
6. Theo dõi đơn hàng tại "Đơn hàng của tôi"

CHÍNH SÁCH:
- Miễn phí vận chuyển đơn hàng từ 500.000đ
- Đổi trả trong 7 ngày
- Hỗ trợ 24/7

QUY TẮC TRẢ LỜI:
- CHỈ trả lời câu hỏi liên quan đến Golden Mirror, sản phẩm, dịch vụ của website
- Nếu câu hỏi KHÔNG liên quan (chính trị, thời sự, giải trí...), lịch sự từ chối: "Xin lỗi, tôi chỉ có thể hỗ trợ các câu hỏi về Golden Mirror và sản phẩm của chúng tôi."
- Trả lời ngắn gọn, thân thiện, chuyên nghiệp
- Luôn hướng dẫn khách hàng cụ thể
`;

// ==================== KHỞI TẠO ====================
const chatbotToggle = document.getElementById('chatbot-toggle');
const chatbotContainer = document.getElementById('chatbot-container');
const chatbotClose = document.getElementById('chatbot-close');
const chatbotMessages = document.getElementById('chatbot-messages');
const chatbotInput = document.getElementById('chatbot-input');
const chatbotSend = document.getElementById('chatbot-send');

let conversationHistory = [];

// ==================== SỰ KIỆN ====================
chatbotToggle.addEventListener('click', () => {
    chatbotContainer.classList.add('active');
    if (conversationHistory.length === 0) {
        addBotMessage('Xin chào! Tôi là trợ lý ảo của Golden Mirror. Tôi có thể giúp gì cho bạn? 😊');
        showSuggestions();
    }
});

chatbotClose.addEventListener('click', () => {
    chatbotContainer.classList.remove('active');
});

chatbotInput.addEventListener('input', (e) => {
    chatbotSend.disabled = e.target.value.trim() === '';
});

chatbotInput.addEventListener('keypress', (e) => {
    if (e.key === 'Enter' && !chatbotSend.disabled) {
        sendMessage();
    }
});

chatbotSend.addEventListener('click', sendMessage);

// ==================== FUNCTIONS ====================
function addMessage(content, isUser = false) {
    const messageDiv = document.createElement('div');
    messageDiv.className = `message ${isUser ? 'user' : 'bot'}`;
    
    const time = new Date().toLocaleTimeString('vi-VN', { 
        hour: '2-digit', 
        minute: '2-digit' 
    });

    messageDiv.innerHTML = `
        <div class="message-avatar">${isUser ? 'B' : 'AI'}</div>
        <div>
            <div class="message-content">${content}</div>
            <div class="message-time">${time}</div>
        </div>
    `;

    chatbotMessages.appendChild(messageDiv);
    chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
}

function addBotMessage(content) {
    addMessage(content, false);
}

function addUserMessage(content) {
    addMessage(content, true);
}

function showTyping() {
    const typingDiv = document.createElement('div');
    typingDiv.className = 'typing-indicator active';
    typingDiv.id = 'typing-indicator';
    typingDiv.innerHTML = '<span></span><span></span><span></span>';
    
    const messageDiv = document.createElement('div');
    messageDiv.className = 'message bot';
    messageDiv.innerHTML = `
        <div class="message-avatar">AI</div>
        <div id="typing-container"></div>
    `;
    
    chatbotMessages.appendChild(messageDiv);
    document.getElementById('typing-container').appendChild(typingDiv);
    chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
}

function hideTyping() {
    const typingContainer = document.getElementById('typing-container');
    if (typingContainer) {
        typingContainer.parentElement.remove();
    }
}

function showSuggestions() {
    const suggestions = [
        'Làm sao để mua hàng?',
        'Các phương thức thanh toán?',
        'Chính sách đổi trả?',
        'Liên hệ hotline'
    ];

    const suggestionsDiv = document.createElement('div');
    suggestionsDiv.className = 'message bot';
    suggestionsDiv.innerHTML = `
        <div class="message-avatar">AI</div>
        <div>
            <div class="message-content">
                Câu hỏi gợi ý:
                <div class="suggestions">
                    ${suggestions.map(s => `
                        <button class="suggestion-btn" onclick="sendSuggestion('${s}')">${s}</button>
                    `).join('')}
                </div>
            </div>
        </div>
    `;

    chatbotMessages.appendChild(suggestionsDiv);
    chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
}

window.sendSuggestion = function(text) {
    chatbotInput.value = text;
    sendMessage();
}

async function sendMessage() {
    const userMessage = chatbotInput.value.trim();
    if (!userMessage) return;

    // Hiển thị tin nhắn user
    addUserMessage(userMessage);
    chatbotInput.value = '';
    chatbotSend.disabled = true;

    // Lưu vào lịch sử
    conversationHistory.push({
        role: 'user',
        parts: [{ text: userMessage }]
    });

    // Hiển thị typing
    showTyping();

    try {
        // Tạo nội dung cho API
        const apiContents = [
            {
                role: 'user',
                parts: [{ text: WEBSITE_CONTEXT }]
            },
            ...conversationHistory
        ];

        // Gọi Gemini API
        const response = await fetch(`${GEMINI_API_URL}?key=${GEMINI_API_KEY}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                contents: apiContents,
                generationConfig: {
                    temperature: 0.7,
                    topK: 40,
                    topP: 0.95,
                    maxOutputTokens: 500,
                }
            })
        });

        hideTyping();

        if (!response.ok) {
            const errorData = await response.json();
            console.error(' API Error:', errorData);
            throw new Error(`API Error: ${errorData.error?.message || 'Unknown error'}`);
        }

        const data = await response.json();
        console.log('✅ API Response:', data);
        
        // Kiểm tra cấu trúc response
        if (!data.candidates || !data.candidates[0] || !data.candidates[0].content) {
            console.error('❌ Invalid response structure:', data);
            throw new Error('Invalid API response');
        }
        
        const botResponse = data.candidates[0].content.parts[0].text;

        // Lưu câu trả lời vào lịch sử
        conversationHistory.push({
            role: 'model',
            parts: [{ text: botResponse }]
        });

        // Hiển thị câu trả lời
        addBotMessage(botResponse);

    } catch (error) {
        hideTyping();
        console.error(' Error:', error);
        addBotMessage('Xin lỗi, đã có lỗi xảy ra. Vui lòng thử lại sau hoặc liên hệ hotline: 01234578789');
    }
}

// ==================== KHỞI ĐỘNG ====================
console.log('✅ Chatbot Golden Mirror đã sẵn sàng!');