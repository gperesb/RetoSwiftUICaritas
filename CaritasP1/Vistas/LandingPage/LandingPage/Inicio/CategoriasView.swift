//
//  CategoriasView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 21/10/25.
//

import SwiftUI

struct CategoriasView: View {
    let columnas = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    // 🔥 CATEGORÍAS REALES DE TU BASE DE DATOS (HARDCODEADAS)
    let categorias: [CategoriaDonacion] = [
        .init(
            nombre: "Ropa y Calzado",
            descripcion: "Ropa limpia, zapatos y tenis en buen estado, listos para usarse.",
            icono: "tshirt",
            color: .blue
        ),
        .init(
            nombre: "Alimentos",
            descripcion: "Despensa no perecedera, cerrada y dentro de la fecha de caducidad.",
            icono: "cart.fill",
            color: .orange
        ),
        .init(
            nombre: "Artículos Infantiles",
            descripcion: "Ropa, juguetes y artículos para bebés y niños en buen estado.",
            icono: "figure.and.child.holdinghands",
            color: .green
        ),
        .init(
            nombre: "Higiene Personal",
            descripcion: "Productos de higiene personal nuevos y cerrados.",
            icono: "bandage.fill",
            color: .pink
        ),
        .init(
            nombre: "Electrodomésticos",
            descripcion: "Licuadoras, hornos, planchas y otros electrodomésticos funcionales.",
            icono: "microwave",
            color: .purple
        ),
        .init(
            nombre: "Muebles",
            descripcion: "Muebles en buen estado, limpios y sin daños significativos.",
            icono: "bed.double.fill",
            color: .brown
        ),
        .init(
            nombre: "Electrónicos",
            descripcion: "Celulares, tablets, computadoras y gadgets funcionales.",
            icono: "desktopcomputer",
            color: .teal
        ),
        .init(
            nombre: "Medicina",
            descripcion: "Medicamentos permitidos y dentro de fecha, según políticas.",
            icono: "cross.case.fill",
            color: .red
        ),
        .init(
            nombre: "Deportes",
            descripcion: "Equipo deportivo, ropa de ejercicio y accesorios en buen estado.",
            icono: "figure.run",
            color: .mint
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Categorías de donación")
                        .font(.system(size: 22, weight: .bold, design: .rounded))

                    Text("Selecciona la categoría que mejor describa tu donación. Esto nos ayuda a organizar, clasificar y entregar los apoyos de forma más eficiente.")
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundColor(.gray)

                    LazyVGrid(columns: columnas, spacing: 14) {
                        ForEach(categorias) { categoria in
                            CategoriaCard(categoria: categoria)
                        }
                    }
                    .padding(.top, 6)
                }
                .padding(.horizontal)
                .padding(.top, 16)
                .padding(.bottom, 20)
            }
            .navigationTitle("Categorías")
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
        }
    }
}

struct CategoriaDonacion: Identifiable {
    let id = UUID()
    let nombre: String
    let descripcion: String
    let icono: String
    let color: Color
}

struct CategoriaCard: View {
    let categoria: CategoriaDonacion

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: categoria.icono)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .padding(8)
                .background(categoria.color.opacity(0.15))
                .clipShape(Circle())
                .foregroundColor(categoria.color)

            Text(categoria.nombre)
                .font(.system(size: 16, weight: .semibold, design: .rounded))

            Text(categoria.descripcion)
                .font(.system(size: 12, weight: .regular, design: .rounded))
                .foregroundColor(.gray)
                .lineLimit(3)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.color.opacity(0.05))
        .clipShape(.rect(cornerRadius: 18))
    }
}

#Preview {
    CategoriasView()
}
