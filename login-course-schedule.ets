import { router } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct TextInputExample {
  @State error: string = ''
  @State emailTmp: string = ''
  @State passwordTmp: string = ''
  readonly email: string = 'Shione'
  readonly password: string = 'Shione'

  build() {
    Column() {
      Text("课程表登录界面").fontSize(45).fontWeight(FontWeight.Bold)
      TextInput({ placeholder: '请输入用户名' })
        .width('95%').height(40).margin(20)
        .onChange(v => this.emailTmp = v)
      TextInput({ placeholder: '请输入密码', type: InputType.Password })
        .width('95%').height(40).margin(20)
        .onChange(v => this.passwordTmp = v)
      Button("登录")
        .fontSize(40).type(ButtonType.Capsule)
        .backgroundColor('#ffa0fb0d')
        .height('8%').width('40%')
        .onClick(() => {
          if (this.emailTmp === this.email && this.passwordTmp === this.password) {
            router.pushUrl({ url: 'pages/CourseTable' })
          } else {
            this.error = '用户名或密码错误'
          }
        })
      Text(this.error).fontSize(20).color(Color.Red)
    }
    .width('100%').height('100%')
  }
}