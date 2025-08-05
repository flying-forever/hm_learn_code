

import lazy { MyHRouter } from 'hsp_library/src/main/ets/HRouter/HRouter'
import { router } from '@kit.ArkUI';

@Entry
@Component
struct Route_demo {
  @State message: string = 'Route_demo';

  aboutToAppear(): void {
    MyHRouter.registerRoute('a', ()=>{
      router.pushUrl({ url: '/pages_2/98global_router/route_a'.slice(1) })
    })
  }

  build() {
    Column(){
      Text(this.message)
      Text('跳到a').onClick(()=>{
        MyHRouter.pushUrl('a')
      })
    }
  }

}