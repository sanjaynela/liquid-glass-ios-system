import SwiftUI

struct GlassTextField: View {
    var placeholder: String
    @Binding var text: String
    var systemImage: String? = nil
    var isSecure: Bool = false

    var body: some View {
        HStack(spacing: 10) {
            if let systemImage {
                Image(systemName: systemImage)
                    .foregroundStyle(.secondary)
                    .font(.system(size: 16, weight: .semibold))
            }

            if isSecure {
                SecureField(placeholder, text: $text)
                    .textInputAutocapitalization(.never)
            } else {
                TextField(placeholder, text: $text)
                    .textInputAutocapitalization(.never)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .glassSurface(cornerRadius: 18, material: .ultraThinMaterial, allowsShadow: false)
    }
}

#Preview {
    ZStack {
        GlassBackground()
        VStack(spacing: 12) {
            GlassTextField(placeholder: "Email", text: .constant(""), systemImage: "envelope.fill")
            GlassTextField(placeholder: "Password", text: .constant(""), systemImage: "lock.fill", isSecure: true)
        }
        .padding(22)
    }
}


