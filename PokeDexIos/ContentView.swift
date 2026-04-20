//
//  ContentView.swift
//  PokeDexIos
//
//  Created by Gustavo Amaral Eliseu on 19/04/26.
//

import SwiftUI
import KMPDexLib

struct ContentView: View {
    @State private var showList = false
    @State private var selectedPokemonId: Int32? = nil

    var body: some View {
        VStack(spacing: 16) {
            Button("List") { showList = true }
            Button("Bulbasaur") { selectedPokemonId = 1 }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .fullScreenCover(isPresented: $showList) {
            PokemonListView(onDismiss: { showList = false })
                .ignoresSafeArea()
        }
        .fullScreenCover(isPresented: Binding(
            get: { selectedPokemonId != nil },
            set: { if !$0 { selectedPokemonId = nil } }
        )) {
            if let pokemonId = selectedPokemonId {
                KMPViewControllerWrapper {
                    KMPDexLibKt.pokemonDetailViewController(
                        pokemonId: pokemonId,
                        onBack: { selectedPokemonId = nil }
                    )
                }
                .ignoresSafeArea()
            }
        }
    }
}

// MARK: - Helpers

/// Wraps any UIViewController for use in SwiftUI.
struct KMPViewControllerWrapper: UIViewControllerRepresentable {
    let makeViewController: () -> UIViewController

    func makeUIViewController(context: Context) -> UIViewController {
        makeViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

/// Embeds the Pokémon list in a UINavigationController so tapping a card
/// can push the detail screen.
struct PokemonListView: UIViewControllerRepresentable {
    let onDismiss: () -> Void

    func makeUIViewController(context: Context) -> UINavigationController {
        let nav = UINavigationController()

        let listVC = KMPDexLibKt.pokemonListViewController(
            onClose: { onDismiss() },
            onPokemonClick: { id in
                let detailVC = KMPDexLibKt.pokemonDetailViewController(
                    pokemonId: id.int32Value,
                    onBack: { nav.popViewController(animated: true) }
                )
                nav.pushViewController(detailVC, animated: true)
            }
        )

        nav.isNavigationBarHidden = true
        nav.viewControllers = [listVC]
        return nav
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}

#Preview {
    ContentView()
}
