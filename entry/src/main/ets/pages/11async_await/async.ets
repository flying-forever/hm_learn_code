// todo async与异步问题。
// todo async单独async里面写循环耗时操作，它并不会给主函数让步，没有阻塞就会执行完自己。像request的请求操作一样。


@Entry
@Component
struct T0_8_async {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    this.f2()
  }

  f2(){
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

    let x: string = await '你好，世界！'
    // await console.log('await')

    for(let j=0; j<10; j++){
      for(let i=0; i<12345678; i++){
        i = i
      }
      console.log('world', `${j}`)
    }
  }

  build() {
    Text(this.message)
  }
}