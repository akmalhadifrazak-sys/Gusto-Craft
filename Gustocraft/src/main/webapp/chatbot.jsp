<!DOCTYPE html>
<html>
<head>
    <title>Chatbot</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .chat-container {
            width: 600px; /* Increased width */
            height: 600px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }
        .chat-header {
            background-color: #0078d7;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
        }
        .chat-body {
            flex-grow: 1;
            padding: 15px;
            overflow-y: auto;
            background-color: #f9f9f9;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .chat-message {
            display: inline-block;
            padding: 10px 15px;
            border-radius: 20px;
            max-width: 70%;
            word-wrap: break-word;
        }
        .chat-message.user {
            background-color: #0078d7;
            color: white;
            align-self: flex-end;
        }
        .chat-message.assistant {
            background-color: #e1e1e1;
            color: black;
            align-self: flex-start;
        }
        .chat-footer {
            padding: 15px;
            background-color: #fff;
            border-top: 1px solid #ddd;
            display: flex;
            gap: 10px;
        }
        .chat-footer input[type="text"] {
            flex-grow: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 20px;
            font-size: 14px;
        }
        .chat-footer button {
            background-color: #0078d7;
            color: white;
            border: none;
            border-radius: 20px;
            padding: 10px 15px;
            font-size: 14px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .chat-footer button:hover {
            background-color: #005bb5;
        }
    </style>
</head>
<body>
    <div class="chat-container">
        <div class="chat-header">
            Recipe Bot
        </div>
        <div class="chat-body" id="chatMessages">
            <!-- Messages will appear here -->
        </div>
        <div class="chat-footer">
            <input type="text" id="userInput" placeholder="Type your message here...">
            <button onclick="sendMessage()">Send</button>
        </div>
    </div>

    <script>
        async function sendMessage() {
            const userInputElement = document.getElementById("userInput");
            const userInput = userInputElement.value.trim();
            const chatMessages = document.getElementById("chatMessages");

            if (!userInput) {
                alert("Please enter a message.");
                return;
            }

            // Display user's message
            const userMessage = document.createElement("div");
            userMessage.className = "chat-message user";
            userMessage.innerText = userInput;
            chatMessages.appendChild(userMessage);

            // Clear input field
            userInputElement.value = "";

            // Display "Thinking..." for the assistant
            const assistantMessage = document.createElement("div");
            assistantMessage.className = "chat-message assistant";
            assistantMessage.innerText = "Thinking...";
            chatMessages.appendChild(assistantMessage);

            // Scroll to the bottom of the chat messages
            chatMessages.scrollTop = chatMessages.scrollHeight;

            try {
                // Send user input to the Flask API
                const response = await fetch("http://127.0.0.1:5000/generate", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json",
                    },
                    body: JSON.stringify({ input_text: userInput }),
                });

                if (!response.ok) {
                    throw new Error(`HTTP error! Status: ${response.status}`);
                }

                const data = await response.json();

                // Update assistant's message with the response
                assistantMessage.innerText = data.response;
            } catch (error) {
                console.error("Error:", error);
                assistantMessage.innerText = "Error: Unable to process your request.";
            }

            // Scroll to the bottom of the chat messages
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        // Enable Enter key to send messages
        document.addEventListener("DOMContentLoaded", () => {
            const userInput = document.getElementById("userInput");
            userInput.addEventListener("keypress", function (e) {
                if (e.key === "Enter") {
                    sendMessage();
                }
            });
        });
    </script>
</body>
</html>