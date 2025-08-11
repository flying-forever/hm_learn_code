import { emitter } from '@kit.BasicServicesKit';

@Entry
@Component
struct EmitPage {
  @State message: string = 'Hello World';

  async aboutToAppear(): Promise<void> {
    emitter.on({ eventId: 1 }, (data) => {
      console.log('on1', JSON.stringify(data))
    })
    emitter.on({ eventId: 1 }, (data) => {
      console.log('on2', JSON.stringify(data))
    })

    emitter.emit({ eventId: 1, priority: emitter.EventPriority.LOW }, { data: { key: 'hello' } })
    emitter.emit({ eventId: 1, priority: emitter.EventPriority.IMMEDIATE }, { data: { key: 'world' } })

    emitter.on({ eventId: 1 }, (data) => {
      console.log('on3', JSON.stringify(data))
    })
    emitter.on({ eventId: 1 }, (data) => {
      console.log('on4', JSON.stringify(data))
    })
    emitter.on({ eventId: 1 }, (data) => {
      console.log('on5', JSON.stringify(data))
    })
  }

  build() {
    Column(){
      Text('hello').fontSize(32)
    }
  }
}