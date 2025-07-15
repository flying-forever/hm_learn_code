/*
  关于@Builder参数的一些用法。
 */
interface A {
  num: number
}
interface B {
  num: number
}


@Entry
@Component
struct  Index{
  @State a: A = {num: 1}
  @State b: B = {num: 2}
  build(){
    Column({space: 30}){
      Column({space: 10}){
        Text(`${this.a.num} ${this.b.num}`)
        this.Block({num: this.a.num})
        this.Block2({num: this.a.num}, {num: this.b.num})
      }.height(100).width(100).backgroundColor(Color.Green)
      .onClick(()=>{
        this.a.num += 1
        this.b.num += 1
      })

      Column(){
        this.Block3(this.a.num)
      }

      Column(){
        this.Block4(this.a)
      }

      Column(){
        this.BlockUpParam({num: this.a.num})
      }
      Scroll()
    }.animation({})
  }

  @Builder Block(a: A){
    Column(){
      Text(a.num.toString())
    }
  }
  @Builder Block2(a: A, b: B){
    // ：两个对象参数，也无法更新。
    Column(){
      Text(a.num.toString())
      Text(b.num.toString())
    }
  }

  @Builder Block3(a: number) {
    Column(){
      Text(a.toString())
    }.backgroundColor(Color.Pink)
    .onClick(()=>{
      a += 1
      console.log(a.toString())
    })
  }
  @Builder Block4(a: A) {
    Column(){
      Text(a.num.toString())
    }.backgroundColor(Color.Pink)
    .onClick(()=>{
      a = {num: 9}  // 和修改number变量是一个性质，只是没反应，不会报错
      console.log(`${a.num}`)
    })
  }

  @Builder BlockUpParam(a: A) {
    /*
       此处修改参数操作将会`报错`。
     */
    Column(){
      Text(a.num.toString())
    }.backgroundColor(Color.Pink)
    .onClick(()=>{
      a.num += 1
    })
  }
}