/*
  洋葱圈
 */
function p(t: string){
  console.log(t)
}
function fa(f: ()=>void = ()=>{}, ...fs: Array<()=>void>){
  p('A1')  // build调用
  f()
  for(let it of fs) it()
  p('A2')  // ui更新
}
function fb(f: ()=>void = ()=>{}){
  p('B1')
  f()
  p('B2')
}
function fc(f: ()=>void = ()=>{}){
  p('C1')
  f()
  p('C2')
}

// fa(
//   ()=>{fb(
//     ()=>{fc()}
//   )},
//   ()=>{fb()}
// )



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
      // todo x属性变化，直接依赖x属性的、和依赖x本身的都会更新。
      Text(JSON.stringify(this.x))
      Divider()

      // todo @Prop是深拷贝，值传递，但是能触发ui更新
      // todo @Builder，“只有当传入一个参数且该参数直接传入对象字面量时，才会按引用传递，其他传递方式均为按值传递。”
      _builder(this.x)  // 不更新
      _builder((()=>{console.log('1 '+this.x.txt+this.x.num); return this.x})())  // 不触发

      _builder({txt: this.x.txt, num: this.x.num})  // 更新
      _builder((()=>{console.log('2 '+this.x.txt+this.x.num); return {txt: this.x.txt, num: this.x.num}})())
      Button('change num')
        .onClick(()=>{
          this.x.num += 1
        })
      Button('change x')
        .onClick(()=>{
          let y: A = {txt: this.x.txt + '啊', num: this.x.num + 1}
          this.x = y
        })

      Divider()
      _component({x: this.x, y: this.x})
    }
  }
}

@Builder function  _builder(x: A){
  Text(x.txt + x.num)
}

@Component struct _component {
  x: A = {txt: '你好', num: 0}
  @Prop y: A = {txt: '你好', num: 0}
  build(){
    Column(){
      Text('_component:' + JSON.stringify(this.x))
      Text('_component:' + JSON.stringify(this.y))
    }
  }
}
// todo 怎么表征出组件的刷新顺序呢？