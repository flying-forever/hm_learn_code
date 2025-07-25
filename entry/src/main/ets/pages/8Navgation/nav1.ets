import { IP } from './nav_demo'

@Component
struct Nav1 {
  ns: NavPathStack | undefined = undefined

  aboutToAppear(): void {
    console.log(':: at Nav1')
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
        }
      }.onReady((r) => {
        this.ns = r.pathStack
      })
    }
  }
}

@Builder
function nav1Builder() {
  Nav1()
}