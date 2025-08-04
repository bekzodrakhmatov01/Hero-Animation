//
//  ContentView.swift
//  Hero-Animation
//
//  Created by Bekzod Rahmatov on 04/08/25.
//

import SwiftUI

import SwiftUI

struct HeroTransitionView: View {
    @Namespace private var animation
    @State private var selectedCard: Int? = nil
    @State private var isExpanded = false
    
    let cards = [
        (id: 1, title: "Confidence", color: Color.blue),
        (id: 2, title: "Conversation", color: Color.green),
        (id: 3, title: "Mindset", color: Color.orange)
    ]
    
    var body: some View {
        ZStack {
            if let selected = selectedCard, isExpanded {
                DetailView(card: cards.first { $0.id == selected }!,
                           animation: animation,
                           isExpanded: $isExpanded,
                           selectedCard: $selectedCard)
            } else {
                ScrollView {
                    VStack(spacing: 24) {
                        ForEach(cards, id: \.id) { card in
                            CardView(card: card, animation: animation)
                                .onTapGesture {
                                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                        selectedCard = card.id
                                        isExpanded = true
                                    }
                                }
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

struct CardView: View {
    let card: (id: Int, title: String, color: Color)
    var animation: Namespace.ID
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(card.color)
                .matchedGeometryEffect(id: "background\(card.id)", in: animation)
            
            Text(card.title)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .font(.title2.bold())
                .matchedGeometryEffect(id: "title\(card.id)", in: animation)
        }
        .frame(height: 140)
        .shadow(radius: 8)
    }
}

struct DetailView: View {
    let card: (id: Int, title: String, color: Color)
    var animation: Namespace.ID
    @Binding var isExpanded: Bool
    @Binding var selectedCard: Int?
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(card.color)
                    .matchedGeometryEffect(id: "background\(card.id)", in: animation)
                
                VStack(alignment: .leading, spacing: 16) {
                    Text(card.title)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .font(.largeTitle.bold())
                        .matchedGeometryEffect(id: "title\(card.id)", in: animation)
                    
                    Text("This is the detailed view with more content related to \"\(card.title)\". You can animate more elements as needed.")
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding()
            }
            .frame(height: 500, alignment: .leading)
            .shadow(radius: 12)
            
            Spacer()
            
            Button {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                    isExpanded = false
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                        selectedCard = nil
                    }
                }
            } label: {
                Text("Back")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(12)
            }
            .padding()
        }
        .padding()
    }
}

#Preview {
    HeroTransitionView()
}
