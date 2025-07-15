let a: string[] = ['a', 'b']
let b: string[] = a
console.log((a === b) + '')
let c: string[] = [...a]
console.log((a === c) + '')



@Entry
@Component
struct T1 {
  build(){
  }
}