import { router } from '@kit.ArkUI';

export interface A {
  x: number
}

@Entry
@Component
struct Pb {
  a: A = {x: 1}

  aboutToAppear(): void {
    console.log('world abouttoappear')
  }

  aboutToDisappear(): void {
    console.log('world aboutToDisappear')
  }

  onPageShow(): void {
    console.log('world onPageShow')
  }

  onPageHide(): void {
    console.log('world onPageHide')
  }

  build() {
    Column(){
      Text('world').onClick(()=>{
        // todo back传params必须指明路由
        router.back({url: '/pages/2router/pa'.slice(1), params: {x:2}})
      })
      Column(){
        Column().width(300).height(300).backgroundColor(Color.Black)
      }.width(50).height(50)
    }
  }
}
