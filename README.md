# Liquid Glass iOS System

A complete iOS demo application showcasing the **Liquid Glass** design language — a modern UI approach featuring frosted glass surfaces, subtle depth cues, and fluid motion. Built entirely with SwiftUI and standard iOS materials.

![iOS 17+](https://img.shields.io/badge/iOS-17%2B-blue)
![SwiftUI](https://img.shields.io/badge/SwiftUI-5.9%2B-orange)
![Xcode](https://img.shields.io/badge/Xcode-16.4%2B-blue)

---

## 📖 Table of Contents

- [Overview](#overview)
- [Design Philosophy](#design-philosophy)
- [Apple's Liquid Glass Connection](#apples-liquid-glass-connection)
- [Project Structure](#project-structure)
- [Screens](#screens)
- [Components (GlassKit)](#components-glasskit)
- [Code Examples](#code-examples)
- [Getting Started](#getting-started)
- [Requirements](#requirements)

---

## 🎨 Overview

**Liquid Glass iOS System** is a fully-functional demo app that demonstrates how to build a complete iOS application using "liquid glass" design principles. Every surface, card, button, and input field shares the same frosted glass treatment for visual consistency.

### Key Features

- ✅ **5 Main Screens**: Login, Home/Dashboard, Explore, Search, Profile
- ✅ **Lab Tab**: Interactive demos for glass cards and morphing animations
- ✅ **Floating Tab Navigation**: Collapsible glass tab bar
- ✅ **Complete Component Library**: Reusable glass-themed UI elements
- ✅ **Animated Background**: Morphing gradient blobs for depth
- ✅ **iPhone-Optimized**: Designed and tested for iPhone 12 Pro and similar devices

---

## 💡 Design Philosophy

### What is "Liquid Glass"?

Liquid Glass is a design language that creates the illusion of physical depth through:

1. **Frosted Materials**: Using iOS's `.ultraThinMaterial` for translucency
2. **Subtle Strokes**: White borders at ~18-22% opacity for edge definition
3. **Lens Highlights**: Radial gradients that simulate light refraction
4. **Soft Shadows**: Depth cues without harsh edges
5. **Fluid Motion**: Animated elements that feel organic and alive

### Design Principles

| Principle | Implementation |
|-----------|----------------|
| **Consistency** | All interactive surfaces use the same glass treatment |
| **Depth** | Layered shadows and highlights create visual hierarchy |
| **Motion** | Animated backgrounds and morphing shapes add life |
| **Clarity** | High-contrast text on frosted backgrounds ensures readability |
| **Accessibility** | Falls back to solid colors when `reduceTransparency` is enabled |

---

## 🍎 Apple's Liquid Glass Connection

### iOS Materials Used

This project uses **Apple's official vibrancy materials** as the foundation for the liquid glass effect:

#### 1. **`.ultraThinMaterial`**
```swift
RoundedRectangle(cornerRadius: 28, style: .continuous)
    .fill(.ultraThinMaterial)
```
**Purpose**: Creates the frosted glass base layer. This is Apple's built-in material that adapts to light/dark mode automatically.

**Official Apple Guidelines**: Part of iOS's [Materials system](https://developer.apple.com/design/human-interface-guidelines/materials) introduced in iOS 15.

#### 2. **Vibrancy Effects**
```swift
.background(.ultraThinMaterial)
.overlay {
    RoundedRectangle(cornerRadius: cornerRadius)
        .strokeBorder(.white.opacity(0.18), lineWidth: 1)
}
```
**Purpose**: Adds edge definition while maintaining the glass aesthetic.

#### 3. **Continuous Corner Radius**
```swift
RoundedRectangle(cornerRadius: 28, style: .continuous)
```
**Purpose**: Apple's `.continuous` corner style creates smoother, more organic curves (vs. standard circular arcs).

**Where It's Used**: System apps like Control Center, Notifications, and Safari tabs.

#### 4. **Adaptive Color Scheme**
```swift
@Environment(\.colorScheme) private var colorScheme
@Environment(\.accessibilityReduceTransparency) private var reduceTransparency
```
**Purpose**: Respects system settings and accessibility preferences.

### Apple Design Guidelines Followed

| Guideline | How We Implement It |
|-----------|---------------------|
| **[SF Symbols](https://developer.apple.com/sf-symbols/)** | All icons use SF Symbols with proper weight/sizing |
| **[Typography](https://developer.apple.com/design/human-interface-guidelines/typography)** | Dynamic Type with `.headline`, `.subheadline`, semantic styles |
| **[Color](https://developer.apple.com/design/human-interface-guidelines/color)** | Semantic colors (`.primary`, `.secondary`) that adapt to themes |
| **[Materials](https://developer.apple.com/design/human-interface-guidelines/materials)** | Official iOS materials as base layers |
| **[Motion](https://developer.apple.com/design/human-interface-guidelines/motion)** | Respects `reduceMotion` accessibility setting |

### "Liquid Glass" Enhancement Layer

While we use Apple's official materials as the foundation, we **enhance** them with:

```swift
// Lens highlight for "liquid" refraction effect
.overlay {
    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        .fill(
            RadialGradient(
                colors: [
                    Color.white.opacity(0.16),
                    Color.clear
                ],
                center: .topLeading,
                startRadius: 18,
                endRadius: 240
            )
        )
        .offset(x: highlightOffset.width, y: highlightOffset.height)
        .blendMode(.softLight)
}
```

This creates the signature "liquid" look while staying fully compatible with iOS standards.

---

## 📁 Project Structure

```
liquidglassIosSystem/
├── liquidglassIosSystem/
│   ├── liquidglassIosSystemApp.swift      # App entry point
│   ├── ContentView.swift                  # Login/Tab router
│   │
│   ├── GlassKit/                          # ✨ Component Library
│   │   ├── GlassStyle.swift               # Central theming system
│   │   ├── Components/
│   │   │   ├── GlassBackground.swift      # Animated background
│   │   │   ├── GlassCard.swift            # Main container component
│   │   │   ├── GlassButton.swift          # Interactive button
│   │   │   ├── GlassTextField.swift       # Text input field
│   │   │   ├── GlassSearchBar.swift       # Search input
│   │   │   └── GlassBottomSheet.swift     # Modal sheet launcher
│   │   └── Morphing/
│   │       └── MorphingBlob.swift         # Animated shape
│   │
│   ├── Screens/                           # 📱 App Screens
│   │   ├── LoginScreen.swift              # Authentication entry
│   │   ├── MainTabView.swift              # Floating tab navigation
│   │   ├── DashboardScreen.swift          # Home/Stats overview
│   │   ├── ExploreScreen.swift            # Browse spaces
│   │   ├── SearchScreen.swift             # Search functionality
│   │   ├── ProfileScreen.swift            # User settings
│   │   ├── LabScreen.swift                # Component demos
│   │   ├── GlassCardDemoScreen.swift      # Interactive card demo
│   │   └── MorphingBlobDemoScreen.swift   # Animation controls
│   │
│   └── Data/
│       └── SystemMockData.swift           # Sample data models
│
└── README.md                              # This file
```

---

## 📱 Screens

### 1. **LoginScreen** (`LoginScreen.swift`)
**Purpose**: Authentication entry point with email/password fields and sign-in options.

![Login Screen](loginPage.PNG)

**Components Used**:
- `GlassCard` - Container for sign-in form
- `GlassTextField` - Email and password inputs
- `GlassButton` - Primary action button
- `Toggle` - "Remember me" checkbox

**Key Features**:
- Skip option for demo purposes
- Accessible theme note card
- Full-width layout optimized for iPhone

```swift
GlassCard {
    VStack(alignment: .leading, spacing: 12) {
        Text("Sign in").font(.headline)
        GlassTextField(placeholder: "Email", text: $email, systemImage: "envelope.fill")
        GlassTextField(placeholder: "Password", text: $password, systemImage: "lock.fill", isSecure: true)
        GlassButton(title: "Continue", systemImage: "arrow.right") {
            isLoggedIn = true
        }
    }
}
```

---

### 2. **DashboardScreen** (`DashboardScreen.swift`)
**Purpose**: Main hub showing stats, quick actions, and recent activity.

![Home/Dashboard Screen](homePage.PNG)

**Components Used**:
- `GlassCard` - Hero card, stat cards, action cards, activity lists
- `GlassButton` - Navigation pills
- Custom `statsRow` - 3-column grid of metrics

**Key Features**:
- Statistics overview (Surfaces, Motion, Theme)
- Quick navigation to Explore/Search/Lab
- Recent activity timeline
- Settings sheet accessible via toolbar

**Sections**:
1. **Header**: Greeting and app title
2. **Hero Card**: Feature highlight with icon and description
3. **Stats Row**: Three metric cards side-by-side
4. **Quick Actions**: Navigation shortcuts
5. **Recent Activity**: Latest user actions with timestamps

---

### 3. **ExploreScreen** (`ExploreScreen.swift`)
**Purpose**: Browse themed "spaces" in a grid layout with trending topics.

![Explore Screen](explorePage.PNG)

**Components Used**:
- `LazyVGrid` - 2-column grid for space cards
- `GlassCard` - Space cards and trending section
- `NavigationLink` - Drill-down to space details

**Key Features**:
- Responsive grid layout
- Color-coded space icons
- Trending topics list with accent dots
- Detail pages with note-taking capability

**Data Model**:
```swift
struct SystemSpace: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let icon: String
    let color: Color
}
```

---

### 4. **SearchScreen** (`SearchScreen.swift`)
**Purpose**: Real-time search filtering with results display.

![Search Screen](searchPage.PNG)

**Components Used**:
- `GlassSearchBar` - Search input with icon
- `GlassCard` - Results header and result items
- `NavigationLink` - Tap to view result details

**Key Features**:
- Live search filtering (updates as you type)
- Result count display
- Chevron indicators for navigable items
- Empty state handling

**Search Logic**:
```swift
private var filteredSpaces: [SystemSpace] {
    let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !q.isEmpty else { return SystemMockData.spaces }
    return SystemMockData.spaces.filter {
        $0.name.localizedCaseInsensitiveContains(q) || 
        $0.description.localizedCaseInsensitiveContains(q)
    }
}
```

---

### 5. **ProfileScreen** (`ProfileScreen.swift`)
**Purpose**: User settings, preferences, and account management.

![Profile Screen](profilePage.PNG)

**Components Used**:
- `GlassCard` - Profile header, preferences, about section
- `Toggle` - Preference switches
- `GlassButton` - Sign out action

**Key Features**:
- User avatar with name/title
- Preference toggles (Notifications, Haptics, High contrast)
- About section explaining the app
- Sign out functionality

---

### 6. **LabScreen** (`LabScreen.swift`)
**Purpose**: Component showcase and interactive demos.

![Lab Screen](labPage.PNG)

**Components Used**:
- `List` with `.scrollContentBackground(.hidden)` for glass effect
- `NavigationLink` to demo screens
- `Label` with SF Symbols

**Demo Screens**:
1. **GlassCardDemoScreen**: Adjust corner radius with live preview
2. **MorphingBlobDemoScreen**: Control animation speed, amplitude, size
3. **ComponentsScreen**: Test fields, buttons, and sheets

**Why a Lab Tab?**
Keeps experimental/demo features discoverable without cluttering the main app experience.

---

### 7. **MainTabView** (`MainTabView.swift`)
**Purpose**: Floating glass tab bar navigation system.

**Components Used**:
- Custom `GlassFloatingTabBar` with morphing shape
- `TabView` for screen management
- `Namespace` for matched geometry transitions

**Key Features**:
- **Collapsible Design**: Taps to expand, auto-collapses after selection
- **Morphing Animation**: Circle ↔ Capsule transition
- **5 Tabs**: Home, Explore, Search, Profile, Lab
- **Visual Feedback**: Selected state with `.symbolEffect(.bounce)`

```swift
// Morphing tab bar with matched geometry
@Namespace private var navMorph

ZStack {
    if isExpanded {
        Capsule().matchedGeometryEffect(id: "tab-surface", in: navMorph)
    } else {
        Circle().matchedGeometryEffect(id: "tab-surface", in: navMorph)
    }
}
```

---

## 🧩 Components (GlassKit)

### Core Components

#### **1. GlassStyle** (`GlassStyle.swift`)
**What It Does**: Centralized theming system for all glass surfaces.

**Key Properties**:
```swift
struct GlassStyle {
    var strokeOpacity: Double = 0.22        // Border brightness
    var highlightOpacity: Double = 0.16     // Lens refraction intensity
    var shadowOpacity: Double = 0.10        // Depth shadow
    var shadowRadius: CGFloat = 16          // Shadow blur
    var shadowY: CGFloat = 10               // Shadow offset
}
```

**Environment Integration**:
```swift
@Environment(\.liquidGlassStyle) private var style
```

**Usage**:
```swift
// Apply custom style to a section
GlassContainer(style: customStyle) {
    // All child glass surfaces inherit this style
}
```

---

#### **2. GlassBackground** (`GlassBackground.swift`)
**What It Does**: Full-screen animated background with morphing gradient blobs.

**Apple Components Used**:
- `LinearGradient` for base layer
- `Circle` with `.blur()` for depth
- `TimelineView` for continuous animation
- `MorphingBlob` custom shape

**Features**:
- Dark gradient base (cyan → purple → pink)
- 2 animated morphing blobs with `.blendMode(.plusLighter)`
- 3 static circles for additional depth
- Respects `showsAnimatedAccent` flag for performance control

**Code Example**:
```swift
.background {
    GlassBackground()
        .ignoresSafeArea()
}
```

---

#### **3. GlassCard** (`GlassCard.swift`)
**What It Does**: Primary container component for content grouping.

**Apple Components Used**:
- `.ultraThinMaterial` for frosted glass effect
- `RoundedRectangle(.continuous)` for smooth corners
- `.strokeBorder()` for edge definition
- `.shadow()` for depth

**Anatomy**:
```swift
content
    .padding(18)                                    // Inner spacing
    .background(.ultraThinMaterial)                 // Frosted glass
    .overlay {
        RoundedRectangle(cornerRadius: 28)
            .strokeBorder(.white.opacity(0.18))     // Edge highlight
    }
    .shadow(color: .black.opacity(0.25), radius: 18) // Depth
```

**Customization**:
```swift
GlassCard(cornerRadius: 30) {
    Text("Custom corner radius")
}
```

---

#### **4. GlassButton** (`GlassButton.swift`)
**What It Does**: Interactive button with press state and haptic feel.

**Apple Components Used**:
- `.buttonStyle(.plain)` to control appearance
- `.scaleEffect()` for press animation
- `.spring()` animation for organic feel

**Features**:
- SF Symbol + text layout
- Press state visual feedback (scale down to 96%)
- Configurable corner radius
- Optional shadow

**Interactive States**:
```swift
@State private var pressed = false

.scaleEffect(pressed ? 0.96 : 1.0)
.onLongPressGesture(minimumDuration: 0, pressing: { isPressing in
    pressed = isPressing
})
```

---

#### **5. GlassTextField** (`GlassTextField.swift`)
**What It Does**: Text input field with glass styling.

**Apple Components Used**:
- `TextField` / `SecureField` for input
- `.textInputAutocapitalization(.never)` for email-friendly behavior
- SF Symbol leading icon

**Features**:
- Optional leading icon
- Secure mode for passwords
- Consistent glass surface treatment
- Auto-capitalization control

**Usage**:
```swift
GlassTextField(
    placeholder: "Email",
    text: $email,
    systemImage: "envelope.fill",
    isSecure: false
)
```

---

#### **6. GlassSearchBar** (`GlassSearchBar.swift`)
**What It Does**: Search input with magnifying glass icon.

**Apple Components Used**:
- `TextField` with search placeholder
- `Image(systemName:)` for magnifying glass
- `.font()` and `.foregroundStyle()` for semantic styling

**Features**:
- Always shows search icon
- Semantic color usage (`.secondary`)
- Integrated with glass surface

---

#### **7. GlassBottomSheetLauncher** (`GlassBottomSheet.swift`)
**What It Does**: Button that presents a modal sheet with glass treatment.

**Apple Components Used**:
- `.sheet()` modifier for presentation
- `.presentationDetents()` for sizing
- `.presentationDragIndicator()` for UX
- `.presentationBackground()` for glass effect (iOS 16.4+)

**Features**:
- Multiple detent support (medium, large)
- Drag indicator
- Falls back gracefully on older iOS versions

**Implementation**:
```swift
.sheet(isPresented: $isPresented) {
    SheetContent()
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(.ultraThinMaterial)  // Glass effect!
}
```

---

#### **8. MorphingBlob** (`MorphingBlob.swift`)
**What It Does**: Animated organic shape that "breathes" like liquid.

**Apple Components Used**:
- `Shape` protocol for custom drawing
- `Path` with `addQuadCurve()` for smooth edges
- `AnimatableData` for continuous animation
- `TimelineView` for animation driving

**Algorithm**:
1. Generate N control points in a circle
2. Apply sinusoidal wobble to each radius
3. Connect points with smooth quad curves
4. Animate phase parameter over time

**Control Parameters**:
```swift
MorphingBlob(
    phase: time,           // Animation time
    amplitude: 0.12,       // Wobble intensity
    points: 12             // Shape complexity
)
```

**Visual Effect**:
```swift
.fill(.linearGradient(colors: [.cyan, .blue, .purple]))
.blur(radius: 38)
.blendMode(.plusLighter)
```

---

## 💻 Code Examples

### Example 1: Building a Simple Glass Screen

```swift
import SwiftUI

struct MyGlassScreen: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Header card
                GlassCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome")
                            .font(.title2.weight(.semibold))
                        Text("This is a glass-themed screen")
                            .foregroundStyle(.secondary)
                    }
                }
                
                // Action button
                GlassButton(title: "Get Started", systemImage: "sparkles") {
                    print("Button tapped!")
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .background {
            GlassBackground()
                .ignoresSafeArea()
        }
    }
}
```

---

### Example 2: Custom Glass Component

```swift
struct MyCustomGlassView: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)
            Text("Custom Content")
        }
        .padding(16)
        .glassSurface(
            cornerRadius: 20,
            material: .ultraThinMaterial,
            allowsShadow: true,
            highlightOffset: .zero
        )
    }
}
```

---

### Example 3: Themed Section with Custom Style

```swift
struct ThemedSection: View {
    var body: some View {
        GlassContainer(style: GlassStyle(
            strokeOpacity: 0.30,      // Brighter edges
            highlightOpacity: 0.20,   // Stronger lens effect
            shadowRadius: 20          // Deeper shadow
        )) {
            VStack(spacing: 12) {
                GlassCard { Text("Card 1") }
                GlassCard { Text("Card 2") }
                // Both cards inherit the custom style
            }
        }
    }
}
```

---

### Example 4: Interactive Form with Glass Fields

```swift
struct GlassForm: View {
    @State private var name = ""
    @State private var email = ""
    @State private var acceptTerms = false
    
    var body: some View {
        GlassCard {
            VStack(spacing: 14) {
                GlassTextField(
                    placeholder: "Full Name",
                    text: $name,
                    systemImage: "person.fill"
                )
                
                GlassTextField(
                    placeholder: "Email",
                    text: $email,
                    systemImage: "envelope.fill"
                )
                
                Toggle("Accept Terms", isOn: $acceptTerms)
                    .tint(.cyan)
                
                GlassButton(title: "Submit", systemImage: "checkmark") {
                    submitForm()
                }
            }
        }
    }
}
```

---

### Example 5: Animated Background Control

```swift
struct CustomBackground: View {
    @State private var enableAnimation = true
    
    var body: some View {
        ZStack {
            GlassBackground(showsAnimatedAccent: enableAnimation)
                .ignoresSafeArea()
            
            Toggle("Enable Motion", isOn: $enableAnimation)
                .padding()
        }
    }
}
```

---

## 🚀 Getting Started

### Installation

1. **Clone the repository**:
```bash
git clone <repository-url>
cd liquidglassIosSystem
```

2. **Open in Xcode**:
```bash
open liquidglassIosSystem.xcodeproj
```

3. **Select target device**: iPhone 12 Pro or similar (iOS 17+)

4. **Build and Run**: `⌘ + R`

### Quick Customization

#### Change Theme Colors
Edit `GlassBackground.swift`:
```swift
colors: [
    Color(red: 0.06, green: 0.07, blue: 0.10),  // Dark base
    Color(red: 0.02, green: 0.02, blue: 0.03),  // Darker edge
]
```

#### Adjust Glass Intensity
Edit `GlassStyle.swift`:
```swift
var strokeOpacity: Double = 0.30  // Increase for brighter edges
var highlightOpacity: Double = 0.20  // Increase for more lens effect
```

#### Disable Animations (Performance)
In `GlassBackground.swift`:
```swift
GlassBackground(showsAnimatedAccent: false)
```

---

## 📋 Requirements

- **iOS**: 17.0+ (for latest SwiftUI features)
- **Xcode**: 16.4+ (Swift 5.9+)
- **Device**: iPhone (optimized for iPhone 12 Pro and newer)
- **Simulator**: Works on all iOS 17+ simulators

### Optional Dependencies
- None! This project uses only **native SwiftUI and iOS frameworks**.

---

## 🎯 Use Cases

### Learning
- **SwiftUI Patterns**: See how to structure a complete app
- **Custom Components**: Learn to build reusable UI elements
- **Animation**: Understand `TimelineView`, `Shape`, and morphing
- **Theming**: Centralized style management with Environment

### Production
- **Component Library**: Copy GlassKit into your project
- **Design Reference**: Adapt the liquid glass aesthetic
- **Screen Templates**: Use screens as starting points

### Prototyping
- **Fast MVP**: Pre-built screens for rapid prototyping
- **Design Validation**: Test glass UI with real interactions
- **Client Demos**: Polished look for presentations

---

## 🔧 Customization Guide

### Adding a New Screen

1. Create a new Swift file in `Screens/`:
```swift
import SwiftUI

struct MyNewScreen: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                GlassCard {
                    Text("New Screen Content")
                }
            }
            .padding(20)
        }
        .background {
            GlassBackground()
                .ignoresSafeArea()
        }
        .navigationTitle("My Screen")
    }
}
```

2. Add to `MainTabView` enum:
```swift
enum Tab {
    case dashboard, explore, search, profile, lab, myNew
    
    var title: String {
        switch self {
        case .myNew: return "My Screen"
        // ...
        }
    }
}
```

### Creating Custom Components

Follow the GlassKit pattern:
```swift
struct MyGlassComponent<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(16)
            .glassSurface(cornerRadius: 24)
    }
}
```

---

## 📚 Additional Resources

### Apple Documentation
- [Materials (HIG)](https://developer.apple.com/design/human-interface-guidelines/materials)
- [SwiftUI Materials](https://developer.apple.com/documentation/swiftui/material)
- [SF Symbols](https://developer.apple.com/sf-symbols/)
- [Shape Protocol](https://developer.apple.com/documentation/swiftui/shape)

### Related Design Systems
- iOS Control Center
- macOS Big Sur+ UI
- iPadOS Stage Manager
- watchOS Complications

---

## 🤝 Contributing

Want to improve the Liquid Glass System?

1. **Report Issues**: Found a bug? Open an issue
2. **Suggest Features**: Have ideas? Share them
3. **Submit PRs**: Contributions welcome!

---

## 📄 License

This project is available for personal and educational use. Feel free to adapt the code for your own projects!

---

## 👤 Author

**Sanjay Nelagadde**  
*Liquid Glass Enthusiast*

---

## 🙏 Acknowledgments

- Apple's SwiftUI team for incredible UI frameworks
- iOS Human Interface Guidelines for design inspiration
- The SwiftUI community for continuous learning

---

**Built with ❤️ using SwiftUI and Liquid Glass principles**

