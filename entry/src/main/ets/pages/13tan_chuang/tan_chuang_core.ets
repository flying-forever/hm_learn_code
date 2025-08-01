
@CustomDialog
export struct MyDialog{
  controller: CustomDialogController = new CustomDialogController({
    builder: MyDialog(),
    cancel: ()=>{
      console.log('点击关闭弹窗')
    }
  })
  build() {
    Column(){
      Text('我的弹窗').fontSize(32)
      Text('关闭').fontSize(20).onClick(()=>{
        this.controller.close()
      })
    }
  }
}