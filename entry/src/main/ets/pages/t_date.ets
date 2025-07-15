function f(){
  let date = new Date()
  let y = date.getFullYear()
  let m = date.getMonth() + 1
  let d = date.getDate()
  let h = date.getHours()
  let mi = date.getMinutes()
  let s = date.getSeconds()
  // console.log(': ', y, m, d, h, mi, s)

  let s_: string = s > 10 ? s+'' : '0'+ s
  let t = `${y}年${m}月${d}日-${h}:${mi}:${s_}`
  return t
}

console.log(f())

function wrapf(func: ()=>void){
  setInterval(()=>{
    func()
  }, 1000)
}

@Entry
@Component
struct A {
  @State t: string = ''
  build(){
    Column(){
      Text(this.t).fontSize(24)
    }.onAppear(()=>{
      // setInterval(()=>{
      //   this.t = f()
      // }, 1000)

      // 回调写法，被调用方做数据处理，调用方再加工
      wrapf(()=>{
        this.t = f()
      })
    })
    .width('100%').height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
