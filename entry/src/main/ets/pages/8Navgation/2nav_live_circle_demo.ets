import { JSON } from "@kit.ArkTS"

export function clog(t: string, ...ts: string[]){
  console.log(t, ...ts)
}

export interface IP {
  text: string
}

@Entry @Component struct Nav_live {
  ns: NavPathStack = new NavPathStack()

  build(){
    Column(){
      Text('Nav Demo')
      Navigation(this.ns){
        Button('点击跳转').onClick(()=>{
          // this.ns.pushPath({name: 'nav1', param: 'hello'}, true)
          this.ns.pushPathByName("nav2", null, (r: PopInfo)=>{
            console.log(`Nav导航页收到参数：${JSON.stringify(r.result)}`)
          },false);
        })
      }
    }
  }

  aboutToAppear(): void {
    clog('aboutToAppear')
  }

  onPageShow(): void {
    clog('onPageShow')
  }

  onPageHide(): void {
    clog('onPageHide')
  }

  aboutToDisappear(): void {
    clog('aboutToDisappear')
  }
}
