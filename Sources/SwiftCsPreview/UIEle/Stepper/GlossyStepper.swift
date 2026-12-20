import SwiftUI

public enum style {
    case connect
    case disconnect(_ look: looks)
    
    public enum looks {
        case circle
        case capsule
    }
}

public struct GlossyStepper<Label: View>: View {
    public var Var: Binding<Int>
    public var label: Label
    public var style: style
    public var ins: ClosedRange<Int>
    
    public init(
        style: style = .connect,
        value: Binding<Int>,
        range: ClosedRange<Int>,
        @ViewBuilder label: () -> Label,
    ){
        self.Var = value
        self.label = label()
        self.ins = range
        self.style = style
    }
    
    public var body: some View {
        HStack{
            label
            Spacer()
            switch style {
            case .connect :
                GlassEffectContainer{
                    HStack(spacing: -15){
                        Button(action: {Var.wrappedValue -= 1}, label: {
                            Image(systemName: "minus") .frame(width: 15, height: 15); Text("")
                        })
                            .disabled(Var.wrappedValue == ins.lowerBound)
                            .buttonStyle(.glass)
                        Divider()
                            .frame(width: 10,height: 29)
                            .glassEffect()
                        Button(action: {Var.wrappedValue += 1}, label: {
                            Text(""); Image(systemName: "plus") .frame(width: 15, height: 15)
                        })
                            .disabled(Var.wrappedValue == ins.upperBound)
                            .buttonStyle(.glass)
                    }
                }
            case .disconnect(let looks) :
                switch looks {
                case .capsule :
                    HStack(spacing: 5){
                        Button(action: {Var.wrappedValue -= 1}, label: {Image(systemName: "minus") .frame(width: 15, height: 15)})
                            .disabled(Var.wrappedValue == ins.lowerBound)
                            .buttonStyle(.glass)
                        Button(action: {Var.wrappedValue += 1}, label: {Image(systemName: "plus") .frame(width: 15, height: 15)})
                            .disabled(Var.wrappedValue == ins.upperBound)
                            .buttonStyle(.glass)
                    }
                case .circle :
                    HStack(spacing: 5){
                        Button(action: {Var.wrappedValue -= 1}, label: {Image(systemName: "minus") .frame(width: 15, height: 15)})
                            .disabled(Var.wrappedValue == ins.lowerBound)
                            .buttonStyle(.glass)
                            .buttonBorderShape(.circle)
                        Button(action: {Var.wrappedValue += 1}, label: {Image(systemName: "plus") .frame(width: 15, height: 15)})
                            .disabled(Var.wrappedValue == ins.upperBound)
                            .buttonStyle(.glass)
                            .buttonBorderShape(.circle)
                    }
                }
            }
        }
    }
}
