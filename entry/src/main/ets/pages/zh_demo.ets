// 随笔：还有自动导包呀？
import { CircleShape } from '@kit.ArkUI'

interface PLItemData {
  name: string
  content: string
  time: string
  ip: string
  good: number
}
const PLItemDataDefault: PLItemData = {name: '周杰伦', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'}
@Entry @Component struct ZHIndex {
  @State datas: PLItemData[] = [
    {name: '周杰伦', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '偏执狂-妄想家', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: 'William', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: 'Ardy Garcia', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '正宗好鱼头', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '渔家傲秋思', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '周杰伦', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '周杰伦', time: '11-30', ip: '海南', good: 98, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
  ]
  build(){
    Column (){
      HeadTop()

      Scroll(){
        Column(){
          PLItem()
          Divide()
          ReplyTitle()
          ReplyList({datas: this.datas})
        }.justifyContent(FlexAlign.Start)
      }.width('100%').layoutWeight(1).backgroundColor(Color.Transparent)

      Release()
    }.width('100%').height('100%').backgroundColor(Color.Transparent)
  }
}
@Component struct HeadTop {
  build(){
    Row(){
      Column(){
        Image($r('app.media.chevron_left')).width(14).height(14)
      }.width(25).height(25)
      .clipShape(new CircleShape({width:25, height:25})).backgroundColor(Color.Orange)
      .justifyContent(FlexAlign.Center)
      .margin({left: 15})

      Text('评论回复').position({x: '50%', y: '50%'}).translate({x: '-50%', y: '-50%'})
    }.width('100%').height(55).backgroundColor(Color.Transparent)
    .alignItems(VerticalAlign.Center)
  }
}
@Component struct PLItem {
  @Prop data: PLItemData = PLItemDataDefault
  @State isGood: boolean = false
  goodTap: (isGood: boolean, name: string)=>void = ()=>{}

  build(){
    Row({space: 10}){
      Column(){
        Image($r('app.media.phone')).width(30).height(30).clipShape(new CircleShape({width:30, height:30}))
          .margin({left: 10, top: 10})
      }.height('100%').justifyContent(FlexAlign.Start)

      Column(){
        Text(this.data.name).fontWeight(600)
          .margin({bottom:10})
        Text(this.data.content).fontSize(14)
          .margin({bottom: 6})

        Row(){
          Text(this.data.time+'  IP属地 '+this.data.ip).fontSize(12)
          Row({space: 4}){
            Image($r('app.media.heart_fill')).width(12).fillColor(this.isGood ? Color.Red : Color.Gray)
            Text(this.data.good.toString()).fontSize(14)
          }
        }.width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .onClick(()=>{
          console.log('点赞')
          this.goodTap(this.isGood, this.data.name)
          this.isGood = true  // 注意执行顺序
          console.log('点赞状态：' + this.isGood)
        })
      }.width('80%').alignItems(HorizontalAlign.Start)

    }.width('100%').height(115).backgroundColor(Color.Transparent)
  }
}
@Component struct Divide {
  build(){
    Column().width('100%').height(5).backgroundColor('rgb(245, 245, 245)')
  }
}
@Component struct ReplyTitle {
  // 随笔：左边距应该统一控制。
  build(){
    Column(){
      Text('回复999').fontWeight(700)
        .margin({left: 10})
    }.width('100%').height(40).backgroundColor(Color.White)
    .alignItems(HorizontalAlign.Start).justifyContent(FlexAlign.Center)
  }
}
@Component struct ReplyList {
  @Link datas: PLItemData[]
  build(){
    Column(){
      ForEach(this.datas, (item: PLItemData, index)=>{
        PLItem({ data: item, goodTap: (isGood, name)=>{
          console.log('点赞 (in ReplyList)')
          // 赋值的方式刷新ui
          this.datas = this.datas.map((value: PLItemData, index: number, array: PLItemData[])=>{
            if (name == value.name){
              let x: PLItemData = value
              if (isGood) x.good --
              else x.good ++
              return x
            }
            return value;
          })
        } })
      })
    }.width('100%')
  }
}
@Component struct Release {
  build(){
    Row({space: 10}){
      Column(){

      }.height(35).width('88%')
      .borderRadius(30).backgroundColor('rgb(245, 245, 245)')

      Text('发布').fontColor(Color.Blue).fontWeight(500).fontSize(14)
    }.height(40).backgroundColor(Color.Transparent)
    .margin({left:5, right:10})
  }
}
