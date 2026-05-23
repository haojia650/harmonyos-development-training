import { CustomDialogController, TipsDialog } from '@kit.ArkUI';

@Entry
@Component
struct DefenseTimer {
  @State totalTime1: number = 300
  @State totalTime2: number = 300
  @State totalTime3: number = 300
  @State currentTime1: number = 0
  @State currentTime2: number = 0
  @State currentTime3: number = 0
  @State currentStage: number = 1
  @State isRunning: boolean = false
  @State studentName: string = "星奈汐音"
  private timer: number = 0

  dialogController: CustomDialogController = new CustomDialogController({
    builder: TipsDialog({ content: '时间已到！' }),
    autoCancel: true
  })

  formatTime(seconds: number): string {
    const m = Math.floor(seconds / 60).toString().padStart(2, '0');
    const s = (seconds % 60).toString().padStart(2, '0');
    return `${m}:${s}`;
  }

  toggleTimer() {
    this.isRunning ? clearInterval(this.timer) : (this.isRunning = true, this.timer = setInterval(() => {
      this.currentStage === 1 ? this.currentTime1++ : (this.currentStage === 2 ? this.currentTime2++ : this.currentTime3++);
      (this.currentTime1 >= this.totalTime1 || this.currentTime2 >= this.totalTime2 || this.currentTime3 >= this.totalTime3) && (clearInterval(this.timer), this.dialogController.open());
    }, 1000));
  }

  build() {
    Column() {
      Text(new Date().toLocaleDateString()).fontSize(20)
      Text(this.studentName).fontSize(24).fontWeight(FontWeight.Bold)
      Progress({ value: this.currentStage === 1 ? this.currentTime1/this.totalTime1*100 : (this.currentStage === 2 ? this.currentTime2/this.totalTime2*100 : this.currentTime3/this.totalTime3*100) })
      Text(`自述: ${this.formatTime(this.currentTime1)}/${this.formatTime(this.totalTime1)}`)
      Text(`演示: ${this.formatTime(this.currentTime2)}/${this.formatTime(this.totalTime2)}`)
      Text(`问答: ${this.formatTime(this.currentTime3)}/${this.formatTime(this.totalTime3)}`)
      Button(this.isRunning ? '暂停' : '开始').onClick(() => this.toggleTimer())
      Button('下一阶段').onClick(() => this.currentStage < 3 && this.currentStage++)
    }
    .width('100%').height('100%').alignItems(HorizontalAlign.Center)
  }
}