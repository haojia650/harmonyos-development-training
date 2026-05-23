@Entry
@Component
struct Calculator {
  @State expression: string = ""
  @State result: string = ""

  calculate() {
    try {
      const res = eval(this.expression.replace(/×/g, '*').replace(/÷/g, '/'));
      this.result = res.toString();
    } catch {
      this.result = "Error";
    }
  }

  build() {
    Column() {
      Text(this.expression).fontSize(30).width('100%').textAlign(TextAlign.End)
      Text(this.result).fontSize(48).width('100%').textAlign(TextAlign.End)
      Row() { Button("C").onClick(() => { this.expression = ""; this.result = "" }); Button("÷").onClick(() => this.expression += "÷"); Button("×").onClick(() => this.expression += "×"); Button("←").onClick(() => this.expression = this.expression.slice(0, -1)) }
      Row() { Button("7").onClick(() => this.expression += "7"); Button("8").onClick(() => this.expression += "8"); Button("9").onClick(() => this.expression += "9"); Button("-").onClick(() => this.expression += "-") }
      Row() { Button("4").onClick(() => this.expression += "4"); Button("5").onClick(() => this.expression += "5"); Button("6").onClick(() => this.expression += "6"); Button("+").onClick(() => this.expression += "+") }
      Row() { Button("1").onClick(() => this.expression += "1"); Button("2").onClick(() => this.expression += "2"); Button("3").onClick(() => this.expression += "3"); Button("=").onClick(() => this.calculate()) }
      Row() { Button("0").onClick(() => this.expression += "0"); Button(".").onClick(() => this.expression += ".") }
    }
    .padding(10).backgroundColor('#F0F2F5')
  }
}