/*
* todo Navigation系统路由表的跨包跳转。
 */
import { JSON } from '@kit.ArkTS';
import { router } from '@kit.ArkUI';

import('har_library')

@Entry
@Component
struct Nav_har_demo {
  @State message: string = 'Nav_har_demo';
  ns: NavPathStack = new NavPathStack()

  aboutToAppear(): void {

  }

  build() {
    Navigation(this.ns){
      Column({space: 10}){
        Text(this.message)
        // todo 2025-8-4 四个均正常跳转
        Text('nav 跳到har').onClick(()=>{
          // this.ns.pushPath({name: 'nav_har_1'})
          this.ns.pushDestination({name: 'nav_har_1'}).catch((e: Error)=>{
            console.log(`跳转错误：${JSON.stringify(e)}`)
          })
        })

        Text('nav 跳到hsp').onClick(()=>{
          this.ns.pushPath({name: 'nav_hsp_1'})
        })

        Text('route命名 跳到har MainPage').onClick(()=>{
          router.pushNamedRoute({name: 'lc'})
        })

        Text('route命名 跳到 Navigation_in_Har').onClick(()=>{
          router.pushNamedRoute({name: 'Navigation_in_Har'})
        })
      }
    }
  }
}