@Entry
@Component
struct Index{
  build() {
    RelativeContainer(){
      Column() {
        Button() {
          Text('切换')
        }
        .width(60)
        .height(30)
        .position({ x: '100%', y: 0 })
        .translate({ x: '-120%' }) // 这个position定位后，按钮点击就没有响应了。删除此行恢复
        .onClick(() => {
          console.log('click index btn...')
        })
      }}}
}

