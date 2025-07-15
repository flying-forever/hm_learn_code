let x: number = 6
let y: number = 3
// let xx: number = 1
let z: number = x && y
console.log(z.toString())
let x2: number = 1 << 3
console.log(`${x2}`)

interface Y {
  p: string
  q: number
}
interface Z {
  r: string
}

type X = Z | Y
type M = number | 'hello'

@Entry
@Component
struct A {
  build(){

  }
}
