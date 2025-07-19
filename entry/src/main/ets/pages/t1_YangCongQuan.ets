/*
  洋葱圈
 */
function p(t: string){
  console.log(t)
}
function f1(f: ()=>void){
  p('A1')
  f()
  p('A2')
}
function f2(f: ()=>void){
  p('B1')
  f()
  p('B2')
}
function f3(f: ()=>void){
  p('C1')
  f()
  p('C2')
}
f1(()=>{f2(()=>{f3(()=>{})})})



/*
  给Builder传一个对象的两种方式
 */
interface WA {
  C: A
}

interface A{
  txt:string
  num:number
}

@Entry
@Component
struct WrapBuilderPage {

  @State x: A = {txt: '你好', num: 18}

  build() {
    Column({space: 5}){
      _builder(this.x)
      Divider()
      _builder({txt: this.x.txt, num: this.x.num})
      Button('change name')
        .onClick(()=>{
          this.x.num += 1
        })
    }
  }
}

@Builder function  _builder(x: A){
  Text(x.txt + x.num)
}

// todo 怎么表征出组件的刷新顺序呢？