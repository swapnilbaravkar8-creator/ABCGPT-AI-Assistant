
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ABCGPT - AI Assistant</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #212121;
    color: #ececec;
    height: 100vh;
    overflow: hidden;
}

/* Main Layout */
.app {
    display: flex;
    height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 260px;
    background: #171717;
    padding: 18px 12px;
    display: flex;
    flex-direction: column;
    flex-shrink: 0;
}

.brand {
    font-size: 23px;
    font-weight: bold;
    padding: 10px 12px 25px;
    color: #ffffff;
}

.new-chat {
    width: 100%;
    background: #262626;
    border: 1px solid #444;
    color: white;
    padding: 13px;
    border-radius: 9px;
    text-align: left;
    cursor: pointer;
    font-size: 14px;
}

.new-chat:hover {
    background: #333;
}

.sidebar-label {
    color: #888;
    font-size: 12px;
    padding: 28px 12px 12px;
}

.sidebar-info {
    color: #999;
    font-size: 13px;
    padding: 12px;
    line-height: 1.7;
}

.sidebar-bottom {
    margin-top: auto;
    border-top: 1px solid #333;
    padding: 16px 10px;
    color: #aaa;
    font-size: 13px;
}

/* Main Chat */
.main {
    flex: 1;
    display: flex;
    flex-direction: column;
    min-width: 0;
    position: relative;
}

.topbar {
    height: 65px;
    border-bottom: 1px solid #333;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 25px;
    background: #212121;
}

.topbar h3 {
    font-size: 17px;
    font-weight: 500;
}

.model {
    color: #aaa;
    font-size: 13px;
}

/* Messages */
.chat-area {
    flex: 1;
    overflow-y: auto;
    padding: 35px 20px 180px;
    scroll-behavior: smooth;
}

.chat-content {
    max-width: 800px;
    margin: auto;
}

.welcome {
    text-align: center;
    margin-top: 13vh;
}

.welcome h1 {
    font-size: 30px;
    margin-bottom: 15px;
    font-weight: 600;
}

.welcome p {
    color: #aaa;
    font-size: 15px;
}

.message {
    display: flex;
    gap: 15px;
    margin-bottom: 30px;
    align-items: flex-start;
}

.avatar {
    width: 34px;
    height: 34px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    font-size: 17px;
}

.user-avatar {
    background: #444;
}

.ai-avatar {
    background: #10a37f;
}

.message-body {
    flex: 1;
    min-width: 0;
    line-height: 1.8;
    font-size: 15px;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
    padding-top: 5px;
}

.user-message .message-body {
    background: #303030;
    padding: 12px 17px;
    border-radius: 18px;
    max-width: 85%;
}

.ai-message .message-body {
    color: #ececec;
}

/* Bottom Composer */
.composer-wrapper {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    padding: 20px;
    background: linear-gradient(
        transparent,
        #212121 22%
    );
}

.composer {
    max-width: 800px;
    margin: auto;
    background: #303030;
    border: 1px solid #555;
    border-radius: 24px;
    padding: 13px 15px;
    display: flex;
    align-items: flex-end;
    gap: 10px;
}

.composer textarea {
    flex: 1;
    resize: none;
    background: transparent;
    color: white;
    border: none;
    outline: none;
    font-size: 15px;
    line-height: 1.5;
    max-height: 160px;
    min-height: 30px;
    font-family: Arial, sans-serif;
}

.composer textarea::placeholder {
    color: #999;
}

.action-btn {
    width: 38px;
    height: 38px;
    border: none;
    border-radius: 50%;
    background: transparent;
    color: #ddd;
    cursor: pointer;
    font-size: 19px;
    flex-shrink: 0;
}

.action-btn:hover {
    background: #484848;
}

.send-btn {
    background: #ffffff;
    color: #111;
    font-size: 18px;
    font-weight: bold;
}

.send-btn:hover {
    background: #ddd;
}

.send-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
}

.voice-btn.listening {
    background: #b42323;
    color: white;
}

.disclaimer {
    text-align: center;
    color: #888;
    font-size: 11px;
    margin-top: 12px;
}

/* Mobile */
.mobile-menu {
    display: none;
    background: transparent;
    color: white;
    border: none;
    font-size: 22px;
    cursor: pointer;
}

@media(max-width: 700px) {
    .sidebar {
        position: fixed;
        left: -270px;
        top: 0;
        bottom: 0;
        z-index: 10;
        transition: 0.3s;
    }

    .sidebar.open {
        left: 0;
    }

    .mobile-menu {
        display: block;
    }

    .topbar {
        padding: 0 15px;
    }

    .chat-area {
        padding: 25px 14px 170px;
    }

    .welcome h1 {
        font-size: 24px;
    }

    .composer-wrapper {
        padding: 12px;
    }
}
</style>
</head>

<body>

<div class="app">

    <!-- Sidebar -->
    <aside class="sidebar" id="sidebar">

        <div class="brand">🤖 ABCGPT</div>

        <button class="new-chat" onclick="clearChat()">
            ＋ New Chat
        </button>

        <div class="sidebar-label">YOUR ASSISTANT</div>

        <div class="sidebar-info">
            ✨ Powered by Google Gemini<br>
            💬 AI Conversations<br>
            🎤 Voice Assistant
        </div>

        <div class="sidebar-bottom">
            🤖 ABCGPT<br>
            <span style="color:#777">AI Assistant</span>
        </div>

    </aside>

    <!-- Main Content -->
    <main class="main">

        <div class="topbar">

            <div style="display:flex;align-items:center;gap:15px">
                <button class="mobile-menu"
                        onclick="toggleSidebar()">☰</button>

                <h3>ABCGPT <span style="color:#999">⌄</span></h3>
            </div>

            <div class="model">Gemini AI</div>

        </div>

        <!-- Chat Messages -->
        <section class="chat-area" id="chatArea">

            <div class="chat-content" id="chatContent">

                <div class="welcome" id="welcome">
                    <h1>What can I help with?</h1>
                    <p>Ask anything, learn something new, or create something amazing.</p>
                </div>

            </div>

        </section>

        <!-- Input Area -->
        <div class="composer-wrapper">

            <div class="composer">

                <textarea
                    id="message"
                    rows="1"
                    placeholder="Message ABCGPT..."
                    oninput="autoResize(this)"
                    onkeydown="handleEnter(event)"></textarea>

                <button class="action-btn voice-btn"
                        id="voiceBtn"
                        onclick="startListening()"
                        title="Voice input">🎤</button>

                <button class="action-btn send-btn"
                        id="sendBtn"
                        onclick="sendMessage()"
                        title="Send message">↑</button>

            </div>

            <div class="disclaimer">
                ABCGPT can make mistakes. Check important information.
                Powered by Google Gemini.
            </div>

            <div style="text-align:center;margin-top:8px">
                <button onclick="stopVoice()"
                        style="background:transparent;color:#999;font-size:12px;padding:4px">
                    🔇 Stop speaking
                </button>
            </div>

        </div>

    </main>

</div>

<script>

const contextPath = "${pageContext.request.contextPath}";

const messageBox = document.getElementById("message");
const chatContent = document.getElementById("chatContent");
const chatArea = document.getElementById("chatArea");
const welcome = document.getElementById("welcome");
const sendBtn = document.getElementById("sendBtn");
const voiceBtn = document.getElementById("voiceBtn");

let isRequesting = false;
let isListening = false;

const SpeechRecognition =
    window.SpeechRecognition ||
    window.webkitSpeechRecognition;

let recognition = null;

if (SpeechRecognition) {

    recognition = new SpeechRecognition();
    recognition.lang = "en-IN";
    recognition.continuous = false;
    recognition.interimResults = false;

    recognition.onstart = function() {
        isListening = true;
        voiceBtn.classList.add("listening");
        voiceBtn.textContent = "●";
    };

    recognition.onresult = function(event) {
        const spokenText =
            event.results[0][0].transcript;

        messageBox.value = spokenText;
        autoResize(messageBox);
        sendMessage(spokenText, true);
    };

    recognition.onerror = function(event) {
        console.error("Voice error:", event.error);
    };

    recognition.onend = function() {
        isListening = false;
        voiceBtn.classList.remove("listening");
        voiceBtn.textContent = "🎤";
    };

} else {
    voiceBtn.disabled = true;
    voiceBtn.title = "Speech recognition is not supported";
}

// Add message to screen
function addMessage(text, type) {

    if (welcome) {
        welcome.style.display = "none";
    }

    const message = document.createElement("div");
    message.className = "message " + type + "-message";

    const avatar = document.createElement("div");
    avatar.className = "avatar " +
        (type === "user" ? "user-avatar" : "ai-avatar");

    avatar.textContent =
        type === "user" ? "👤" : "🤖";

    const body = document.createElement("div");
    body.className = "message-body";
    body.textContent = text;

    message.appendChild(avatar);
    message.appendChild(body);

    chatContent.appendChild(message);

    chatArea.scrollTop = chatArea.scrollHeight;

    return body;
}

// Send to Gemini API
async function sendMessage(text, speakAnswer = false) {

    const message = (text || messageBox.value).trim();

    if (!message || isRequesting) {
        return;
    }

    isRequesting = true;

    window.speechSynthesis.cancel();

    addMessage(message, "user");

    messageBox.value = "";
    autoResize(messageBox);

    const responseBody =
        addMessage("ABCGPT is thinking...", "ai");

    responseBody.style.color = "#aaa";

    sendBtn.disabled = true;

    try {

        const response = await fetch(
            contextPath + "/api/chat",
            {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    message: message
                })
            }
        );

        if (!response.ok) {
            throw new Error("Request failed: " + response.status);
        }

        const data = await response.json();

        responseBody.style.color = "#ececec";
        responseBody.textContent =
            data.response || "No response received.";

        chatArea.scrollTop = chatArea.scrollHeight;

        if (speakAnswer && data.response) {
            speakResponse(data.response);
        }

    } catch (error) {

        console.error(error);

        responseBody.style.color = "#ff8585";
        responseBody.textContent =
            "Sorry! Something went wrong. " + error.message;

    } finally {

        isRequesting = false;
        sendBtn.disabled = false;
        messageBox.focus();

    }
}

// Voice input
function startListening() {

    if (!recognition) {
        alert("Please use Google Chrome for voice input.");
        return;
    }

    if (isListening) {
        return;
    }

    window.speechSynthesis.cancel();

    try {
        recognition.start();
    } catch (error) {
        console.error(error);
    }
}

// Speak AI response
function speakResponse(text) {

    if (!("speechSynthesis" in window)) {
        return;
    }

    window.speechSynthesis.cancel();

    const speech = new SpeechSynthesisUtterance(text);

    speech.lang = "en-IN";
    speech.rate = 1;
    speech.pitch = 1;

    window.speechSynthesis.speak(speech);
}

// Stop voice
function stopVoice() {

    if (recognition && isListening) {
        recognition.stop();
    }

    window.speechSynthesis.cancel();
}

// Enter to send
function handleEnter(event) {

    if (event.key === "Enter" && !event.shiftKey) {
        event.preventDefault();
        sendMessage();
    }

}

// Auto resize textarea
function autoResize(element) {

    element.style.height = "30px";

    element.style.height =
        Math.min(element.scrollHeight, 160) + "px";

}

// New chat
function clearChat() {

    stopVoice();

    chatContent.innerHTML = `
        <div class="welcome" id="welcome">
            <h1>What can I help with?</h1>
            <p>Ask anything, learn something new, or create something amazing.</p>
        </div>
    `;

    messageBox.value = "";
    autoResize(messageBox);

}

// Mobile sidebar
function toggleSidebar() {

    document.getElementById("sidebar")
        .classList.toggle("open");

}

</script>

</body>
</html>
