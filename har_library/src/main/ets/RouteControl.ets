import { router } from '@kit.ArkUI'

import("./components/MainPage")
import("./components/harPage")
export class RouteControl {
  static pushHar1(){
    router.pushNamedRoute({name: 'lc'})
  }
  static pushHar2(){
    router.pushNamedRoute({name: 'lc2'})
  }
  static pushEntry(url: string){
    router.pushUrl({url: url})
  }
}
