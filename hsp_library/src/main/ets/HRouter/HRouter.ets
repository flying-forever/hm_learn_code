import { JSON } from "@kit.ArkTS"
import { router } from "@kit.ArkUI"

let routeMap = new Map<string, ()=>void>()

// todo 全局的路由控制器
export class MyHRouter {
  static registerRoute(url: string, f: ()=>void){
    try{
      routeMap[url] = f
      console.log(`all:`, JSON.stringify(routeMap))
      // console.log(`routeMap keys`, JSON.stringify(routeMap.keys()))
    }catch (e) {
      console.log(`MyHRouter err:: ${e}`)
    }
  }
  static pushUrl(url: string){
    console.log(`MyHRouter:: go ${url}`)
    routeMap[url]()
  }
}

