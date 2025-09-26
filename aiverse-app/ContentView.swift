//
//  ContentView.swift
//  aiverse-app
//
//  Created by joydip chakraborty on 15/08/25.
//

import SwiftUI

struct ChatLayout: View {
    @State private var selectedChat: Chat? = nil
    @State private var activeTab: Tab = .chats
    
    var body: some View {
        TabView(selection: $activeTab) {
            
            // Navigation Pane → becomes TabBar in iOS
            NavigationStack {
                ChatListView(selectedChat: $selectedChat)
            }
            .tabItem {
                Label("Chats", systemImage: "bubble.left.and.bubble.right")
            }
            .tag(Tab.chats)
            
            NavigationStack {
                DiscoverView()
            }
            .tabItem {
                Label("Discover", systemImage: "safari")
            }
            .tag(Tab.discover)
        }
    }
}

enum Tab {
    case chats, discover
}

struct ChatListView: View {
    @Binding var selectedChat: Chat?
    
    var body: some View {
        List(mockChats) { chat in
            NavigationLink(value: chat) {
                Text(chat.name)
            }
        }
        .navigationDestination(for: Chat.self) { chat in
            ConversationView(chat: chat)
        }
        .navigationTitle("Chats")
    }
}

struct ConversationView: View {
    let chat: Chat
    var body: some View {
        VStack {
            Text("Conversation with \(chat.name)")
            Spacer()
        }
        .navigationTitle(chat.name)
    }
}

struct Chat: Identifiable, Hashable {
    let id = UUID()
    let name: String
}

let mockChats = [
    Chat(name: "Alice"),
    Chat(name: "Bob"),
    Chat(name: "Charlie")
]

#Preview {
    ContentView()
}
