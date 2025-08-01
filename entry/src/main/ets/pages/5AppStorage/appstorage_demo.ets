import { router } from '@kit.ArkUI'

export interface Student {
  name: string,
  age: number
}

let stus:Student[] = [
  {name: '张三', age: 1},
  {name: '李四', age: 2},
  {name: '小王', age: 3}
]

AppStorage.setOrCreate('students', stus)

@Entry
@Component
struct appstorage_A {
  @State stus:Student[] = stus
  build() {
    Column({space: 15}){
      Text('hello')
      ForEach(this.stus, (item:Student, i)=>{
        Text(item.name).fontSize(30)
          .onClick(()=>{
            router.pushUrl({url: '/pages/5AppStorage/detail'.slice(1), params: {
              id: i
            }})
          })
      })
    }.width('100%')
  }
}

