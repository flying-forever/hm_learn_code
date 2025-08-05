import { router } from "@kit.ArkUI";
import { JSON } from "@kit.ArkTS";

@Entry({routeName: 'hspIndex'})
@Component
export struct Index {
  @State message: string = 'Hello World';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.message = 'Welcome';
          })
        Text('内部跳').onClick(()=>{
          router.pushUrl({url: '/pages/Index_hsp'.slice(1)}, (err)=>{
            console.log(`${JSON.stringify(err)}`)
          })
        })
      }
      .width('100%')
    }
    .height('100%')
  }
}