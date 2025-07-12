import router from '@ohos.router'

@Entry
@Component
struct Billd_IndexPage {
  build() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      Column({ space: 10 }) {
        // 顶部区域
        Column({ space: 30 }) {
          Text('账单合计')
            .fontSize(25)
            .width('100%')

          Row() {
            BillInfo({
              billName: '支出',
              billNum: '-20.00'
            })
            BillInfo({
              billName: '收入',
              billNum: '100.00'
            })
            BillInfo({
              billName: '结余',
              billNum: '80.00'
            })

          }
        }
        .width('100%')
        .height(140)
        .backgroundImage($r('app.media.bill_title_bg'))
        .backgroundImageSize({ width: '100%', height: '100%' })
        .padding(20)

        // 账单区域
        List({ space: 10 }) {
          ListItem() {
            DailyBillSection()
          }
          .swipeAction({
            end: this.delSection()
          })

        }
        .width('100%')
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
      .padding(10)
      .width('100%')

      // 添加按钮
      AddButton().onClick(()=>{
        // router.pushUrl({url: })
      })
    }
    .height('100%')
    .backgroundColor('#f6f6f6')
  }

  // 删除标签
  @Builder
  delSection() {
    Image($r('app.media.ic_public_delete_filled'))
      .fillColor('#ec6073')
      .width(30)
      .margin(5)
  }
}

@Component
struct BillInfo {
  @Prop billName: string = ''
  @Prop billNum: string = ''

  build() {
    Column({ space: 10 }) {
      Text(this.billNum)
        .fontSize(20)
      Text(this.billName)
        .fontSize(12)
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Start)
  }
}

@Component
struct DailyBillSection {
  build() {
    // 分割线
    Row({ space: 10 }) {
      Image($r('app.media.food'))
        .width(20)
      Text('餐费')
      Blank()
      Text('-23')// .fontColor(this.billItem.money! > 0 ? Color.Black : '#ff8c7b')
        .fontColor('#ff8c7b')
      // 根据是否为支付调整颜色
      // 支付：#ff8c7b
      // 收入：Color.Black
    }
    .width('100%')
    .borderRadius(10)
    .padding(15)
    .backgroundColor(Color.White)

  }
}

@Component
struct AddButton {
  build() {
    Image($r('app.media.ic_public_add_filled'))
      .width(40)
      .fillColor('#8e939d')
      .padding(5)
      .borderRadius(20)
      .border({ width: 1, color: '#8e939d' })
      .translate({ x: -20, y: -20 })
      .backgroundColor('#f6f6f6')
  }
}