import { router } from '@kit.ArkUI';
@Entry
@Component
struct Multiplication {
  @State message: string = ''

  multiplicationTable(): string {
    let result = '';
    for (let i = 1; i <= 9; i++) {
      for (let j = 1; j <= i; j++) {
        result += `${j}*${i}=${i*j} `;
      }
      result += '\n';
    }
    return result;
  }

  build() {
    Column() {
      Text(this.message).fontSize(16)
      Button("生成九九乘法表")
        .onClick(() => this.message = this.multiplicationTable())
      Button("Back").onClick(() => router.back())
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}