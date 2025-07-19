import { router } from '@kit.ArkUI';
import { A } from './pb';


@Entry
@Component
struct Pa {

  aboutToAppear(): void {
    console.log('hello abouttoappear')
  }

  aboutToDisappear(): void {
    console.log('hello aboutToDisappear')
  }

  onPageShow(): void {
    console.log('hello onPageShow')
    let r = router.getParams() as A
    console.log(`param:${JSON.stringify(r)}`)
  }

  onPageHide(): void {
    console.log('hello onPageHide')
  }

  build() {
    Column(){
      Text('hello').onClick(()=>{
        router.pushUrl({url: '/pages/2router/pb'.slice(1)})
      })
    }
  }
}