<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🚀 DevOps Message Center</title>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@300;400;600;700;800;900&family=Fira+Code:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary: #00d4ff;
            --secondary: #7c3aed;
            --accent: #00ff88;
            --warning: #ff6b35;
            --dark: #0a0a1a;
            --darker: #050510;
            --glass: rgba(255, 255, 255, 0.05);
        }
		/*test*/
        body {
            font-family: 'Heebo', sans-serif;
            min-height: 100vh;
            background: var(--darker);
            display: flex;
            justify-content: center;
            align-items: center;
            overflow-x: hidden;
            position: relative;
        }

        /* Animated grid background */
        .grid-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                linear-gradient(rgba(0, 212, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 212, 255, 0.03) 1px, transparent 1px);
            background-size: 50px 50px;
            animation: gridMove 20s linear infinite;
            z-index: 0;
        }

        @keyframes gridMove {
            0% { transform: perspective(500px) rotateX(60deg) translateY(0); }
            100% { transform: perspective(500px) rotateX(60deg) translateY(50px); }
        }

        /* Cyber lines */
        .cyber-line {
            position: fixed;
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--primary), transparent);
            animation: cyberLine 3s ease-in-out infinite;
            opacity: 0.5;
        }

        @keyframes cyberLine {
            0%, 100% { transform: scaleX(0); opacity: 0; }
            50% { transform: scaleX(1); opacity: 0.5; }
        }

        /* Floating orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.4;
            animation: orbFloat 15s ease-in-out infinite;
            z-index: 1;
        }

        .orb-1 {
            width: 400px;
            height: 400px;
            background: var(--primary);
            top: -100px;
            right: -100px;
        }

        .orb-2 {
            width: 300px;
            height: 300px;
            background: var(--secondary);
            bottom: -50px;
            left: -50px;
            animation-delay: -5s;
        }

        .orb-3 {
            width: 250px;
            height: 250px;
            background: var(--accent);
            top: 50%;
            left: 20%;
            animation-delay: -10s;
        }

        @keyframes orbFloat {
            0%, 100% { transform: translate(0, 0) scale(1); }
            33% { transform: translate(50px, -50px) scale(1.1); }
            66% { transform: translate(-30px, 30px) scale(0.9); }
        }

        /* Main container */
        .container {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 650px;
            padding: 20px;
            animation: containerEntry 1s cubic-bezier(0.16, 1, 0.3, 1);
        }

        @keyframes containerEntry {
            from {
                opacity: 0;
                transform: translateY(50px) scale(0.95);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        /* Card */
        .card {
            background: linear-gradient(135deg, rgba(10, 10, 30, 0.9), rgba(20, 20, 50, 0.9));
            backdrop-filter: blur(20px);
            border-radius: 30px;
            padding: 50px;
            border: 1px solid rgba(0, 212, 255, 0.2);
            box-shadow: 
                0 0 50px rgba(0, 212, 255, 0.1),
                0 25px 50px rgba(0, 0, 0, 0.5),
                inset 0 1px 0 rgba(255, 255, 255, 0.1);
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 1px;
            background: linear-gradient(90deg, transparent, var(--primary), transparent);
        }

        /* Header */
        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .logo-wrapper {
            position: relative;
            display: inline-block;
            margin-bottom: 25px;
        }

        .logo {
            font-size: 80px;
            animation: logoGlow 2s ease-in-out infinite alternate;
            filter: drop-shadow(0 0 30px var(--primary));
        }

        @keyframes logoGlow {
            from { filter: drop-shadow(0 0 20px var(--primary)); }
            to { filter: drop-shadow(0 0 40px var(--primary)) drop-shadow(0 0 60px var(--secondary)); }
        }

        .logo-ring {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            border: 2px solid var(--primary);
            border-radius: 50%;
            opacity: 0.3;
            animation: ringExpand 2s ease-out infinite;
        }

        .logo-ring:nth-child(1) { width: 100px; height: 100px; }
        .logo-ring:nth-child(2) { width: 130px; height: 130px; animation-delay: 0.3s; }
        .logo-ring:nth-child(3) { width: 160px; height: 160px; animation-delay: 0.6s; }

        @keyframes ringExpand {
            0% { transform: translate(-50%, -50%) scale(0.8); opacity: 0.5; }
            100% { transform: translate(-50%, -50%) scale(1.5); opacity: 0; }
        }

        h1 {
            font-size: 2.8rem;
            font-weight: 900;
            background: linear-gradient(135deg, #fff 0%, var(--primary) 50%, var(--accent) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
            letter-spacing: -1px;
        }

        .subtitle {
            font-family: 'Fira Code', monospace;
            color: var(--accent);
            font-size: 0.95rem;
            opacity: 0.8;
        }

        .subtitle::before {
            content: '> ';
            color: var(--primary);
        }

        /* Form */
        .form-group {
            margin-bottom: 30px;
        }

        label {
            display: flex;
            align-items: center;
            gap: 10px;
            color: rgba(255, 255, 255, 0.7);
            margin-bottom: 15px;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .input-container {
            position: relative;
        }

        input[type="text"] {
            width: 100%;
            padding: 20px 25px;
            font-size: 1.2rem;
            font-family: 'Heebo', sans-serif;
            background: rgba(0, 0, 0, 0.3);
            border: 2px solid rgba(0, 212, 255, 0.2);
            border-radius: 15px;
            color: white;
            outline: none;
            transition: all 0.3s ease;
            direction: rtl;
        }

        input[type="text"]::placeholder {
            color: rgba(255, 255, 255, 0.3);
        }

        input[type="text"]:focus {
            border-color: var(--primary);
            box-shadow: 0 0 30px rgba(0, 212, 255, 0.2), inset 0 0 20px rgba(0, 212, 255, 0.05);
            background: rgba(0, 0, 0, 0.5);
        }

        /* Button */
        .btn {
            width: 100%;
            padding: 20px 40px;
            font-size: 1.3rem;
            font-weight: 700;
            font-family: 'Heebo', sans-serif;
            color: var(--dark);
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border: none;
            border-radius: 15px;
            cursor: pointer;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 10px 40px rgba(0, 212, 255, 0.3);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 20px 50px rgba(0, 212, 255, 0.4);
        }

        .btn:active {
            transform: translateY(0);
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
            transition: 0.5s;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-content {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        /* Server Info */
        .server-info {
            margin-top: 35px;
            padding: 20px;
            background: rgba(0, 255, 136, 0.05);
            border: 1px solid rgba(0, 255, 136, 0.2);
            border-radius: 15px;
            font-family: 'Fira Code', monospace;
            font-size: 0.85rem;
        }

        .server-info-title {
            color: var(--accent);
            margin-bottom: 10px;
            font-weight: 600;
        }

        .server-info-text {
            color: rgba(255, 255, 255, 0.6);
            line-height: 1.8;
        }

        .server-info-text span {
            color: var(--primary);
        }

        /* Footer */
        .footer {
            text-align: center;
            margin-top: 30px;
            color: rgba(255, 255, 255, 0.3);
            font-size: 0.85rem;
        }

        /* ========== POPUP ========== */
        .popup-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.85);
            backdrop-filter: blur(10px);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            opacity: 0;
            transition: opacity 0.4s ease;
        }

        .popup-overlay.active {
            display: flex;
            opacity: 1;
        }

        .popup {
            background: linear-gradient(135deg, rgba(10, 10, 30, 0.98), rgba(30, 20, 60, 0.98));
            border-radius: 30px;
            padding: 50px;
            max-width: 500px;
            width: 90%;
            text-align: center;
            border: 2px solid var(--primary);
            box-shadow: 
                0 0 100px rgba(0, 212, 255, 0.3),
                0 0 200px rgba(124, 58, 237, 0.2);
            transform: scale(0.5) translateY(100px);
            transition: transform 0.5s cubic-bezier(0.34, 1.56, 0.64, 1);
            position: relative;
        }

        .popup-overlay.active .popup {
            transform: scale(1) translateY(0);
        }

        .popup-emoji {
            font-size: 100px;
            margin-bottom: 20px;
            animation: popEmoji 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) 0.2s both;
        }

        @keyframes popEmoji {
            from { transform: scale(0) rotate(-180deg); opacity: 0; }
            to { transform: scale(1) rotate(0deg); opacity: 1; }
        }

        .popup-title {
            font-size: 2.2rem;
            font-weight: 900;
            background: linear-gradient(135deg, #fff, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 25px;
            animation: popTitle 0.5s ease 0.3s both;
        }

        @keyframes popTitle {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .popup-message-box {
            background: rgba(0, 212, 255, 0.1);
            border: 1px solid rgba(0, 212, 255, 0.3);
            border-radius: 20px;
            padding: 25px;
            margin-bottom: 25px;
            animation: popMessage 0.5s ease 0.4s both;
        }

        @keyframes popMessage {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }

        .popup-label {
            font-family: 'Fira Code', monospace;
            color: var(--accent);
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }

        .popup-message-text {
            color: white;
            font-size: 1.6rem;
            font-weight: 600;
            word-break: break-word;
            line-height: 1.5;
        }

        .popup-stats {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-bottom: 25px;
            animation: popStats 0.5s ease 0.5s both;
        }

        @keyframes popStats {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .popup-stat-value {
            font-size: 3rem;
            font-weight: 900;
            background: linear-gradient(135deg, var(--warning), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .popup-stat-label {
            color: rgba(255, 255, 255, 0.5);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .popup-close-btn {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border: none;
            color: var(--dark);
            padding: 15px 50px;
            font-size: 1.2rem;
            font-weight: 700;
            font-family: 'Heebo', sans-serif;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 10px 30px rgba(0, 212, 255, 0.3);
            animation: popBtn 0.5s ease 0.6s both;
        }

        @keyframes popBtn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .popup-close-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0, 212, 255, 0.4);
        }

        .popup-time {
            margin-top: 20px;
            font-family: 'Fira Code', monospace;
            color: rgba(255, 255, 255, 0.4);
            font-size: 0.85rem;
            animation: popTime 0.5s ease 0.7s both;
        }

        @keyframes popTime {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* ========== CONFETTI ========== */
        .confetti-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 10000;
            overflow: hidden;
        }

        .confetti {
            position: absolute;
            opacity: 0;
        }

        .confetti.from-left {
            left: 0;
            animation: confettiFromLeft 2.5s ease-out forwards;
        }

        .confetti.from-right {
            right: 0;
            animation: confettiFromRight 2.5s ease-out forwards;
        }

        @keyframes confettiFromLeft {
            0% {
                transform: translateX(-50px) translateY(50vh) rotate(0deg);
                opacity: 1;
            }
            30% {
                transform: translateX(45vw) translateY(20vh) rotate(360deg);
                opacity: 1;
            }
            100% {
                transform: translateX(50vw) translateY(120vh) rotate(720deg);
                opacity: 0;
            }
        }

        @keyframes confettiFromRight {
            0% {
                transform: translateX(50px) translateY(50vh) rotate(0deg);
                opacity: 1;
            }
            30% {
                transform: translateX(-45vw) translateY(20vh) rotate(-360deg);
                opacity: 1;
            }
            100% {
                transform: translateX(-50vw) translateY(120vh) rotate(-720deg);
                opacity: 0;
            }
        }

        /* Confetti shapes */
        .confetti-circle { border-radius: 50%; }
        .confetti-square { border-radius: 3px; }
        .confetti-rect { border-radius: 2px; }

        /* Responsive */
        @media (max-width: 600px) {
            .card { padding: 35px 25px; }
            h1 { font-size: 2rem; }
            .logo { font-size: 60px; }
            .popup { padding: 35px 25px; }
            .popup-emoji { font-size: 70px; }
            .popup-title { font-size: 1.6rem; }
            .popup-message-text { font-size: 1.3rem; }
        }
    </style>
</head>
<body>
    <!-- Background elements -->
    <div class="grid-bg"></div>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>

    <!-- Cyber lines -->
    <div class="cyber-line" style="top: 20%; width: 60%; left: 20%; animation-delay: 0s;"></div>
    <div class="cyber-line" style="top: 50%; width: 40%; left: 30%; animation-delay: 1s;"></div>
    <div class="cyber-line" style="top: 80%; width: 50%; left: 25%; animation-delay: 2s;"></div>

    <!-- Main content -->
    <div class="container">
        <div class="card">
            <div class="header">
                <div class="logo-wrapper">
                    <div class="logo-ring"></div>
                    <div class="logo-ring"></div>
                    <div class="logo-ring"></div>
                    <div class="logo">🚀</div>
                </div>
                <h1>DevOps Message Center</h1>
                <p class="subtitle">deploy your message to production</p>
            </div>

            <div class="form-group">
                <label>
                    <span>💬</span>
                    <span>הכנס את ההודעה שלך</span>
                </label>
                <div class="input-container">
                    <input 
                        type="text" 
                        id="messageInput" 
                        placeholder="כתוב משהו מדהים..."
                        autocomplete="off"
                    >
                </div>
            </div>

            <button type="button" class="btn" id="submitBtn" onclick="handleSubmit()">
                <span class="btn-content">
                    <span>🚀</span>
                    <span>שלח הודעה</span>
                </span>
            </button>

            <div class="server-info">
                <div class="server-info-title">☕ Server Information</div>
                <div class="server-info-text">
                    <span>JSP:</span> <%= application.getMajorVersion() %>.<%= application.getMinorVersion() %><br>
                    <span>Server:</span> <%= application.getServerInfo() %><br>
                    <span>Session:</span> <%= session.getId().substring(0, 8) %>...
                </div>
            </div>

            <div class="footer">
                Built with 💙 for DevOps Course | JSP Application
            </div>
        </div>
    </div>

    <!-- Popup -->
    <div class="popup-overlay" id="popupOverlay">
        <div class="popup">
            <div class="popup-emoji">🎉</div>
            <h2 class="popup-title">ההודעה נשלחה בהצלחה!</h2>
            
            <div class="popup-message-box">
                <div class="popup-label">// Your Message</div>
                <div class="popup-message-text" id="displayMessage"></div>
            </div>

            <div class="popup-stats">
                <div class="popup-stat">
                    <div class="popup-stat-value" id="charCount">0</div>
                    <div class="popup-stat-label">תווים</div>
                </div>
                <div class="popup-stat">
                    <div class="popup-stat-value" id="wordCount">0</div>
                    <div class="popup-stat-label">מילים</div>
                </div>
            </div>

            <button class="popup-close-btn" onclick="closePopup()">
                ✨ סגור
            </button>

            <div class="popup-time" id="timeStamp"></div>
        </div>
    </div>

    <!-- Confetti container -->
    <div class="confetti-container" id="confettiContainer"></div>

    <script>
        // Colors for confetti
        const colors = [
            '#00d4ff', '#7c3aed', '#00ff88', '#ff6b35', '#f59e0b',
            '#ec4899', '#3b82f6', '#10b981', '#ef4444', '#8b5cf6',
            '#06b6d4', '#84cc16', '#f97316', '#a855f7', '#14b8a6'
        ];

        const shapes = ['circle', 'square', 'rect'];

        // Create confetti
        function createConfetti() {
            const container = document.getElementById('confettiContainer');
            container.innerHTML = '';

            // Create 80 confetti pieces from each side
            for (let i = 0; i < 160; i++) {
                const confetti = document.createElement('div');
                const shape = shapes[Math.floor(Math.random() * shapes.length)];
                const color = colors[Math.floor(Math.random() * colors.length)];
                const side = i < 80 ? 'from-left' : 'from-right';
                
                let width, height;
                if (shape === 'rect') {
                    width = 8 + Math.random() * 8;
                    height = 15 + Math.random() * 10;
                } else {
                    width = height = 10 + Math.random() * 12;
                }

                confetti.className = `confetti confetti-${shape} ${side}`;
                confetti.style.backgroundColor = color;
                confetti.style.width = width + 'px';
                confetti.style.height = height + 'px';
                confetti.style.top = (10 + Math.random() * 30) + '%';
                confetti.style.animationDelay = (Math.random() * 0.8) + 's';
                confetti.style.animationDuration = (2 + Math.random() * 1.5) + 's';

                container.appendChild(confetti);
            }
        }

        // Handle form submission
        function handleSubmit() {
            const input = document.getElementById('messageInput');
            const message = input.value.trim();

            if (!message) {
                input.style.borderColor = '#ef4444';
                input.style.animation = 'shake 0.5s ease';
                setTimeout(() => {
                    input.style.borderColor = '';
                    input.style.animation = '';
                }, 500);
                return;
            }

            // Update popup content
            document.getElementById('displayMessage').textContent = message;
            document.getElementById('charCount').textContent = message.length;
            document.getElementById('wordCount').textContent = message.split(/\s+/).filter(w => w).length;
            
            const now = new Date();
            document.getElementById('timeStamp').textContent = 
                '⏰ ' + now.toLocaleDateString('he-IL') + ' ' + now.toLocaleTimeString('he-IL');

            // Show popup and confetti
            document.getElementById('popupOverlay').classList.add('active');
            createConfetti();

            // Clear input
            input.value = '';
        }

        // Close popup
        function closePopup() {
            document.getElementById('popupOverlay').classList.remove('active');
            document.getElementById('confettiContainer').innerHTML = '';
        }

        // Close on overlay click
        document.getElementById('popupOverlay').addEventListener('click', function(e) {
            if (e.target === this) {
                closePopup();
            }
        });

        // Close on Escape
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') closePopup();
        });

        // Submit on Enter
        document.getElementById('messageInput').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') handleSubmit();
        });

        // Add shake animation
        const style = document.createElement('style');
        style.textContent = `
            @keyframes shake {
                0%, 100% { transform: translateX(0); }
                20% { transform: translateX(-10px); }
                40% { transform: translateX(10px); }
                60% { transform: translateX(-10px); }
                80% { transform: translateX(10px); }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>
