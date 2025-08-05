/*
* todo har包的首页
 */

import { router } from "@kit.ArkUI";
import { RouteControl } from '../RouteControl'

@Entry({routeName: 'lc'})
@Component
export struct MainPage {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('har包里面的页面').fontSize(32)
      Text('返回').onClick(()=>{
        router.back()
      })
      Text('to har2').onClick(()=>{
        RouteControl.pushHar2()
      })
      Text('to page of Entry').onClick(()=>{
        router.push({ url: '/pages/14har/pageb_har'.slice(1) })
      })
    }.height('100%')
  }
}
