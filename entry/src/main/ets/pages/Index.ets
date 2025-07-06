console.log('[in index.etx]')

@Entry
@Component
struct Index {
  @State pageIndex: number = 0
  build() {
    RelativeContainer(){
      Stack(){
        // 1 按钮
        Button(){
          Text('切换')
        }.width(60).height(30).zIndex(1)
        .onClick(()=>{
          console.log('click index btn...')
          this.pageIndex = (this.pageIndex + 1) % 2
        })
        // 2 主页面
        if(this.pageIndex == 0) {
          CardPage()
        } else {
          ExprimentPage()
        }
      }.height('100%').width('100%').backgroundColor(Color.White)
      .alignContent(Alignment.TopEnd)
    }
    .height('100%').width('100%').backgroundColor(Color.Orange)
  }
}

enum InPage {
  Index = 0,
  GetCard = 1,
  DuiHuanCard = 2,
  DuiHuanSuccess = 3,
  GetWanNengKa = 4,
  Praise = 5,
}

@Component
struct CardPage {
  // [随笔] 用于父子组件单项数据传递
  clickTap: () => void = MyBuilderFunction
  names: Array<string> = ["子鼠", "丑牛", "寅虎", "卯兔", "辰龙", "巳蛇"]
  // @State carBag: Array<number> = [0, 0, 0, 0, 0, 0]
  @State inpage: number = InPage.Index
  @State getCardIndex: number = 0
  @State scaleGetWanNengKa: number = 0.1
  BaoDiWanNengKa: number = 7
  @State a1: number = 0
  @State a2: number = 0
  @State a3: number = 0
  @State a4: number = 0
  @State a5: number = 0
  @State a6: number = 0
  @State a7: number = 0

  getAx(x: number){
    switch (x) {
      case 0:
        return this.a1
      case 1:
        return this.a2
      case 2:
        return this.a3
      case 3:
        return this.a4
      case 4:
        return this.a5
      case 5:
        return this.a6
      case 6:
        return this.a7
      default:
        return -1
    }
  }

  setAx(x: number, v: number){
    switch (x) {
      case 0:
        this.a1 = v
        break
      case 1:
        this.a2 = v
        break
      case 2:
        this.a3 = v
        break
      case 3:
        this.a4 = v
        break
      case 4:
        this.a5 = v
        break
      case 5:
        this.a6 = v
        break
      case 6:
        this.a7 = v
        break
      default:
        return
    }
  }

  wantPraise(){
    // 应在抽卡和兑换卡片两个节点调用检测
    let praise: boolean = true
    for (let i = 0; i < 6; i++) {
      if (this.getAx(i) <=0) {
        praise = false
      }
    }
    // 消耗卡片兑换奖品
    console.log('消耗卡片兑换奖品')
    if (praise == true) {
      for (let i = 0; i < 6; i++) {
        this.setAx(i, this.getAx(i) - 1)
      }
      this.inpage = InPage.Praise
    }
  }

  @Styles
  showFromSmall () {
    .scale({x:this.scaleGetWanNengKa, y:this.scaleGetWanNengKa})
    .animation({duration: 500})
    .onAppear(()=>{
      this.scaleGetWanNengKa = 1
    })
  }

  build(){
    Stack(){
      Column(){
        // 1 左上角万能卡
        Row(){
          Column(){
            WithJiaoBiao({num: this.a7}){
              WanNengKaSmall()
            }
          }.margin({left:20, top:20})
        }.width('100%').margin({bottom:30}).onClick(()=>{
          console.log('点击打开万能卡')
          this.scaleGetWanNengKa = 0.1  // 重置初始值
          this.inpage = InPage.GetWanNengKa
        })

        // 2 抽卡卡堆列表
        Column(){
          Row(){
            WithJiaoBiao({num: this.a1}){ PuTongKa('子鼠') }
            ForEach(this.names.slice(1, 3),(item:string, index:number)=>{
              WithJiaoBiao({num: this.getAx(index + 1)}){ PuTongKa(item) }
            })
          }.width('85%').justifyContent(FlexAlign.SpaceBetween).margin({bottom:30})
          Row(){
            ForEach(this.names.slice(3, 6),(item:string, index:number)=>{
              WithJiaoBiao({num: this.getAx(index + 3)}){ PuTongKa(item) }
            })
          }.width('85%').justifyContent(FlexAlign.SpaceBetween)
        }.width('100%').margin({bottom:60})

        // 3 抽卡按钮
        Button(){
          Center(){
            Text('立即抽卡').fontSize(16).fontColor(Color.White)
          }
        }.width(200).height(40).backgroundColor(Color.Red).borderRadius(30)
        .onClick(()=>{
          console.log('click 立即抽卡')
          this.inpage = InPage.GetCard

          let a: number = Math.floor(Math.random() * 13)
          a = Math.floor(a / 2)  // 抽到万能卡的概率是普通卡的一半
          // 万能卡保底: 连续抽不到的时候
          this.BaoDiWanNengKa--
          if (a == 6) {
            this.BaoDiWanNengKa = 7
          }
          if (this.BaoDiWanNengKa == 0){
            a = 6
            this.BaoDiWanNengKa = 7
          }
          this.getCardIndex = a
          this.setAx(a, this.getAx(a) + 1)

          // 检查是否集齐卡片
          this.wantPraise()

          // 控制台打印卡包
          let list:string = ''
          for(let i=0;i<7;i++){
            list += (this.getAx(i).toString() + ' ')
          }
          console.log(list)
        })
      }.height('100%').width('100%').backgroundColor(Color.White)

      // ———————— 蒙版页面 ————————
      // 1 抽到卡片
      if (this.inpage == InPage.GetCard && this.getCardIndex <= 5) {
          GetCardPage({cardName: this.names[this.getCardIndex], receiveTap:()=>{
            this.inpage = InPage.Index
          }})
      }
      // 2 从左上角打开万能卡背包，有动画的版本
      else if (this.inpage == InPage.GetWanNengKa) {
        Stack(){
          if (this.a7 > 0) {
            Column(){
              GetWanNengPage({num: this.a7, receiveTap:()=>{
                this.inpage = InPage.Index
              }, useTap:()=>{
                this.inpage = InPage.DuiHuanCard
              }}).scale({x:this.scaleGetWanNengKa, y:this.scaleGetWanNengKa})
                .animation({duration: 500})
                .onAppear(()=>{
                  this.scaleGetWanNengKa = 1
                })
            }.showFromSmall()
          }
          else {
            Column(){
              NoWanNengPage({receiveTap: ()=>{
                this.inpage = InPage.Index
              }})
            }.showFromSmall()
          }
        }.width('100%').height('100%').backgroundColor(Color.Transparent)
         .alignContent(Alignment.TopStart)
      }
      // 3 抽到万能卡
      else if (this.inpage == InPage.GetCard && this.getCardIndex == 6) {
        GetWanNengPage({num: this.a7, receiveTap:()=>{
          this.inpage = InPage.Index
        }, useTap:()=>{
          this.inpage = InPage.DuiHuanCard
        }})
      }
      // 4 用万能卡兑换生肖卡
      else if (this.inpage == InPage.DuiHuanCard) {
        DuiHuanPage({num: this.a7, names: this.names, receiveTap:()=>{
          this.inpage = InPage.Index
        }, choiceTap:(cardIndex: number)=>{
          console.log('你兑换了' + cardIndex.toString())
          this.setAx(cardIndex, this.getAx(cardIndex) + 1)
          this.a7--
          this.inpage = InPage.DuiHuanSuccess
          this.wantPraise()
        }})
      }
      // 5 兑换成功提示
      else if (this.inpage == InPage.DuiHuanSuccess) {
        DuiHuanSuccessPage({receiveTap: ()=>{
          this.inpage = InPage.Index
        }})
      }
      // 6 成功获得奖品
      else if (this.inpage == InPage.Praise) {
        PraisePage({receiveTap: ()=>{
          this.inpage = InPage.Index
        }})
      }
    }
  }
}

@Component
struct GetCardPage {
  receiveTap: ()=>void = MyBuilderFunction
  @Prop cardName: string = '默认'
  @State cardScale: number = 0.1
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:30}){
        Text('获得生肖卡').fontSize(24).fontColor(Color.Yellow).fontWeight(600)
        // [随笔] scale发生在布局之后，会挤在一起。硬编码套了一个两倍大小的盒子。
        Column(){
          Column(){PuTongKa(this.cardName)}.scale({x:this.cardScale, y:this.cardScale}).animation({duration: 500})
          .onAppear(()=>{
            this.cardScale = 2
          })
        }.width(160).height(250).justifyContent(FlexAlign.Center)

        Button(){
          Text('开心收下').fontSize(16).fontColor(Color.White).fontWeight(500)
        }.width(200).height(50).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(2).borderColor(Color.Yellow)
        .onClick(()=>{
          console.log('click 开心收下')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct GetWanNengPage {
  num: number = -1
  receiveTap: ()=>void = MyBuilderFunction
  useTap: ()=>void = MyBuilderFunction
  cardName: string = '万能'
  @State cardScale: number = 0.1
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:20}){
        Column({space: 8}){
          Text('万能卡').fontSize(26).fontColor(Color.Yellow).fontWeight(600)
          Text('可兑换生效卡').fontSize(18).fontColor(Color.Yellow).fontWeight(300)
        }

        WithJiaoBiao({num: this.num, jscale: 1.5}){
          Column(){
            Column(){
              PuTongKa(this.cardName)
            }.scale({x:this.cardScale, y:this.cardScale}).animation({duration: 500})
            .onAppear(()=>{
              this.cardScale = 2.5
            })
          }.width(80 * 2.5).height(125 * 2.5).justifyContent(FlexAlign.Center)
        }

        Button(){
          Text('去使用').fontSize(16).fontColor(Color.White).fontWeight(500)
        }.width(200).height(50).backgroundColor(Color.Red)
        .borderRadius(30).borderWidth(2).borderColor(Color.Transparent)
        .onClick(()=>{
          console.log('click 去使用')
          this.useTap()
        })

        Button(){
          Text('X').fontSize(12).fontColor(Color.White).fontWeight(500)
        }.width(30).height(30).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(1).borderColor(Color.Grey)
        .onClick(()=>{
          console.log('click 收下万能卡')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct DuiHuanPage {
  num: number = -1
  receiveTap: ()=>void = MyBuilderFunction
  choiceTap: (cardIndex: number)=>void = ()=>{}
  names: Array<string> = []
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:30}){
        // 1 标题
        Column({space: 8}){
          Text('兑换生肖卡').fontSize(26).fontColor(Color.Yellow).fontWeight(600)
          Text('点击任意一张即可兑换卡片').fontSize(18).fontColor(Color.Yellow).fontWeight(300)
        }

        // 2 卡堆
        Column(){
          Row(){
            ForEach(this.names.slice(0, 3),(item:string, index:number)=>{
              Button(){PuTongKa(item)}.onClick(()=>{
                this.choiceTap(index)
              })
            })
          }.width('85%').justifyContent(FlexAlign.SpaceBetween).margin({bottom:30})
          Row(){
            ForEach(this.names.slice(3, 6),(item:string, index:number)=>{
              Button(){PuTongKa(item)}.onClick(()=>{
                this.choiceTap(index + 3)
              })
            })
          }.width('85%').justifyContent(FlexAlign.SpaceBetween)
        }.width('100%')

        Button(){
          Text('X').fontSize(12).fontColor(Color.White).fontWeight(500)
        }.width(30).height(30).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(1).borderColor(Color.Grey)
        .onClick(()=>{
          console.log('click 收下万能卡')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct DuiHuanSuccessPage {
  receiveTap: ()=>void = MyBuilderFunction
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:100}){
        // 1 标题
        Column({space: 8}){
          Text('恭喜兑换成功~！').fontSize(30).fontColor(Color.Yellow).fontWeight(600)
        }

        Button(){
          Text('X').fontSize(12).fontColor(Color.White).fontWeight(500)
        }.width(30).height(30).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(1).borderColor(Color.Grey)
        .onClick(()=>{
          console.log('click 兑换成功了，返回')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct NoWanNengPage {
  receiveTap: ()=>void = MyBuilderFunction
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:100}){
        // 1 标题
        Column({space: 8}){
          Text('还没有万能卡哦，快去抽卡叭~！').fontSize(30).fontColor(Color.Yellow).fontWeight(600)
        }.width('80%')

        Button(){
          Text('X').fontSize(12).fontColor(Color.White).fontWeight(500)
        }.width(30).height(30).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(1).borderColor(Color.Grey)
        .onClick(()=>{
          console.log('click 没有万能卡页，返回')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct PraisePage {
  receiveTap: ()=>void = MyBuilderFunction
  build(){
    Stack(){
      Column(){}.width('100%').height('100%').backgroundColor(Color.Black).opacity(0.8)
      Column({space:30}){
        Column({space: 8}){
          Text('恭喜获得手机一部').fontSize(26).fontColor(Color.Yellow).fontWeight(600)
          Text('你已集齐卡片').fontSize(14).fontColor(Color.Yellow).fontWeight(300)
        }

        Image($r('app.media.phone')).width('70%')

        Button(){
          Text('再来一次').fontSize(16).fontColor(Color.White).fontWeight(500)
        }.width(200).height(50).backgroundColor(Color.Transparent)
        .borderRadius(30).borderWidth(2).borderColor(Color.Yellow)
        .onClick(()=>{
          console.log('click 再来一次')
          this.receiveTap()
        })
      }
    }
  }
}

@Component
struct ExprimentPage {
  build(){
    // Center(){Text('Page Expriment').fontSize(32)}
    Column({space: 5}){
      PraisePage()
      DuiHuanSuccessPage()
      DuiHuanPage({names: ['1', '2', '3', '4', '5', '6']})
      GetWanNengPage()
      WanNengKaSmall()
      PuTongKa('第一张')
      JiaoBiao()
      Stack(){
        PuTongKa('子鼠')
        JiaoBiao().translate({x:'40%', y:'-40%'})
      }.alignContent(Alignment.TopEnd)
      WithJiaoBiao(){
        PuTongKa('丑牛')
      }
    }.width('100%').height('100%')
  }
}

// ———————————————————————————————> 其他小组件 <———————————————————————————————

@Component
struct WithJiaoBiao {
  jscale: number = 1
  @Prop num: number = 9
  @BuilderParam child: () => void = MyBuilderFunction
  build(){
    Stack(){
      this.child()
      JiaoBiao({num:this.num}).scale({x: this.jscale, y:this.jscale}).translate({x:'40%', y:'-40%'})
    }.alignContent(Alignment.TopEnd)
  }
}

@Component
struct JiaoBiao {
  @Prop num: number = 8
  build(){
    Column(){
      Text(this.num.toString()).fontColor(Color.White)
    }.width(30).height(30).borderRadius(30).backgroundColor(Color.Red)
    .justifyContent(FlexAlign.Center)
  }
}

// ———————————————————————————————> 代替图片素材的小组件 <———————————————————————————————
// - @Builder不能用"."链式调用。

function processName(name: string): Array<string>{
  let list: Array<string> = [];
  for(let i=0;i<name.length;i++){
    list.push(name[i]);
  }
  return list
}

@Builder function PuTongKa(name: string){
  Column(){
    ForEach(processName(name), (item:string, index:number)=>{
      Text(item).fontSize(32).fontColor(Color.Yellow)
    })
  }.width(80).height(125).border({width:2}).borderRadius(15).borderColor(Color.Red).backgroundColor(Color.Pink)
  .justifyContent(FlexAlign.Center)
}

@Builder function WanNengKaSmall(){
  Column(){
    Text('万能卡')
  }.height(50).width(50).border({width:2}).borderRadius(30).justifyContent(FlexAlign.Center)
}

// ———————————————————————————————> 功能容器 <———————————————————————————————

@Builder function MyBuilderFunction(): void {}

// 会占满父组件大小并居中其子组件
@Component
struct Center {
  // [随笔] 不太明白这个构建参数初始化要求。
  @BuilderParam child: () => void = MyBuilderFunction
  build(){
    Column() {
      Column() {
        // [随笔] 怎么让child也支持.position这样链式调用呢。
        this.child()
      }.position({ x: '50%', y: '50%' }).translate({ x: '-50%', y: '-50%' })
    }.width('100%').height('100%')
  }
}
