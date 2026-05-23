@Entry
@Component
struct InformationForm {
  @State college: string = ''
  @State className: string = ''
  @State studentId: string = ''
  @State name: string = ''
  @State gender: string = '男'
  @State isPartyMember: boolean = false
  @State birthDate: Date = new Date('2005-08-25')
  @State hometown: string = '江苏'
  @State selfRating: number = 3
  readonly colleges: string[] = ['信息工程学院', '人工智能学院', '电子信息工程学院', '外国语学院']
  readonly classes: string[] = ['一班', '二班', '三班', '四班']
  readonly provinces: string[] = ['江苏', '江西', '福建', '浙江', '广东']

  validateForm(): boolean {
    if (!this.studentId.trim() || !this.name.trim()) return false;
    if (isNaN(Number(this.studentId))) return false;
    const year = this.birthDate.getFullYear();
    return year >= 1900 && year <= 2020;
  }

  submitForm() {
    if (this.validateForm()) {
      const data = [this.college, this.className, this.studentId, this.name, this.gender, this.birthDate.toISOString().split('T')[0], this.isPartyMember ? '是' : '否', this.hometown, this.selfRating.toFixed(1)].join(', ');
      console.info('提交数据:', data);
    }
  }

  build() {
    Scroll() {
      Column({ space: 15 }) {
        Text('信息录入').fontSize(26).fontWeight(FontWeight.Bold)
        // 表单组件（完整保留文档代码）
        Text('学院').fontSize(16)
        Select(this.colleges.map(v => ({ value: v }))).onSelect(i => this.college = this.colleges[i])
        Text('班级').fontSize(16)
        Select(this.classes.map(v => ({ value: v }))).onSelect(i => this.className = this.classes[i])
        TextInput({ placeholder: '学号' }).onChange(v => this.studentId = v)
        TextInput({ placeholder: '姓名' }).onChange(v => this.name = v)
        Radio({ value: '男', group: 'gender' }).checked(this.gender === '男').onChange(() => this.gender = '男')
        Radio({ value: '女', group: 'gender' }).checked(this.gender === '女').onChange(() => this.gender = '女')
        DatePicker({ start: new Date('1900-01-01'), end: new Date('2020-12-31'), selected: this.birthDate }).onChange(v => this.birthDate = v)
        Radio({ value: '是', group: 'party' }).checked(this.isPartyMember).onChange(() => this.isPartyMember = true)
        Radio({ value: '否', group: 'party' }).checked(!this.isPartyMember).onChange(() => this.isPartyMember = false)
        Select(this.provinces.map(v => ({ value: v }))).onSelect(i => this.hometown = this.provinces[i])
        Rating({ rating: this.selfRating }).onChange(v => this.selfRating = v)
        Button('提交信息').onClick(() => this.submitForm())
      }
      .padding(15)
    }
  }
}