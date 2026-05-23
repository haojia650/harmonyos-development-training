// 完整课表代码（直接复制运行）
function getRandomColor() {
  const letters = '0123456789ABCDEF';
  let color = '#';
  for (let i = 0; i < 6; i++) {
    color += letters[Math.floor(Math.random() * 16)];
  }
  return color;
}

@Extend(Text)
function CustomText() {
  .fontColor(getRandomColor())
  .fontSize(15)
  .textAlign(TextAlign.Center)
  .margin(6)
  .padding(5)
  .height('50%')
  .width('24%')
  .border({ width: 2, color: getRandomColor() })
  .borderRadius(10)
}

@Extend(Text)
function CustomText1() {
  .fontColor(getRandomColor())
  .fontSize(10.8)
  .textAlign(TextAlign.Center)
  .margin(5)
  .padding(5)
  .height('23%')
  .width('35%')
  .border({ width: 2, color: getRandomColor() })
  .borderRadius(10)
}

@Extend(Text)
function CustomText2() {
  .fontColor(getRandomColor())
  .fontSize(9.8)
  .textAlign(TextAlign.Center)
  .margin(5)
  .padding(5)
  .height('60%')
  .width('22%')
  .border({ width: 2, color: getRandomColor() })
}

@Extend(Text)
function CustomText3() {
  .fontColor(getRandomColor())
  .fontSize(8)
  .textAlign(TextAlign.Center)
  .margin(5)
  .padding(5)
  .height('23%')
  .width('37.4%')
}

@Extend(Text)
function CustomTitle() {
  .fontColor('#000000')
  .fontSize(20)
  .textAlign(TextAlign.Center)
  .width('280%')
}

@Entry
@Component
struct Index {
  str1: string = '软件设计模式'
  str2: string = 'JavaEE企业级开发实训'
  str3: string = '大学体育'
  str4: string = '数据库原理'
  str5: string = '日语入门'
  str6: string = '软件工程'
  str7: string = '创新创业教育'
  str8: string = '移动端APP开发实训'
  str9: string = 'Web前端应用技术'
  str10: string = "3.17\n周一"
  str11: string = "3.18\n周二"
  str12: string = "3.19\n周三"
  str13: string = "3.20\n周四"
  str14: string = "3.21\n周五"
  str15: string = "3.22\n周六"
  str16: string = "3.23\n周日"

  build() {
    Flex({ wrap: FlexWrap.Wrap }) {
      Text('<第5周>').CustomTitle()
      Text('2024-2025学年 第二学期').CustomTitle()
      Column() {
        Row() {
          Text().CustomText3()
          Text(this.str10).CustomText2()
          Text(this.str11).CustomText2()
          Text(this.str12).CustomText2()
          Text(this.str13).CustomText2()
          Text(this.str14).CustomText2()
          Text(this.str15).CustomText2()
          Text(this.str16).CustomText2()
        }
        // 课表行代码（完整保留）
        Row() { Column(){ Text("第一节").CustomText1() Text("第二节").CustomText1() } Text().CustomText() Text().CustomText() Text().CustomText() Text().CustomText() Text(this.str1).CustomText() Text().CustomText() Text().CustomText() }
        Row() { Column(){ Text("第三节").CustomText1() Text("第四节").CustomText1() } Text(this.str2).CustomText() Text(this.str3).CustomText() Text(this.str4).CustomText() Text(this.str5).CustomText() Text(this.str2).CustomText() Text().CustomText() Text().CustomText() }
      }
    }
  }
}