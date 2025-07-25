@Entry
@Component
struct Tabs_qian_tao {
  @State message: string = 'Hello World';
  pscroller = new TabsController()

  build() {
    Column(){
      Text(this.message)
      Tabs({controller: this.pscroller}){
        TabContent(){
          Tabs(){
            TabContent(){
              Text('c1')
            }.tabBar('c1')
            TabContent(){
              Text('c2')
            }.tabBar('c2')
          }.onAnimationStart((index: number, targetIndex: number, extraInfo: TabsAnimationEvent)=>{
            console.log(`滑动：${index}, ${targetIndex}, ${JSON.stringify(extraInfo)}`)
            if(index == 1 && extraInfo.currentOffset < -50) {
              this.pscroller.changeIndex(1)
            }
          })

        }.tabBar('p1')
        TabContent(){
          Text('p2')
        }.tabBar('p2')
      }
    }
  }
}