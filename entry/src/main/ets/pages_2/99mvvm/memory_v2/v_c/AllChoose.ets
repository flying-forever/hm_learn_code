import { todoListVM, TodoListVM, TodoVM } from "../vm/TodoVM"
import { TodoItem } from "./TodoList"

@Component
export struct AllChoose {
  @State isAll: boolean = false
  build() {
    Column(){
      Button(this.isAll ? '取消' : '全选').backgroundColor(Color.Orange)
        .fontSize(24)
        .fontColor(Color.White)
        .fontWeight(FontWeight.Bold)
        .onClick(()=>{
          todoListVM.items.forEach((v:TodoVM)=>{
            if(this.isAll === false){
              v.isChoice = true
            } else {
              v.isChoice = false
            }
          })
          this.isAll = !(this.isAll)
        })
    }
  }
}