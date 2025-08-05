import { HMRouter, HMRouterMgr } from '@hadss/hmrouter';

@HMRouter({pageUrl: 'hm_home', lifecycle: 'lc1', interceptors: ['itc1']})
@Component
export struct hm_a {
  text: string = 'hm_home'
  build() {
    Column(){
      Text(this.text).fontSize(32)
      Text('跳').onClick(()=>{
        HMRouterMgr.pushAsync({pageUrl: 'hm_a', param: 'good morning'}, {onResult: (popInfo)=>{
          // todo info这是自己之前接收到参数，不是pop给别人的参数，pop的参数大概并不存放在此info,与push参数分开存放
          let x: Object = popInfo.info.param
          let y: Object = popInfo.result
          console.log(`拿pop参数：${x}, ${y}`)
        }})
      })
    }
  }
}
