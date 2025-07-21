import { Student } from './appstorage_demo'
import { router } from '@kit.ArkUI'
import json from '@ohos.util.json'
import { JSON } from '@kit.ArkTS'

interface P {
  id: number
}

@Entry
@Component
struct appstorage_detail {
  @State stu: Student = {name: '没有', age: -1}
  onPageShow(): void {
    let i: number = (router.getParams() as P).id
    this.stu = (AppStorage.get('students') as Student[])[i]
  }

  build() {
    Column({space: 20}){
      Text('<返回').onClick(()=>{
        router.back()
      }).position({left: 0})

      Text('详情页')
      Text(JSON.stringify(this.stu)).fontSize(30)
    }.width('100%').height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

