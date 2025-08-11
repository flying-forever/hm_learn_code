import { HMRouter, HMRouterMgr } from '@hadss/hmrouter';

@HMRouter({pageUrl: 'hm_a', interceptors: ['itc1'], lifecycle: 'lc1'})
@Component
export struct hm_a {

  aboutToAppear(): void {
    console.log(`hm_a aboutToAppear`)
  }
  text: string = 'hm_a'
  build() {
    Column(){
      Text(this.text).fontSize(32)
      Text('pop').onClick(()=>{
        HMRouterMgr.pop({ pageUrl: 'hm_home', param: 'hello world'})
      })
    }
  }
}
0