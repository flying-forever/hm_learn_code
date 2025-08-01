import { router } from '@kit.ArkUI';

@Entry
@Component
struct Route_a {
  @State message: string = 'Route_a';

  build() {
    Column(){
      Text(this.message)
      Text('<返回').onClick(()=>{
        router.back()
      })
    }
  }
}