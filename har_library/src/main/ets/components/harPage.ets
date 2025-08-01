import { router } from "@kit.ArkUI";
import { RouteControl } from "../RouteControl";

@Entry({routeName: 'lc2'})
@Component
export struct MainPage {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('har第二个页面').fontSize(32)
      Text('返回').onClick(()=>{
        router.back()
      })
      Text('to har1').onClick(()=>{
        RouteControl.pushHar1()
      })
    }.height('100%')
  }
}
