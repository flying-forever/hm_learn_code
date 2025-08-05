import { router } from '@kit.ArkUI';
// import { RouteControl } from 'hsp_library'
// import { RouteControl } from 'har_library';

// import("har_library/src/main/ets/components/MainPage")
// import("har_library/src/main/ets/RouteControl")

@Entry
@Component
struct Pageb_har {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('Entry的页面b').onClick(()=>{
        router.pushNamedRoute({name: 'lc'})
      })
      Text('control to har2').onClick(()=>{
        // RouteControl.pushHar2()
      })
    }
  }
}
