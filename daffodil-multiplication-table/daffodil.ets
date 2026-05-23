import { router } from '@kit.ArkUI';
@Entry
@Component
struct Daffodil {
  @State message: string = ''

  daffodilsNumber(): number[] {
    let result: number[] = [];
    for (let i = 100; i < 1000; i++) {
      let unitsDigit = i % 10;
      let tenthsDigit = Math.floor(i / 10) % 10;
      let hundredthsDigit = Math.floor(i / 100);
      if (i === unitsDigit ** 3 + tenthsDigit ** 3 + hundredthsDigit ** 3) {
        result.push(i);
      }
    }
    return result;
  }

  build() {
    Column() {
      Text(this.message).fontSize(20)
      Button("生成水仙花数")
        .onClick(() => this.message = this.daffodilsNumber().toString())
      Button("Back").onClick(() => router.back())
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}