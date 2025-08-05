import { Title } from '../v_c/Title'
import { AllChoose } from '../v_c/AllChoose'
import { TodoList } from '../v_c/TodoList'

@Entry
@Component
struct Demo_memory_v2 {

  build() {
    Column(){
      Row(){
        // 1 标题
        Title()
        // 2 全选
        AllChoose()
      }.justifyContent(FlexAlign.SpaceBetween).width('100%')
      // 3 待办列表
      TodoList()
    }
    .height('100%')
    .width('100%')
  }
}