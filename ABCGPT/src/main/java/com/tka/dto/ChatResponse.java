
package com.tka.dto;

public class ChatResponse {

    private String response;

    // Default constructor
    public ChatResponse() {
    }

    // Parameterized constructor
    public ChatResponse(String response) {
        this.response = response;
    }

    // Getter
    public String getResponse() {
        return response;
    }

    // Setter
    public void setResponse(String response) {
        this.response = response;
    }

    @Override
    public String toString() {
        return "ChatResponse [response=" + response + "]";
    }
}
