import { router } from '@kit.ArkUI';
@Entry
@Component
struct Page1 {
  build() {
    Column() {
      Text("子界面1")
        .fontSize(30)
      Button("Back")
        .onClick(() => router.back())
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}