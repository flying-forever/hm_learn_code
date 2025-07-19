/*
  模拟相册的点击图片放大，和滑动效果。
 */

import router from '@ohos.router';
import { curves } from '@kit.ArkUI';

@Entry
@Component
struct SharedElementTransitionPage {
  @State isDetail: boolean = false
  @State selectedIndex: number = 0
  scroller: SwiperController = new SwiperController()


  // 模拟图片资源
  images: string[] = [
    "https://img2.baidu.com/it/u=971412913,964459734&fm=253&fmt=auto&app=138&f=JPEG?w=503&h=500",
    "https://img0.baidu.com/it/u=2847081928,3552826306&fm=253&fmt=auto&app=138&f=JPEG?w=500&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
    "https://img2.baidu.com/it/u=2440256433,4203391752&fm=253&fmt=auto&app=138&f=JPEG?w=862&h=500",
  ]


  build() {
    Column() {
      Text('Hello')
      if (!this.isDetail) {
        // 首页：网格图片列表
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceEvenly }) {
          ForEach(this.images, (item: string, index: number) => {
            Image(item)
              .width(100)
              .height(100)
              .borderRadius(10)
              .onClick(() => {
                this.selectedIndex = index
                this.scroller.changeIndex(index, false)  // todo 这样还是代替不了Scroll.index属性的效果

                animateTo({
                  duration: 300,
                  curve: curves.springMotion()
                }, () => {
                  this.isDetail = true
                })
              })
              .geometryTransition(`sharedImage${index}`)
              .id(`sharedImage${index}`)
          })
        }
        .width('100%')
        .height('100%')
      } else {
        // 详情页：大图展示
        Stack(){
          Column() {
          }
          .width('100%')
          .height('100%')
          .onClick(() => {
            animateTo({
              duration: 300,
              curve: curves.springMotion()
            }, () => {
              this.isDetail = false
            })
          })

          Column(){

            Swiper(this.scroller){
              ForEach(this.images, (item: string, index)=>{
                Image(this.images[index])
                  .width('100%')
                  .height(300)
                  .objectFit(ImageFit.Cover)
                  .geometryTransition(this.selectedIndex == index ? `sharedImage${index}` : '')
                  .id(this.selectedIndex == index ? `sharedImage${index}` : '')
              })
            }.index(this.selectedIndex)
            .onSelected((x)=>{
              this.selectedIndex = x
            })
            .indicator(false)
          }
          .justifyContent(FlexAlign.Center)
        }.width('100%')
        .height('100%')
        .backgroundColor(Color.Black)

      }
    }
    .width('100%')
    .height('100%')
  }
}