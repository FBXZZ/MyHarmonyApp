@Entry                 // 入口：这是一个页面
@Component              // 组件：这是一个可复用的界面组件
struct Index {          // struct = 结构体，给这个组件起名叫 Index
  @State message: string = '你好';   // 状态变量：改了它，界面会自动刷新
  @State count: number = 0;          // 计数器：number 表示数字

  build() {                          // build = 描述界面长什么样
    Column({ space: 20 }) {          // Column = 竖着排，两个元素间隔 20
      Text(this.message)             // Text = 文本，显示 message 的内容
        .fontSize(50)                // fontSize = 字号
        .fontWeight(FontWeight.Bold) // fontWeight = 字体粗细，Bold = 加粗
        .onClick(() => {             // onClick = 点击时
          this.message = '欢迎';      // 把 message 改成「欢迎」
        })

      Text('点了 ' + this.count + ' 次')
        .fontSize(30)
        .onClick(() => {
          this.count++;              // count++ 就是自己加 1
        })
    }
    .justifyContent(FlexAlign.Center) // 内容在竖直方向居中
    .width('100%')
    .height('100%')
  }
}
