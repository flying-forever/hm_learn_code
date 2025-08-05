// @Entry({routeName: 'hspIndex2'})
@Entry
@Component
export struct Index_hsp {
  @State message: string = 'Index_hsp';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.message = 'Welcome';
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}