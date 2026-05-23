import { router } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  build() {
    Column() {
      Button("生成水仙花数")
        .onClick(() => router.pushUrl({ url: 'pages/Daffodil' }))
      Button("生成九九乘法表")
        .onClick(() => router.pushUrl({ url: 'pages/Multiplication' }))
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}