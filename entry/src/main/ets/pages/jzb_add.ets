@Entry
@Component
struct Bill_AddPage {
  build() {
    Navigation() {
      Column() {
        // 切换订单类型
        this.switchBillTypeBuilder()

        // 输入框区域
        Stack({ alignContent: Alignment.End }) {
          Row() {
            // 输入框
            TextInput({ placeholder: '0.00', text: '' })
              .layoutWeight(1)
              .textAlign(TextAlign.End)
              .backgroundColor(Color.Transparent)
              .fontColor(Color.Gray)
              .type(InputType.NUMBER_DECIMAL)// 只能输入数值
              .fontSize(20)
              .placeholderFont({ size: 20 })
              .placeholderColor('#d9d9d9')
              .padding({ right: 20 })
          }
          .width('100%')

          Text('¥')
            .fontSize(25)
        }
        .backgroundColor(Color.White)
        .width('80%')
        .margin(20)
        .borderRadius(10)
        .border({ width: 1, color: Color.Gray })
        .padding({ left: 10, right: 10 })

        // 订单
        Column({ space: 10 }) {
          Column({ space: 20 }) {
            Text('餐饮')
              .alignSelf(ItemAlign.Start)
              .fontColor(Color.Gray)
              .fontSize(14)
            Row({ space: 10 }) {
              IconCom()
                .borderRadius(5)// 选中的高亮样式
                .border({ width: 1, color: '#5b8161' })
                .backgroundColor('#dcf1e4')
              IconCom()
                .borderRadius(5)// 默认的样式
                .border({ width: 1, color: Color.Transparent })
                .backgroundColor(Color.Transparent)
            }
            .alignSelf(ItemAlign.Start)
          }
          .width('100%')

        }
        .padding(15)
        .width('100%')
        .borderRadius(25)
        .height(500)
        .backgroundColor(Color.White)

        Blank()
        Button('保 存')
          .width('80%')
          .type(ButtonType.Capsule)
          .backgroundColor(Color.Transparent)
          .fontColor('#5b8161')
          .border({ width: 1, color: '#5b8161' })
          .margin(10)

      }
      .height('100%')

    }
    .mode(NavigationMode.Stack)
    .title('记一笔')
    .titleMode(NavigationTitleMode.Mini)
    .backButtonIcon($r('app.media.ic_public_arrow_left'))
    .backgroundColor('#d7f1e2')
  }

  @Builder
  switchBillTypeBuilder() {
    // 切换订单类型
    Row({ space: 15 }) {
      // 选中时 文本白色，背景黑色
      Text('支出')
        .tabTextExtend()
        .backgroundColor(Color.Black)
        .fontColor(Color.White)


      Text('收入')
        .tabTextExtend()
        .backgroundColor(Color.White)
        .fontColor(Color.Black)

    }
  }
}

@Extend(Text)
function tabTextExtend() {
  .borderRadius(15)
  .width(50)
  .height(30)
  .textAlign(TextAlign.Center)
  .fontSize(14)
}

@Component
struct IconCom {
  build() {
    Column({ space: 5 }) {
      Image($r('app.media.taxi'))
        .width(20)
      Text('出行')
        .fontSize(12)
        .width(48)
        .textAlign(TextAlign.Center)
    }
    .padding(5)
  }
}