//
//  CategoryCell.swift
//  SwiftUiSpotify
//
//  Created by Luiz Doreto on 02/11/25.
//

import SwiftUI

struct CategoryCell: View {
    
    var title: String = "All"
    var isSelected: Bool = false
    
    var body: some View {
        Text(title)
            .font(.callout)
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .foregroundStyle(isSelected ? .spotifyBlack : .spotifyWhite)
            .background(isSelected ? .spotifyGreen : .spotifyDarkGray)
            .cornerRadius(16)
    }
}

#Preview {
    ZStack {
        Color.spotifyBlack.ignoresSafeArea()
        
        VStack {
            CategoryCell()
            CategoryCell(title: "Music", isSelected: true)
            CategoryCell(title: "Videos")
        }
    }
    
}
