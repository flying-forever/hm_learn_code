// ok
console.log('in [bk_demo.ets]')

interface GroupData {
  head: string
  cities: string[]
}

@Entry
@Component
struct BKIndex {
  @State isShow: boolean = false
  @State inIndex: number = 0
  sc: Scroller = new Scroller()

  goups: GroupData[] = [
    {head:'A', cities:['安阳', '安庆']},
    {head:'B', cities:['宝鸡', '包头', '保定', '北海', '北京', '巴中']},
    {head:'C', cities:['长春', '成都', '赤峰', '常德', '长治', '常州']},
    {head:'D', cities:['大理', '丹阳', '达州', '丹东', '德州', '东莞', '大连']},
    {head:'E', cities:['大理', '丹阳', '达州', '丹东', '德州', '东莞', '大连']},
    {head:'F', cities:['大理', '丹阳', '达州', '丹东', '德州', '东莞', '大连']},
    {head:'G', cities:['大理', '丹阳', '达州', '丹东', '德州', '东莞', '大连']},
  ]

  build(){
    Stack(){
      // 1 占位主页
      Column(){
        Text('贝壳找房').fontSize(32)
          .textAlign(TextAlign.Center)
      }.width('100%').height('100%').justifyContent(FlexAlign.Center).onClick(()=>{
        this.isShow = false
      })
      // 2 入口按钮
      Column(){
        Row(){
          Image($r('app.media.ic_statusbar_gps')).width(20)
          Text('长沙')
          Image($r('app.media.ic_public_spinner')).width(16)
        }.backgroundColor(Color.Transparent)
        .margin({left: 20})
        .bindContentCover(this.isShow, this.modelBuild())
        // .bindSheet(this.isShow, )
        .onClick(()=>{
          this.isShow = true
        })
      }.width('100%').height('100%').justifyContent(FlexAlign.Start).alignItems(HorizontalAlign.Start)
    }
  }

  @Builder modelBuild(){
    Stack(){
      this.ListContent()
      AlphabetIndexer({arrayValue: ['A', 'B', 'C', 'D', 'E', 'F', 'G'], selected: $$this.inIndex})
        .usingPopup(true)
        .popupColor(Color.Black)
        .onSelect((i: number)=>{
          this.sc.scrollToIndex(this.inIndex)
        })
    }.alignContent(Alignment.End)
    .backgroundColor(Color.White)
    .margin({top:40})
  }

  @Builder ListContent(){
    Column(){
      // 1 搜索栏
      Row(){
        Image($r('app.media.ic_public_cancel')).height(26).onClick(()=>{
          this.isShow = false
        })
        Row({space:10}){
          Image($r('app.media.ic_public_search')).height(20)
          Text('请输入城市名称').fontWeight(600).fontColor(Color.Grey).fontSize(18)
        }.height(55).border({width: 1, color: Color.Grey}).borderRadius(8)
        .margin({left:20})
        .padding({left: 15})
        .layoutWeight(1)
      }.width('90%')
       .margin({bottom: 30})

      Column(){
        // 滑动城市列表
        List({scroller: this.sc}){
          // 定位栏
          ListItem(){
            Column(){
              Row(){
                Text('开启定位，为你推荐最合适的房源').fontSize(14).fontWeight(600).letterSpacing(-1)
                Row({space: 3}){
                  Image($r('app.media.ic_statusbar_gps')).height(20).fillColor(Color.Blue)
                  Text('开启定位').fontWeight(600).fontColor(Color.Blue)
                }
              }.width('90%').justifyContent(FlexAlign.SpaceBetween).margin({bottom:15})
            }.alignItems(HorizontalAlign.Center).width('100%')
          }
          // 城市组
          ForEach(this.goups, (g: GroupData, i)=>{
            ListItemGroup({header: this.ListHeadBuild(g.head)}){
              ForEach(g.cities, (city: string, i)=>{
                ListItem(){
                  Text(city).fontSize(18).fontWeight(600).margin({left: 30})
                }.height(50)
              })
            }.divider({strokeWidth: 1, color: 'rgb(240, 240, 240)'})
          })
        }.divider({strokeWidth: 1, color: 'rgb(240, 240, 240)'}).sticky(StickyStyle.Header)
        .onScrollIndex((i: number)=>{
          this.inIndex = i
          console.log('滚动到了：' + this.inIndex.toString())
        })
        Column().height(60)
      }
    }.width('100%').height('100%')
  }

  @Builder ListHeadBuild(head: string){
    Column(){
      Text(head).fontSize(16).fontColor(Color.Grey).fontWeight(600).margin({left: 30})
    }.height(35).width('100%').backgroundColor('rgb(240, 240, 240)')
     .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Start)
  }
}

