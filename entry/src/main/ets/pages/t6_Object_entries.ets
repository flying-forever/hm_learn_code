// class B{
//   x: number = 1
// }

class A{
  x: number = 0
  y: string = '2'
  z: boolean = false
  // z: B = new B()
  constructor(x: number=1, y: string='3', z: boolean=false) {
    this.x = x
    this.y = y
  }
}
let x: object = new A() as object  // 丢失类型，且程序员也不知道类型

const m = (Object.entries(x) as [string, object][])
// let b: A = new A()
let list: string[] = []
for(let it of m) {
  // b.x = parseInt(it[1].toString())
  list.push(it[1].toString())
}
// console.log(b.x + ' ' + b.y)
console.log(list.toString())

// b = x as A

// m.forEach((value)=>{
//   console.log(value[0].toString(), value[1].toString())
// })


@Entry
@Component
struct Temp {
  build(){

  }
}