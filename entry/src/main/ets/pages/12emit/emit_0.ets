import { emitter } from '@kit.BasicServicesKit';
import { JSON } from '@kit.ArkTS';

interface emitA {
  name: string
  c: emitB
}

class emitB {
  name: string = 'b'
}


function emitf(){
  let x: emitA = {name: '小白', c: new emitB()}
  emitter.on({eventId: 123}, (data)=>{
    let y: emitA = (data.data as Map<string, emitA>)['hello']
    y.name = '小张'
    console.log(`y`, JSON.stringify(y))
    console.log(`x`, JSON.stringify(x))  // todo emit传参数是深拷贝
  })
  emitter.emit({eventId:123, priority:emitter.EventPriority.LOW}, {data: {'hello': x}})
}

function emitg(x: emitA){
  emitter.on({eventId: 124}, (data)=>{
    let y: emitA = (data.data as Map<string, emitA>)['hello']
    console.log(`y`, JSON.stringify(y))
  })
  emitter.emit({eventId:124, priority:emitter.EventPriority.LOW}, {data: {'hello': x}})
}


@Entry
@Component
struct Emit_0 {
  @State message: string = 'Hello World';
  @State a: emitA = {name: '小白', c: new emitB()}

  aboutToAppear(): void {
    emitf()

    console.log('')
    // emitg(this.a)  // todo 传入@State装饰的对象，会触发监听，但拿到undefined。
    // emitg({name: '小白', c: new emitB()})
  }

  build() {

  }
}