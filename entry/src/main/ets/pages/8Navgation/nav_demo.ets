import { JSON } from "@kit.ArkTS"

export interface IP {
  text: string
}

@Entry @Component struct Nav_demo {
  ns: NavPathStack = new NavPathStack()

  build(){
    Column(){
      Text('Nav Demo')
      Navigation(this.ns){
        Button('点击跳转').onClick(()=>{
          // this.ns.pushPath({name: 'nav1', param: 'hello'}, true)
          this.ns.pushPathByName("nav1", null, (r: PopInfo)=>{
            console.log(`Nav导航页收到参数：${JSON.stringify(r.result)}`)
          },false);
        })
        Button('不同URL跳相同页面').onClick(()=>{
          // this.ns.pushPath({name: 'nav1', param: 'hello'}, true)
          this.ns.pushPathByName("nav1_copy", null, (r: PopInfo)=>{
            console.log(`Nav导航页收到参数：${JSON.stringify(r.result)}`)
          },false);
        })
      }
    }
  }
}
