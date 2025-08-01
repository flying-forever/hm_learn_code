import { JSON } from '@kit.ArkTS'

interface ici {
  name: string
  age: number
}

class icc {
  name: string = '1'
  age: number = 0
}

let icx = new icc()

function icf(x: ici){
  console.log(`${JSON.stringify(x)}`)
}
// let icy = { name: 'hello', age: 1, like: true }
// icf(icy)

let ica: Array<string> = Array.from(['1', '2', '3'])

@Entry
@Component
struct T0_8_interface_class {
  @State message: string = 'Hello World';

  build() {
  }
}