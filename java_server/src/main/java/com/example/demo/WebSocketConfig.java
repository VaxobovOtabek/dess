package com.example.demo;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.socket.config.annotation.*;
import org.springframework.web.socket.handler.TextWebSocketHandler;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.TextMessage;
import java.util.concurrent.atomic.AtomicInteger;

@Configuration
@EnableWebSocket
public class WebSocketConfig implements WebSocketConfigurer {
    public static final AtomicInteger connections = new AtomicInteger(0);

    @Override
    public void registerWebSocketHandlers(WebSocketHandlerRegistry registry) {
        registry.addHandler(new TextWebSocketHandler() {
            public void afterConnectionEstablished(WebSocketSession session) { connections.incrementAndGet(); }
            protected void handleTextMessage(WebSocketSession session, TextMessage message) throws Exception { session.sendMessage(message); }
            public void afterConnectionClosed(WebSocketSession session, org.springframework.web.socket.CloseStatus status) { connections.decrementAndGet(); }
        }, "/ws").setAllowedOrigins("*");
        
        new Thread(() -> {
            while(true) {
                try {
                    Thread.sleep(5000);
                    long usedMem = Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory();
                    System.out.printf("[Java] Ulanishlar: %d | RAM: %.2f MB%n", connections.get(), usedMem / 1024.0 / 1024.0);
                } catch (Exception e) {}
            }
        }).start();
    }
}