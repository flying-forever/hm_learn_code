// import {} from './temp3'
import { http } from '@kit.NetworkKit'
import axios, { AxiosInstance } from '@ohos/axios'
import { emitter } from '@kit.BasicServicesKit'
import { JSON } from '@kit.ArkTS'

@Entry
@Component
struct Temp2 {
  aboutToAppear(): void {
    let x: string[] = ['1', '2', '1']
    let s: Set<string> = new Set()
    for(let it of x){
      s.add(it)
    }
    let y = s.keys()
    let y2 = s.values()
    console.log(`去重结果：${JSON.stringify(x)}, ${JSON.stringify(y)}, ${JSON.stringify(y2)}`)

    let x2: string[] = []
    for(let it of s){
      x2.push(it)
    }
    console.log(JSON.stringify(x2))
  }
  build() {
   Column(){
      Text('长列表')
      List(){
        ForEach(Array.from({length: 1000}), (item: string, i: number)=>{
          ListItem(){
            Text(`hello ${i}`)
          }
        })
        // LazyForEach()
      }
   }
  }
}