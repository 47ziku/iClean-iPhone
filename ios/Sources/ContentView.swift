
import SwiftUI

struct ContentView: View {
    @AppStorage("appearanceMode") private var appearanceMode = "system"

    private var preferredScheme: ColorScheme? {
        switch appearanceMode {
        case "light":
            return .light
        case "dark":
            return .dark
        default:
            return nil
        }
    }

    var body: some View {
        TabView {
            homeView
                .tabItem {
                    Label("Inicio", systemImage: "house")
                }

            settingsView
                .tabItem {
                    Label("Configuración", systemImage: "gearshape")
                }
        }
        .preferredColorScheme(preferredScheme)
    }

    private var homeView: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("iClean")
                            .font(.largeTitle.bold())

                        Text("Recupera espacio en tu iPhone")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 12)
                }

                Section("Limpieza inteligente") {
                    Label("Fotos duplicadas y similares",
                          systemImage: "photo.on.rectangle.angled")

                    Label("Vídeos que ocupan más espacio",
                          systemImage: "video")

                    Label("Archivos y descargas",
                          systemImage: "folder")

                    Label("Almacenamiento de aplicaciones",
                          systemImage: "apps.iphone")
                }

                Section("Almacenamiento") {
                    Label("Espacio recuperable",
                          systemImage: "externaldrive")

                    Label("Historial de limpieza",
                          systemImage: "chart.bar")
                }
            }
            .navigationTitle("Inicio")
        }
    }

    private var settingsView: some View {
        NavigationStack {
            Form {
                Section("Apariencia") {
                    Picker("Diseño de iClean", selection: $appearanceMode) {
                        Text("Automático").tag("system")
                        Text("Claro").tag("light")
                        Text("Oscuro").tag("dark")
                    }
                    .pickerStyle(.inline)
                }

                Section("Privacidad y permisos") {
                    Label("Acceso a fotografías",
                          systemImage: "photo")

                    Label("Acceso a archivos",
                          systemImage: "folder")
                }

                Section("Información") {
                    HStack {
                        Text("Aplicación")
                        Spacer()
                        Text("iClean")
                            .foregroundStyle(.secondary)
                    }

                    HStack {
                        Text("Versión")
                        Spacer()
                        Text("1.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Configuración")
        }
    }
}
