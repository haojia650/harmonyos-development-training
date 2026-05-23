@Entry
@Component
struct Index {
  @State message: string = ''

  calculateSum(): number {
    let sum = 0;
    for (let i = 1; i <= 100; i++) {
      sum += i;
    }
    return sum;
  }

  orderNum(): number[] {
    let nums = [3, 4, 7, 8, 1, 2, 5, 6, 9, 10];
    return nums.sort((a, b) => a - b);
  }

  build() {
    Column() {
      Text(this.message)
        .fontSize(30)
        .margin(20)

      Button("求和")
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .type(ButtonType.Capsule)
        .backgroundColor('#ff98fb0d')
        .height('8%')
        .width('40%')
        .onClick(() => {
          let sum = this.calculateSum();
          this.message = String(sum);
        })

      Button("排序")
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .type(ButtonType.Capsule)
        .backgroundColor('#ff7c0dfb')
        .height('8%')
        .width('40%')
        .margin({ top: 20 })
        .onClick(() => {
          let orderedNums = this.orderNum();
          this.message = String(orderedNums);
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}