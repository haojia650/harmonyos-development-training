import promptAction from '@ohos.promptAction';

@Entry
@Component
struct SmartHome {
  @State temperature: number = 25.8
  @State humidity: number = 30.5
  @State lightIntensity: number = 25.5
  @State smokeDensity: number = 38.2
  @State currentTime: string = new Date().toLocaleTimeString()
  @State light1: boolean = false
  @State light2: boolean = false

  build() {
    Column() {
      Text('智能家居').fontSize(24).fontWeight(FontWeight.Bold)
      Swiper() { Image('').width('100%').height(150); Image('').width('100%').height(150); Image('').width('100%').height(150) }.height(150)
      List() {
        ListItem() { Row() { Text('温度'); Text(`${this.temperature}℃`); Text(this.currentTime) } }
        ListItem() { Row() { Text('湿度'); Text(`${this.humidity}%`); Text(this.currentTime) } }
        ListItem() { Row() { Text('光照'); Text(`${this.lightIntensity}`); Text(this.currentTime) } }
        ListItem() { Row() { Text('烟雾'); Text(`${this.smokeDensity}`); Text(this.currentTime) } }
      }
      Grid({ columnsTemplate: '1fr 1fr' }) {
        GridItem() { Button(this.light1 ? '电灯一关' : '电灯一开').onClick(() => { this.light1 = !this.light1; promptAction.showToast({ message: this.light1 ? '电灯一已开' : '电灯一已关' }) }) }
        GridItem() { Button(this.light2 ? '电灯二关' : '电灯二开').onClick(() => { this.light2 = !this.light2; promptAction.showToast({ message: this.light2 ? '电灯二已开' : '电灯二已关' }) }) }
      }
    }
    .width('100%').height('100%').padding(10)
  }
}