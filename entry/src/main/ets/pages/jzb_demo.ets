import router from '@ohos.router'
import { Bill_AddPage } from './jzb_add'
import { UseForItem, BillItem, BillType } from './jzb_data'

PersistentStorage.persistProp('bills', [])

@Entry
@Component
struct Billd_IndexPage {
  @StorageLink('bills') bills: Array<BillItem> = []
  nps: NavPathStack = new NavPathStack()
  @State pay: number = 0
  @State income: number = 0
  @State surplus: number = 0

  aboutToAppear(): void {
    // this.bills.reverse()
    this.computeData()
  }

  getReverseBills(){
    let rbills: BillItem[] = [...this.bills]
    return rbills.reverse()
  }

  build() {
    Navigation(this.nps){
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
                billNum: this.pay.toString()
              })
              BillInfo({
                billName: '收入',
                billNum: this.income.toString()
              })
              BillInfo({
                billName: '结余',
                billNum: this.surplus.toString()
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
            ForEach(this.getReverseBills(), (it: BillItem, i)=>{
              ListItem() {
                DailyBillSection({it: it})
              }
              .swipeAction({
                end: this.delSection(it.id)
              })
            })
          }
          .width('100%')
          .layoutWeight(1)
          .scrollBar(BarState.Off)
        }
        .padding(10)
        .width('100%')
        .height('100%')

        // 添加按钮
        AddButton().onClick(()=>{
          console.log('go add page')
          this.nps.pushPath({name: 'Bill_AddPage'})
        })
          .offset({x: -20, y: -20})
      }
      .height('100%')
      .backgroundColor('#f6f6f6')
    }
    .navDestination(this.navMap)
    .backgroundColor('#f6f6f6')
    .hideToolBar(true)
  }

  computeData() {
    let datas = this.bills
    let pay: number = 0
    let income: number = 0
    for (let i = 0; i < datas.length; i++) {
      let it = datas[i]
      if(it.type == BillType.Pay) {
        pay += it.money
      } else if (it.type == BillType.InCome) {
        income += it.money
      } else {
        console.log('[computeData] 账单类型不存在')
      }
    }
    this.pay = pay
    this.income = income
    this.surplus = income - pay
  }

  @Builder navMap(name: string) {
    if (name == 'Bill_AddPage') {
      Bill_AddPage({npalkjdlfjaldsjflajs: this.nps, computeDatas: ()=>{this.computeData()}})
    }
  }

  // 删除标签
  @Builder
  delSection(id: number) {
    Image($r('app.media.ic_public_delete_filled'))
      .fillColor('#ec6073')
      .width(30)
      .margin(5)
      .onClick(()=>{
        this.bills.splice(this.bills.findIndex((v:BillItem)=>{
          return v.id == id
        }), 1)
        this.computeData()
      })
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
  @Prop it: BillItem
  build() {
    // 分割线
    Row({ space: 10 }) {
      Image(this.it.useFor.icon)
        .width(20)
      Text(this.it.useFor.name)
      Blank()
      Text(this.it.money.toString())// .fontColor(this.billItem.money! > 0 ? Color.Black : '#ff8c7b')
        .fontColor(this.it.type == BillType.Pay ? '#ff8c7b' : Color.Black)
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
      // .translate({ x: -20, y: -20 })
      // .offset({x: -20, y: -20})
      .backgroundColor('#f6f6f6')
      // .backgroundColor(Color.Red)
  }
}