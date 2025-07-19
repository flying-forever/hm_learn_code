
// class C {
//   x: number = 0
//   f(){
//     this.x += 1
//     console.log(this.x.toString())
//   }
// }
// let c = new C()
// c.f()
// c.f()

function  f(){
  let x: number = 0
  let g: ()=>number = ()=>{
    x += 1;
    console.log(x.toString())
    return x;
  }
  return g
}
let z = f()
console.log(z().toString())
console.log(z().toString())
console.log(z().toString())



@Entry
@Component
struct WrapBuilderPage {

  @State x: number = 1

  build() {
    Column({space: 5}){
      A()
      Divider()
      Button('change name')
        .onClick(()=>{
        })
    }
  }
}

@Component
struct A {
  @Prop x: number
  build() {
    Text('hello' + this.x.toString())
  }
}
