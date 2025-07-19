class A{
  name:string = ''
  age: number = 0
}
let x: A = {name: '1', age: 2}
let y:A = {name: x.name, age: x.age}
y.age += 10
console.log('', x.age, ' ', y.age)

@Entry
@Component
struct ParentComponent {
  build() {

  }
}
