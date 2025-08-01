import { MyDialog } from './tan_chuang_core';


@Entry
@Component
struct Tan_chuang_demo {
  @State message: string = 'Hello World';
  controller: CustomDialogController = new CustomDialogController({
    builder: MyDialog(),
    cancel: ()=>{
      console.log('调用方：点击关闭弹窗')
    }
  })
  build() {
    Column(){
      Text(this.message).fontSize(32).onClick(()=>{
        console.log('click message')
        this.controller.open()
      })
    }
  }
}