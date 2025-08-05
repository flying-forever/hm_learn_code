import { IP, clog } from './2nav_live_circle_demo'



@Component
struct Nav2 {
  ns: NavPathStack | undefined = undefined

  aboutToAppear(): void {
    console.log(':: at Nav2 aboutToAppear')
  }
  aboutToDisappear(): void {
    console.log(':: at Nav2 aboutToDisappear')
  }


  build() {
    Column() {
      NavDestination() {
        Column() {
          Text('Nav Child')
          // todo 获取返回参数方式：onPop回调
          Button('Back with param').onClick(() => {
            this.ns?.pop({
              text: '我一定会回来的！'
            } as IP, true)
          })
          Button('go nav1').onClick(()=>{
            this.ns?.pushPath({name: 'nav1'})
          })
        }
      }



      .onReady((r) => {
        this.ns = r.pathStack
        clog('onReady')
      }).onWillAppear(()=>{
        // clog('onWillAppear')
      }).onAppear(()=>{
        clog('onAppear')
      }).onWillShow(()=>{
        // clog('onWillShow')
      }).onShown(()=>{
        clog('onShown')
      }).onActive(()=>{
        clog('onActive')
      }).onWillHide(()=>{
        // clog('onWillHide')
      }).onInactive(()=>{
        clog('onInactive')
      }).onHidden(()=>{
        clog('onHidden')
      }).onWillDisappear(()=>{
        // clog('onWillDisappear')
      }).onDisAppear(()=>{
        clog('onDisAppear')
      })

    }
  }
}

@Builder
function nav2Builder() {
  Nav2()
}

