
// todo 基本类型即使包装成对象，也没有属性可以修改。 & 不会同步修改，应该还是传值吧。
function f (x: Object) {
  x = 1
}

interface T04I {
  name: string
  age: number
}

class T04 {
  name: string = '0'
  age: number = 0
}

@Entry
@Component
struct t04_Object_object {
  aboutToAppear(): void {
    let x: number = 0
    let y: Object = x
    console.log('y的类型',  typeof y, typeof (y as Object))  // y 类型为number，不受类型标注影响
    f(y)
    console.log('y的值：', y)

    let z: Object = new Object(x)
    console.log('z的类型', typeof z)  // z的类型为object
    f(z)
    console.log('z的值：', z)

    // todo 测试typeof：不能区分具体对象类型，都是object。
    let a: T04 = new T04()
    let b: T04I = a as T04I
    console.log(`a的类型:${typeof a}, b的类型:${typeof b}, f()的类型:${typeof f}`) // object, object, function
  }

  build() {
    Column() {
      Text('hello')
    }
  }
}