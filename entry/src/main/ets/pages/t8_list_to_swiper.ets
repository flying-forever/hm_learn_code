/*
  todo 尝试用List模拟实现Swiper翻页效果。
  * todo 通过防抖定时器草率模拟了翻页效果。
  * todo 监听不到滚动手指松开事件。滚动结束事件由于滚动惯性延迟比较高。
  * todo 但实际上List.scrollSnapAlign添加一个属性就好了。
 */

import router from '@ohos.router';
import { curves } from '@kit.ArkUI';

@Entry
@Component
struct SharedElementTransitionPage {
  selectedIndex: number = 0
  lastIndex: number = 0
  scroller: ListScroller = new ListScroller()
  // count: number = 0
  tid: number = 0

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
      Text('List To Swiper')
      // todo 滚半天，控制器都忘记传了
      // todo List有滚动惯性
      List({scroller: this.scroller}){
        ForEach(this.images, (item: string, i)=>{
          ListItem(){
            Image(item).width('100%').height('100%')
              .objectFit(ImageFit.Contain)
          }
        })
      }
      .listDirection(Axis.Horizontal)
      .scrollSnapAlign(ScrollSnapAlign.END)
      // .onScrollIndex((s, e, c)=>{
      //   console.log(`scroll index ${c}`)
      //   this.selectedIndex = c
      // })
      // .onScrollStop(()=>{
      //   this.scroller.scrollToIndex(this.selectedIndex, true)
      // })
      // .onDidScroll(()=>{
      //   // console.log('did scroll', this.count++)
      //   // this.scroller.scrollToIndex(this.selectedIndex)
      //   if( this.selectedIndex != this.lastIndex) {
      //     clearTimeout(this.tid)
      //     this.tid = setTimeout(()=>{
      //       console.log('scroll to ', this.selectedIndex, ' ', this.lastIndex)
      //       this.scroller.scrollToIndex(this.selectedIndex, true)
      //       this.lastIndex = this.selectedIndex
      //     }, 10)
      //   } else {
      //     clearTimeout(this.tid)
      //     this.tid = setTimeout(()=>{
      //       console.log('scroll to ', this.selectedIndex, ' ', this.lastIndex)
      //       this.scroller.scrollToIndex(this.selectedIndex, true)
      //       this.lastIndex = this.selectedIndex
      //     }, 1000)
      //   }
      // })
      // todo onClick即使允许长移动距离，也会在触发滚动后失效。
      .onClick(()=>{
        console.log(`click`)
      }, 123456789)
    }
  }
}