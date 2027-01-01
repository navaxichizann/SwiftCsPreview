import SwiftUI
import SwiftCsPreview

public struct FeatureList: View {
    @State public var SIui = false
    @State public var dragOffset: CGFloat = 0
    @State public var bool: [Bool] = [false, false, false, false, false]
    @State public var color: Bool = false
    @State public var Val: Int = 0
    @State public var Alert: [Bool] = [false, false, false, false, false]
    @State public var skipAle: [Bool] = [false, false, false, false]
    @StateObject private var viewModel = ReleaseFetcher()
    @Environment(\.openURL) public var openlink
    var item = ["1.2.3-P6", "1.2.3[Preview-6]"]
    
    public var unevroundedrect: UnevenRoundedRectangle {
        UnevenRoundedRectangle(topLeadingRadius: 15, bottomLeadingRadius: 0, bottomTrailingRadius: 15, topTrailingRadius: 0, style: .continuous)
    }
    
    public struct ColorItem: Identifiable {
        public let id = UUID()
        public let name: String
        public let color: Color
        public let textColor: Color
    }
    
    public let importedColors: [ColorItem] = [
        .init(name: "Coral", color: .coral, textColor: .primary),
        .init(name: "Ruby", color: .ruby, textColor: .white),
        .init(name: "Copper", color: .copper, textColor: .white),
        .init(name: "Lemon", color: .lemon, textColor: .black),
        .init(name: "Gold", color: .gold, textColor: .white),
        .init(name: "Lime", color: .lime, textColor: .black),
        .init(name: "Matcha", color: .matcha, textColor: .primary),
        .init(name: "Emerald", color: .emerald, textColor: .white),
        .init(name: "Diamonds", color: .diamonds, textColor: .black),
        .init(name: "Lapis", color: .lapis, textColor: .white),
        .init(name: "Amethyst", color: .amethyst, textColor: .white),
        .init(name: "Tan", color: .tan, textColor: .primary),
        .init(name: "Cream", color: .cream, textColor: .black),
        .init(name: "MilkyQuartz", color: .milkyQuartz, textColor: .black),
        .init(name: "Pig", color: .pig, textColor: .black),
        .init(name: "RoseQuartz", color: .roseQuartz, textColor: .white),
        .init(name: "Magenta", color: .magenta, textColor: .primary),
        .init(name: "Concrete", color: .concrete, textColor: .black),
        .init(name: "LightGray", color: .lightGray, textColor: .black),
        .init(name: "DarkGray", color: .darkGray, textColor: .white),
        .init(name: "Charcoal", color: .charcoal, textColor: .white)
    ]
    
    public let allColors: [ColorItem] = [
        .init(name: "Coral", color: .coral, textColor: .primary),
        .init(name: "Red", color: .red, textColor: .primary),
        .init(name: "Ruby", color: .ruby, textColor: .white),
        .init(name: "Orange", color: .orange, textColor: .primary),
        .init(name: "Copper", color: .copper, textColor: .white),
        .init(name: "Lemon", color: .lemon, textColor: .black),
        .init(name: "Yellow", color: .yellow, textColor: .black),
        .init(name: "Gold", color: .gold, textColor: .white),
        .init(name: "Lime", color: .lime, textColor: .black),
        .init(name: "Green", color: .green, textColor: .primary),
        .init(name: "Matcha", color: .matcha, textColor: .primary),
        .init(name: "Emerald", color: .emerald, textColor: .white),
        .init(name: "Mint", color: .mint, textColor: .primary),
        .init(name: "Teal", color: .teal, textColor: .primary),
        .init(name: "Diamonds", color: .diamonds, textColor: .black),
        .init(name: "Cyan", color: .cyan, textColor: .primary),
        .init(name: "Blue", color: .blue, textColor: .primary),
        .init(name: "Lapis", color: .lapis, textColor: .white),
        .init(name: "Indigo", color: .indigo, textColor: .primary),
        .init(name: "Amethyst", color: .amethyst, textColor: .white),
        .init(name: "Purple", color: .purple, textColor: .primary),
        .init(name: "Magenta", color: .magenta, textColor: .primary),
        .init(name: "Pink", color: .pink, textColor: .primary),
        .init(name: "RoseQuartz", color: .roseQuartz, textColor: .white),
        .init(name: "Pig", color: .pig, textColor: .black),
        .init(name: "MilkyQuartz", color: .milkyQuartz, textColor: .black),
        .init(name: "Cream", color: .cream, textColor: .black),
        .init(name: "Brown", color: .brown, textColor: .primary),
        .init(name: "Tan", color: .tan, textColor: .primary),
        .init(name: "White", color: .white, textColor: .black),
        .init(name: "Concrete", color: .concrete, textColor: .black),
        .init(name: "LightGray", color: .lightGray, textColor: .black),
        .init(name: "Gray", color: .gray, textColor: .black),
        .init(name: "DarkGray", color: .darkGray, textColor: .white),
        .init(name: "Charcoal", color: .charcoal, textColor: .white),
        .init(name: "Black", color: .black, textColor: .white)
    ]
    
    public init() {}
    
    public var body: some View {
        VStack {
            Text("Feature List")
                .font(.system(size: 25, weight: .bold))
            ZStack(alignment: .topLeading) {
                ScrollView {
                    LazyVStack {
                        ZStack {
                            VStack(spacing: 3) {
                                Text("Color")
                                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                                Text(color ? "Show All Colors ×36" : "Show imported Colors ×21")
                                    .font(.system(size: 13.5, weight: .light, design: .rounded))
                                    .id(color)
                                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                            }
                            GlossyToggle(
                                Binding(
                                    get: { color },
                                    set: { newValue in
                                        withAnimation(.snappy(duration: 0.3)) {
                                            color = newValue
                                        }
                                    }
                                ),
                                type: .box(.icon(on: "checkmark", off: "xmark"))
                            )
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        }
                        
                        ColorGrid(items: color ? allColors : importedColors)
                            .animation(.snappy(duration: 0.4), value: color)
                        
                        Text("GlossyElements")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .padding(.top, 10)
                        GlossyStepperShow()
                            .padding(.horizontal, 20)
                        GlossyButtonShow()
                        GlossyToggleShow()
                        Text("Shape")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .padding(.top, 10)
                        TriangleShapeShow()
                        VStack(spacing: 2){
                            Text("Made by Nvxxichizann on Github")
                                .font(.system(size: 15, weight: .light, design: .rounded))
                            Text("This project uses MIT License")
                                .font(.system(size: 10, weight: .light, design: .rounded))
                            Text("© 2026 Nvxxichizann")
                                .font(.system(size: 10, weight: .light, design: .rounded))
                            Image(systemName: "cube.transparent")
                                .font(.system(size: 15, weight: .light))
                            Button("Settings & Information") {
                                withAnimation(.bouncy){
                                    SIui.toggle()
                                }
                            }
                        }
                        .padding(.top, 5)
                    }
                    .padding(10)
                }
                .frame(maxWidth: 600, maxHeight: 445)
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 15))
                .clipShape(.rect(cornerRadius: 15))
                .padding(5)
                .shadow(radius: 5)
                
                ZStack {
                    Rectangle()
                        .foregroundStyle(.white)
                        .frame(width: 92.5, height: 30)
                        .clipShape(unevroundedrect)
                        .padding(5)
                        .opacity(0.75)
                    Text("Ver: \(item[0])")
                        .font(.system(size: 13, weight: .light, design: .rounded))
                        .foregroundStyle(.black)
                        .padding(8)
                }
            }
            .padding(.bottom, -2)
            SIinterface()
                .padding(.top, -4)
        }
    }
    
    @ViewBuilder
    public func GlossyButtonShow() -> some View {
        LazyVStack{
            Text("GlossyButton")
            GlossyButton(
                action: {
                    withAnimation(.spring(duration: 0.2)) {
                        bool[0].toggle()
                    }
                },
                label: {
                    Text(bool[0] ? "GlossyButton!" : "Button")
                        .bold()
                }
            )
        }
    }
    
    public func GlossyToggleShow() -> some View {
        LazyVStack{
            Text(bool[1] ? "Slider: isOn" : "GlossyToggle: Slider")
            GlossyToggle($bool[1])
            GlossyToggle($bool[1], glass: .glass(.normal))
            GlossyToggle($bool[1], glass: .glass(.frosted))
            Text(bool[4] ? "Switcher: isOn" : "GlossyToggle: Switcher")
            HStack {
                GlossyToggle($bool[4], type: .switcher(.power(.one)))
                GlossyToggle($bool[4], type: .switcher(.power(.one)), glass: .glass(.normal))
                GlossyToggle($bool[4], type: .switcher(.power(.one)), glass: .glass(.frosted))
            }
            Text(bool[2] ? "Box: isOn" : "GlossyToggle: Box")
            HStack {
                GlossyToggle($bool[2], type: .box(.power))
                GlossyToggle($bool[2], type: .box(.power), glass: .glass(.normal))
                GlossyToggle($bool[2], type: .box(.power), glass: .glass(.frosted))
            }
        }
    }
    
    public func GlossyStepperShow() -> some View {
        VStack {
            Text("GlossyStepper")
            GlossyStepper(style: .disconnect(.capsule) ,value: $Val ,range: 0...6){
                Text(Val == 6 ? "S" : Val == 5 ? "St" : Val == 4 ? "Ste" : Val == 3 ? "Step" : Val == 2 ? "Stepp" : Val == 1 ? "Steppe" : "Stepper")
            }
        }
    }
    
    public func TriangleShapeShow() -> some View {
        VStack {
            Text("Triangle")
            Triangle()
                .frame(width: 120, height: 100)
            Text("RightTriangle")
            RightTriangle()
                .frame(width: 100, height: 100)
        }
    }
    
    @ViewBuilder
    public func SIinterface() -> some View {
        ZStack {
            if SIui {
                TabView {
                    Tab("Settings", systemImage: "gearshape") {
                        Text("Settings")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                    }
                    Tab("Information", systemImage: "info") {
                        ScrollView {
                            LazyVStack {
                                Text("Information")
                                    .font(.system(size: 17, weight: .bold, design: .rounded))
                                Gitlink()
                                    .padding(.bottom, -2)
                                Info()
                            }
                            .padding(.vertical, 10)
                            .padding(.bottom, 40)
                        }
                    }
                    Tab("Support", systemImage: "heart") {
                        VStack {
                            Text("Support")
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                            Text("Contact")
                                .padding(.bottom, -2)
                            SupportC()
                                .padding(.vertical, -5)
                            Text("Support us")
                                .padding(.vertical, -1)
                            SupportU()
                                .padding(.vertical, -5)
                        }
                    }
                }
                .tabViewStyle(.page)
                .clipShape(.rect(cornerRadius: 15))
                .tabBarMinimizeBehavior(.onScrollDown)
                .frame(maxWidth: 600, maxHeight: 300)
                .background(.ultraThinMaterial, in: .rect(cornerRadius: 15))
                .shadow(radius: 5)
                .offset(x: dragOffset)
                .opacity(1 - Double(abs(dragOffset) / 300))
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            if value.translation.width < 0 {
                                dragOffset = value.translation.width
                            }
                        }
                        .onEnded { value in
                            if value.translation.width < -100 {
                                withAnimation(.bouncy) {
                                    SIui = false
                                }
                            }
                            withAnimation(.spring()) {
                                dragOffset = 0
                            }
                        }
                )
                .transition(.move(edge: .leading).combined(with: .opacity).combined(with: .blurReplace).combined(with: .scale))
                .padding(.horizontal, 6)
            }
        }
        .task {
            await viewModel.fetchLatestRelease(owner: "navaxichizann", repo: "SwiftCs")
        }
    }
    
    public func Info() -> some View {
        LazyVStack {
            Text("Version")
                .font(.system(size: 15, weight: .semibold))
            Text("Current Version: \(item[1])")
            Text("Latest Version: \(viewModel.extractedNote)")
            Text("Update Required: \(viewModel.version == item[0] ? "No" : "Yes")")
            Text("Lincense")
                .font(.system(size: 15, weight: .semibold))
            RoundedRectangle(cornerRadius: 10)
                .foregroundStyle(.black.opacity(0.10))
                .frame(maxWidth: .infinity, maxHeight: 250)
                .frame(height: 250)
                .overlay(
                    ScrollView{
                        Text("""
                    MIT License
                    
                    Copyright (c) 2026 Nvxxichizann
                    
                    Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
                    
                    The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
                    
                    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
                    """)
                        .font(.system(size: 13, weight: .light))
                    }
                        .padding(5)
                )
                .padding(.horizontal, 10)
        }
        .padding(.top, -5)
    }
    
    public func SupportC() -> some View {
        LazyVStack {
            Button(action: {
                if !skipAle[0] {
                    Alert[0] = true
                } else {
                    openlink(URL(string: "mailto:navaxichizann@icloud.com")!)
                }
            }, label: {
                Text("Email")
                Image(systemName: "envelope")}
            )
            .alert("Open Email?", isPresented: $Alert[0]) {
                Button("Open", role: .confirm) {
                    openlink(URL(string: "mailto:navaxichizann@icloud.com")!)
                    skipAle[0] = true
                }
                Button("Cancel", role: .cancel) {
                }
            } message: {
                Text("Open email application to send an email?")
            }
            Button(action: {
                if !skipAle[1] {
                    Alert[1] = true
                } else {
                    openlink(URL(string: "https://discord.gg/WZf8PVTA")!)
                }
            }, label: {
                Text("Discord")
                Image(.discord)
                    .resizable()
                    .frame(width: 18, height: 18)
            })
            .alert("Open Discord?", isPresented: $Alert[1]) {
                Button("Open", role: .confirm) {
                    openlink(URL(string: "https://discord.gg/WZf8PVTA")!)
                    skipAle[1] = true
                }
                Button("Cancel", role: .cancel) {
                }
            } message: {
                Text("Open discord application/website to open direct message?")
            }
        }
    }
    
    public func SupportU() -> some View {
        LazyVStack {
            Button(action: {
                if !skipAle[2] {
                    Alert[2] = true
                } else {
                    openlink(URL(string: "https://www.patreon.com/ichizan_studio?utm_campaign=creatorshare_creator")!)
                }
            }, label: {
                Text("Patreon")
                Image(systemName: "p.circle")
            })
            .alert("Open Patreon?", isPresented: $Alert[2]) {
                Button("Open", role: .confirm) {
                    openlink(URL(string: "https://www.patreon.com/ichizan_studio?utm_campaign=creatorshare_creator")!)
                    skipAle[2] = true
                }
                Button("Cancel", role: .cancel) {
                }
            } message: {
                Text("Open Patreon application/website to visit Ichizan Studio?")
            }
        }
    }
    
    public func Gitlink() -> some View {
        Button(action: {
            withAnimation(.bouncy) {
                bool[3] = true
            }
        }, label: {
            Image(.github)
                .resizable()
                .frame(width: 18, height: 18)
            Text("Github")
            Image(systemName: "chevron.left.forwardslash.chevron.right")
        })
        .popover(isPresented: $bool[3]) {
            VStack{
                Text("SwiftCs Repositories")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                GlassEffectContainer {
                    HStack {
                        Button(action: {
                            if !skipAle[3] {
                                Alert[3] = true
                            } else {
                                openlink(URL(string: "https://github.com/navaxichizann/SwiftCs")!)
                            }
                        }, label: {
                            Text("Core")
                        })
                        .alert("Open Github?", isPresented: $Alert[3]) {
                            Button("Open", role: .confirm) {
                                openlink(URL(string: "https://github.com/navaxichizann/SwiftCs")!)
                                skipAle[3] = true
                            }
                            Button("Cancel", role: .cancel) {
                            }
                        } message: {
                            Text("Open Github application/website to visit SwiftCs?")
                        }
                        .buttonStyle(.glass)
                        Button(action: {
                            if !skipAle[3] {
                                Alert[4] = true
                            } else {
                                openlink(URL(string: "https://github.com/navaxichizann/SwiftCsPreview")!)
                            }
                        }, label: {
                            Text("Preview")
                        })
                        .alert("Open Github?", isPresented: $Alert[4]) {
                            Button("Open", role: .confirm) {
                                openlink(URL(string: "https://github.com/navaxichizann/SwiftCsPreview")!)
                                skipAle[3] = true
                            }
                            Button("Cancel", role: .cancel) {
                            }
                        } message: {
                            Text("Open Github application/website to visit SwiftCsPreview?")
                        }
                    }
                    .buttonStyle(.glass)
                }
            }
            .padding(10)
            .padding(.horizontal, 20)
            .presentationCompactAdaptation(.popover)
        }
    }
    @ViewBuilder
    public func ColorGrid(items: [ColorItem]) -> some View {
        let columns = [
            GridItem(.flexible(), spacing: 4),
            GridItem(.flexible(), spacing: 4),
            GridItem(.flexible(), spacing: 4)
        ]
        
        LazyVGrid(columns: columns, spacing: 4) {
            ForEach(items) { item in
                RoundedRectangle(cornerRadius: 3)
                    .foregroundStyle(item.color)
                    .frame(height: 110)
                    .overlay(
                        Text(item.name)
                            .opacity(0.65)
                            .foregroundStyle(item.textColor)
                    )
                    .transition(.scale.combined(with: .opacity).combined(with: .blurReplace).combined(with: .move(edge: .bottom)))
            }
        }
    }
}
