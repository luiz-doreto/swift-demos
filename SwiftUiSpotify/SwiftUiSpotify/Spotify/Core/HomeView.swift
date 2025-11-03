//
//  HomeView.swift
//  SwiftUiSpotify
//
//  Created by Luiz Doreto on 02/11/25.
//

import SwiftUI

struct HomeView: View {
    
    @State private var currentUser: User? = nil;
    
    var body: some View {
        ZStack {
            Color.spotifyBlack.ignoresSafeArea()
            
            HStack {
                if let currentUser {
                    ImageLoaderView()
                        .frame(width: 40, height: 40)
                        .background(.spotifyWhite)
                        .clipShape(Circle())
                        .onTapGesture {
                            // TODO: implement go to profile action
                        }
                }
                
                ScrollView(.horizontal) {
                    HStack(spacing: 8) {
                        ForEach(0..<10) { _ in
                            CategoryCell(title: "My Category", isSelected: true)
                        }
                    }
                }
                .scrollIndicators(.hidden)
            }
        }
        .task {
            await getUserData()
        }
    }
    
    private func getUserData() async {
        do {
            currentUser = try await DatabaseHelper().getUsers().first
        } catch {
            
        }
    }
}

#Preview {
    HomeView()
}
