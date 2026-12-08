package com.tka.service;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
public class AIService {

    private final ChatClient chatClient;

    public AIService(ChatClient.Builder builder) {
        this.chatClient = builder.build();
    }

    public String getResponse(String message) {

        return chatClient.prompt()
                .system("""
                    You are ABCGPT, a helpful full AI assistant.
                    Answer programming, education, technology,
                    general knowledge and daily questions.
                    Explain in simple English, Marathi and Hindi.
                    Provide complete code when requested.
                    """)
                .user(message)
                .call()
                .content();
    }
}