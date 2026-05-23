import { router } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  build() {
    Column() {
      Text("你好")
        .fontSize(30)
        .margin(20)

      Row({ space: 20 }) {
        Button("子界面1")
          .onClick(() => {
            router.pushUrl({ url: 'pages/Page1' })
          })

        Button("子界面2")
          .onClick(() => {
            router.pushUrl({ url: 'pages/Page2' })
          })
      }
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}