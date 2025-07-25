// todo async与异步问题。
// todo async单独async里面写循环耗时操作，它并不会给主函数让步，没有阻塞就会执行完自己。像request的请求操作一样。

import { http } from '@kit.NetworkKit';

@Entry
@Component
struct T0_8_async {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    this.f2()

  }

  async f2(){
    // this.f()
    http.createHttp().request('xxx').then(()=>{

    })

    this.f().then(()=>{
      console.log('this.f() end...')
    })
    console.log('f2 end...')
  }

  async f() {
    for(let j=0; j<10; j++){
      for(let i=0; i<12345678; i++){
        i = i
      }
      console.log('hello', `${j}`)
    }
  }

  build() {
    Text(this.message)
  }
}