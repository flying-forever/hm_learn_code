// todo 异步不给同步让步

@Entry
@Component
struct async0 {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    this.f2()
  }

  f2() {
    this.f()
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