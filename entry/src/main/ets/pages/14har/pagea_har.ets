import { router } from '@kit.ArkUI';
// import { RouteControl } from 'hsp_library'
import lazy { RouteControl } from 'har_library';
// import {} from 'har_library'

// import("har_library/src/main/ets/components/MainPage")
// import("har_library/src/main/ets/RouteControl")

@Entry
@Component
struct Pagea_har {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('Entry的页面').onClick(()=>{
        router.pushNamedRoute({name: 'lc'})
      })
      Text('control to har2').onClick(()=>{
        RouteControl.pushHar2()
      })
      Text('control to hap page 2').onClick(()=>{
        router.push({ url: '/pages/14har/pageb_har'.slice(1) })
      })
    }
  }
}
