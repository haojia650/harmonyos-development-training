import { router } from '@kit.ArkUI';
@Entry
@Component
struct Page2 {
  build() {
    Column() {
      Text("星奈汐音")
        .fontSize(30)
      Button("Back")
        .onClick(() => router.back())
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}