import { BillType, payBillCategoryList, inComBillCategoryList, UseForCategory, UseForItem, BillItem } from "./jzb_data"
import { promptAction, PromptAction } from "@kit.ArkUI"


@Component
export struct Bill_AddPage {
  // @BuilderParam world
  @State inBill: BillType = BillType.Pay
  @State datas: UseForCategory[] = payBillCategoryList
  @State selectId: number = 0
  @State selectItem: Partial<UseForItem> = {}
  @StorageLink('bills') bills: Array<BillItem> = []
  @State userInput: string = ''
  computeDatas: ()=>void = ()=>{}
  // @Prop nps: NavPathStack
  npalkjdlfjaldsjflajs: NavPathStack = new NavPathStack()  // @Prop会报错

  isPay(): boolean {
    return this.inBill == BillType.Pay
  }

  build() {
    NavDestination() {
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
              .onChange((v: string)=>{
                this.userInput = v
                console.log('输入费用：' + this.userInput)
              })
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
          ForEach(this.datas, (item: UseForCategory, i)=>{
            Column({ space: 20 }) {
              Text(item.title)
                .alignSelf(ItemAlign.Start)
                .fontColor(Color.Gray)
                .fontSize(14)
              Row({ space: 10 }) {
                ForEach(item.items, (item_: UseForItem, index)=>{
                  IconCom({it: item_, highLight: this.selectId == item_.id}).onClick(()=>{
                    this.selectId = item_.id
                    this.selectItem = item_
                  })
                })
              }
              .alignSelf(ItemAlign.Start)
            }
            .width('100%')
          })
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
          .onClick(()=>{
            // 1 检查
            let x = this.selectItem
            if (!x.id || !x.name || !x.icon) {
              console.log('没有选择项目')
              promptAction.openToast({message: '没有选择项目', duration: 1000})
              return
            } else if (this.userInput == '') {
              console.log('输入金额为空')
              promptAction.openToast({message: '输入金额为空', duration: 1000})
              return
            }

            // 2 添加
            let m: number = parseFloat(this.userInput)
            let y: UseForItem = {id: x.id!, name: x.name!, icon: x.icon!}
            let bill: BillItem = {
              id: this.bills.length,
              type: this.inBill,
              money: m,
              useFor: y
            }
            this.bills.push(bill)
            console.log(bill.money.toString())

            // 3 提示并返回
            promptAction.openToast({message: '添加成功', duration: 1000})
            this.computeDatas()
            this.npalkjdlfjaldsjflajs.pop()
          })

      }
      .height('100%')
    }
    .title('记一笔')
    .backgroundColor('#d7f1e2')
  }

  @Builder
  switchBillTypeBuilder() {
    // 切换订单类型
    Row({ space: 15 }) {
      // 选中时 文本白色，背景黑色
      Text('支出')
        .tabTextExtend()
        .backgroundColor(this.inBill == BillType.Pay ? Color.Black : Color.White)
        .fontColor(this.isPay() ? Color.White : Color.Black)
        .onClick(()=>{
          this.inBill = BillType.Pay
          this.datas = payBillCategoryList
        })


      Text('收入')
        .tabTextExtend()
        .backgroundColor(this.inBill == BillType.InCome ? Color.Black : Color.White)
        .fontColor(this.isPay() ? Color.Black : Color.White)
        .onClick(()=>{
          this.inBill = BillType.InCome
          this.datas = inComBillCategoryList
        })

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
  @Prop it: UseForItem
  @Prop highLight: boolean
  build() {
    Column(){
      Column({ space: 5 }) {
        Image(this.it.icon)
          .width(20)
        Text(this.it.name)
          .fontSize(12)
          .width(48)
          .textAlign(TextAlign.Center)
      }
      .padding(5)
    }
    .borderRadius(5)
    .border({width: 1, color: this.highLight ? '#5b8161' : Color.Transparent})
    .backgroundColor(this.highLight ? '#dcf1e4' : Color.Transparent)
  }
}