import { router } from '@kit.ArkUI';
import { JSON } from '@kit.ArkTS';

@Entry
@Component
struct Dynamic_import_page {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text('我在Entry：动态导入demo')
      // todo 正常跳转
      Text('去HSP：命名路由').onClick(()=>{
        import('hsp_library').then((hsp)=>{
          router.pushNamedRoute({name: 'hspIndex'})
        })
      })

      // todo 错误100002，url错误或者不存在
      // todo [随笔] 为什么对于hsp，Navigation可以直接系统路由表跨包跳转，router却不行。
      Text('去HSP：系统路由表').onClick(()=>{
        import('hsp_library').then((hsp)=>{
          router.pushUrl({url: 'pages/Index_hsp'}, (err: Error)=>{
            console.log(`跳转err信息：${JSON.stringify(err)}`)
          })
        })
      })
    }
  }
}