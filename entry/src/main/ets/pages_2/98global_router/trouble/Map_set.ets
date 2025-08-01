import { JSON } from '@kit.ArkTS';
import json from '@ohos.util.json';

let m = new Map<string, number>()
m.set('1', 2)
m['3'] = 4
m.set('7', 8)
m['5'] = 6
console.log(`keys: ${JSON.stringify(m.keys())}, all: ${JSON.stringify(m)}`)
if(m.has('1')){
  console.log(`m has 1`)
} else {
  console.log(`m don't has 1`)
}


let n = new Map<string, ()=>void>()
n['a'] = ()=>{
  console.log('hello, world')
}
console.log(`n keys: ${JSON.stringify(n.keys())}, all: ${JSON.stringify(n)}`)
n['a']()
if(n.has('a')){
  console.log(`n has 'a'`)
} else {
  console.log(`n don't has 'a'`)
}

try{
  let o: Record<string, Function> = {}
  console.log(JSON.stringify(o.keys()))
} catch (e) {
  console.log(`e:${e}`)
}



@Entry
@Component
struct Map_set {
  @State message: string = 'Hello World';

  build() {
    Column(){
      Text(this.message)
    }
  }
}