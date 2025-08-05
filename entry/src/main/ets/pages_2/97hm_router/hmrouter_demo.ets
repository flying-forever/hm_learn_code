import { HMNavigation, HMRouterMgr } from '@hadss/hmrouter';

@Entry
@Component
export struct hmr_demo {
  @State message: string = 'HMRouter Demo';
  aboutToAppear(): void {

  }

  build() {
    Column(){
      HMNavigation({
        navigationId: 'hm1',
        options: {
          // todo ...
        },
        homePageUrl: 'hm_home',
      })
      // todo 配置了homePage，就不应该再尾随闭包了。否则在home还能继续返回到此页（如果没有配置modifier）。
      // {
      //   Column(){
      //     Text(this.message)
      //     Text('跳').onClick(()=>{
      //       HMRouterMgr.push({pageUrl: 'hm_a'})
      //     })
      //
      //     Text('??').onClick(()=>{
      //     })
      //   }
      // }
    }
  }
}