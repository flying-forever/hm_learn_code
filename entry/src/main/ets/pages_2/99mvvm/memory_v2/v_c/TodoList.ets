import { HMNavigation } from "@hadss/hmrouter"
import { todoListVM, TodoListVM, TodoVM } from "../vm/TodoVM"
import { JSON } from "@kit.ArkTS"

@Component
export struct TodoList {
  list: TodoListVM = todoListVM
  aboutToAppear(): void {
    setTimeout(()=>{
      todoListVM.loadList()
    }, 2000)
  }
  build() {
    Column({space: 5}){
      Text('修改第一项').onClick(()=>{
        this.list.items[0].text += '@'
        this.list.lofSelf()
      })
      // todo ?? 不知道这个为啥不更新：items或items[0]
      Text(`List[0]: ${JSON.stringify(this.list.items[0])}`)

      ForEach(this.list.items, (it: TodoVM, i)=>{
        TodoItem({item: it})
      })

    }.alignItems(HorizontalAlign.Center)
    .width('100%')
    .backgroundColor(Color.Green)
    .padding(10)
  }
}


@ComponentV2
export struct TodoItem {
  // todo @Param是双向同步，不能修改对象，但可以修改属性
  @Require @Param item: TodoVM | undefined
  @Local modifier: ImageMdf = new ImageMdf()

  @Monitor('item')
  f(){
    console.log(`TodoItem monitor item...`)
  }
  build() {
    Row(){
      if(this.item?.isChoice){
        Image($r('app.media.heart_fill')).attributeModifier(this.modifier)
      } else {
        Image($r('app.media.heart')).attributeModifier(this.modifier)
          .fillColor(Color.Orange)
      }
      Text(this.item?.text)
    }.width('100%')
    .onClick(()=>{
      this.item?.change(!(this.item.isChoice))
      todoListVM.lofSelf()
    })
  }
}

class ImageMdf implements AttributeModifier<CommonAttribute> {
  applyNormalAttribute(ins: CommonAttribute): void {
    ins.width(25)
  }
}