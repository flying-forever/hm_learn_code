/*
* todo Navigation系统路由表的跨包跳转。
 */
import { JSON } from '@kit.ArkTS';
import { router } from '@kit.ArkUI';

@Entry({routeName: 'Navigation_in_Har'})
@Component
export struct Navigation_in_Har {
  @State message: string = 'Navigation_in_Har';
  ns: NavPathStack = new NavPathStack()

  aboutToAppear(): void {

  }

  build() {
    Navigation(this.ns){
      Column({space: 10}){
        Text(this.message)
        Text('nav 跳到har').onClick(()=>{
          // this.ns.pushPath({name: 'nav_har_1'})
          this.ns.pushDestination({name: 'nav_har_1'}).catch((e: Error)=>{
            console.log(`跳转错误：${JSON.stringify(e)}`)
          })
        })

        Text('route命名 跳到har').onClick(()=>{
          router.pushNamedRoute({name: 'lc'})
        })
      }
    }
  }
}