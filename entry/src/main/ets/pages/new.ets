@Entry
@Component
struct SheetTransitionExample1 {
  // 1. 定义控制变量
  @State isShow: boolean = false

  // 2.自定义内容
  @Builder
  myBuilder() {
    Column(){
      Text('hello world')
    }.width(100).height(100)
  }

  build() {
    Scroll(){
      Column() {
        Text(`显示状态为:${this.isShow}`)
        Button(`显示半模态`)
        //  3.绑定半模态框
          .bindSheet($$this.isShow, this.myBuilder())
          .onClick(() => {
            // 4.控制显示
            this.isShow = true
          })
        List(){
          ForEach(Array.from({length: 30}), (item: number, index)=>{
            ListItem(){
              Text(index.toString())
            }.height(50)
          })
        }
        .onScrollIndex((index: number) => {
          console.log('index:', index)
        })
      }
    }
  }
}