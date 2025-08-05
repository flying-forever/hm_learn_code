import { it } from "@ohos/hypium"
import { TodoListM, TodoM } from "../m/Model"
import { tasks } from "../resources/defaultTasks"
import { JSON } from "@kit.ArkTS"

@ObservedV2
export class TodoListVM {
  @Trace items: TodoVM[]
  @Monitor('items')
  f(){
    console.log(`TodoListVM 的 items 发生变化了`)
  }
  constructor(items: TodoVM[]) {
    this.items = items
  }
  loadList(){
    let x: TodoM[] = TodoListM.loadTasks()
    let rs: TodoVM[] = []
    for(let y of x){
      let t = new TodoVM(y)
      rs.push(t)
    }
    // todo 应当添加对数据的检查
    this.items = rs
    console.log('loadList end:', JSON.stringify(this.items))  // todo {"__ob_isChoice":false,"__ob_text":"7.30起床"} 被装饰的类元数据已经变化了。
  }
  lofSelf(){
    console.log(`todoListVM: ${JSON.stringify(this.items)}`)
  }
}

@ObservedV2
export class TodoVM {
  @Trace isChoice: boolean
  @Trace text: string
  constructor(o: TodoM) {
    this.isChoice = o.isChoice
    this.text = o.text
  }
  change(isChoice: boolean){
    this.isChoice = isChoice
  }
}

export let todoListVM = new TodoListVM([])
