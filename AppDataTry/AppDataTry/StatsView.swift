//
//  StatsView.swift
//  AppDataTry
//
//


import SwiftUI

struct StatsView: View {

    @EnvironmentObject var viewModel: ViewModel

    var body: some View {
        HStack {
            VStack {
                Text("\(viewModel.totalSongs)")
                    .font(.largeTitle)

                Text("Songs")
            }

            Spacer()

            VStack {
                Text(viewModel.lastAddedTitle.isEmpty
                     ? "-"
                     : viewModel.lastAddedTitle)
                    .font(.headline)

                Text("Last Added")
            }
        }
        .padding()
    }
}

#Preview {
    StatsView()
        .environmentObject(ViewModel())
}

