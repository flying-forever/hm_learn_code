console.log('in [bk_demo.ets]')

@Entry
@Component
struct Index_bk {
  @State isShow: boolean = false
  build(){
    Stack(){
      Column(){
        Text('贝壳找房').fontSize(32)
          .textAlign(TextAlign.Center)
      }.width('100%').height('100%').justifyContent(FlexAlign.Center)
      Column(){
        Row(){
          Image($r('app.media.ic_statusbar_gps')).width(20)
          Text('长沙')
          Image($r('app.media.ic_public_spinner')).width(16)
        }.backgroundColor(Color.Transparent)
        .margin({left: 20})
        .bindSheet($$this.isShow, this.modelBuild(), {showClose: false})
        .onClick(()=>{
          this.isShow = true
        })
      }.width('100%').height('100%').justifyContent(FlexAlign.Start).alignItems(HorizontalAlign.Start)
    }
  }

  @Builder modelBuild(){
    Column(){
      Text('模态框').fontSize(32)
        .textAlign(TextAlign.Center)
    }.width('100%').height('100%').justifyContent(FlexAlign.Center)
  }
}

