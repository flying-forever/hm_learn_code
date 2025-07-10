// 随笔：还有自动导包呀？
import { CircleShape } from '@kit.ArkUI'

interface PLItemData {
  name: string
  avatar: Resource
  content: string
  time: string
  ip: string
  good: number
  isGood: boolean
}
const PLItemDataDefault: PLItemData = {name: '周杰伦', avatar: $r('app.media.avatar1'), time: '11-30', ip: '海南', good: 98, isGood: false, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'}
const username: string = '我不是药神'

@Entry @Component struct ZHIndex {
  @State datas: PLItemData[] = [
    {name: '偏执狂-妄想家', avatar: $r('app.media.avatar2'), time: '11-30', ip: '海南', good: 34, isGood: false, content: '更何况还分到一个摩洛哥[惊喜]'},
    {name: 'William', avatar: $r('app.media.avatar3'), time: '11-30', ip: '北京', good: 58, isGood: false, content: '当年希腊可是把1: 0发挥到极致了'},
    {name: 'Ardy Garcia', avatar: $r('app.media.avatar4'), time: '11-30', ip: '海南', good: 10, isGood: false, content: '欧洲杯其实16队球队打正赛已经差不多[狗头]，24队打正赛意味着正赛阶段在小组赛一样有弱队。'},
    {name: '正宗好鱼头', avatar: $r('app.media.avatar5'), time: '11-30', ip: '海南', good: 1, isGood: false, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '渔家傲秋思', avatar: $r('app.media.avatar1'), time: '11-30', ip: '海南', good: 7, isGood: false, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '张三', avatar: $r('app.media.avatar2'), time: '11-30', ip: '海南', good: 2, isGood: false, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
    {name: '李四', avatar: $r('app.media.avatar3'), time: '11-30', ip: '海南', good: 1, isGood: false, content: '意大利面应该使用42好钢筋混凝土再加上量子力学缠绕最后通过不畏浮云遮望眼'},
  ]
  @State firstData: PLItemData = PLItemDataDefault
  build(){
    Column (){
      HeadTop()
      Divide({h: 1})

      Scroll(){
        Column(){
          PLItem({data: this.firstData, goodTap: ()=>{
            let isGood: boolean = this.firstData.isGood
            if (isGood) {
              this.firstData.good --
            } else {
              this.firstData.good ++
            }
            this.firstData.isGood = !(isGood)
          }})
          Divide()
          ReplyTitle({count: this.datas.length})
          ReplyList({datas: this.datas})
        }.justifyContent(FlexAlign.Start)
      }.width('100%').layoutWeight(1).backgroundColor(Color.Transparent)

      Release({datas: this.datas})
    }.width('100%').height('100%').backgroundColor(Color.Transparent)
  }
}
@Component struct HeadTop {
  build(){
    Row(){
      Stack() {
        Column(){
          Image($r('app.media.chevron_left')).width(12).height(12)
        }.width(30).height(30)
         .justifyContent(FlexAlign.Center)

        Column(){}.width(30).height(30)
          .clipShape(new CircleShape({width:30, height:30})).backgroundColor(Color.Black).opacity(0.05)
      }.margin({left: 15})

      Text('评论回复').position({x: '50%', y: '50%'}).translate({x: '-50%', y: '-50%'})
    }.width('100%').height(55).backgroundColor(Color.Transparent)
    .alignItems(VerticalAlign.Center)
  }
}
@Component struct PLItem {
  @Prop data: PLItemData = PLItemDataDefault
  goodTap: (name: string)=>void = ()=>{}

  build(){
    Row({space: 10}){
      Column(){
        Image(this.data.avatar).width(30).height(30).clipShape(new CircleShape({width:30, height:30}))
      }.width(30).margin({left: 10, top: 10})

      Column(){
        Text(this.data.name).fontWeight(600)
          .margin({bottom: 10, top: 5})
        Text(this.data.content).fontSize(14).lineHeight(20).fontColor('rgb(90, 90, 90)')
          .margin({bottom: 10})

        Row(){
          Text(this.data.time+'  IP属地 '+this.data.ip).fontSize(12).fontColor('rgb(200, 200, 200)').fontWeight(600)
          Row({space: 4}){
            Image($r('app.media.heart_fill')).width(12).fillColor(this.data.isGood ? Color.Red : 'rgb(180, 180, 180)')
            Text(this.data.good.toString()).fontSize(12)
          }
        }.width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .onClick(()=>{
          console.log('点赞')
          this.goodTap(this.data.name)
          console.log('点赞状态：' + this.data.isGood)
        })
      }.width('80%').alignItems(HorizontalAlign.Start).backgroundColor(Color.Transparent)

    }.width('100%').backgroundColor(Color.Transparent).alignItems(VerticalAlign.Top)
    .margin({bottom: 15, top: 5})
  }
}
@Component struct Divide {
  h: number = 5
  build(){
    Column().width('100%').height(this.h).backgroundColor('rgb(245, 245, 245)')
  }
}
@Component struct ReplyTitle {
  @Prop count: number
  // 随笔：左边距应该统一控制。
  build(){
    Column(){
      Text('回复'+this.count.toString()).fontWeight(700)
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
        PLItem({ data: item, goodTap: (name)=>{
          console.log('点赞 (in ReplyList)')

          // 赋值的方式刷新ui
          this.datas = this.datas.map((value: PLItemData, index: number, array: PLItemData[])=>{
            if (name == value.name){
              let x: PLItemData = value
              if (x.isGood) x.good --
              else x.good ++
              x.isGood = !(x.isGood)
              return x
            }
            return value;
          })
        } })
      },
      //   (item: PLItemData, index: number) => {
      //   return item.name + item.content
      // }
      )
    }.width('100%')
  }
}
@Component struct Release {
  @State input: string = ''
  @Link datas: PLItemData[]
  build(){
    Row({space: 10}){
      Column(){
        // 随笔：双向绑定就可以代替传入控制器了。
        TextInput({placeholder: '评论', text: $$this.input})
          .onChange(()=>{
            console.log('输入评论：'+this.input)
          })
      }.height(35).width('88%')
      .borderRadius(30).backgroundColor('rgb(245, 245, 245)')

      Text('发布').fontColor('#8FCBDA').fontWeight(600).fontSize(14)
        .onClick(()=>{
          if (this.input == '') {
            console.log('不能发布空评论~')
            return
          }
          let x: PLItemData = {name: username, time: '7-8', ip: '湖南', good: 0, isGood: false, content: this.input, avatar: $r('app.media.avatar5')}
          this.datas.unshift(x)
          console.log('发布评论：'+this.input)

          this.input = ''
        })
    }.height(40).backgroundColor(Color.Transparent)
    .margin({left:5, right:10})
  }
}
