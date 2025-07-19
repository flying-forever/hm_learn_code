// 文件名：SharedElementTransitionPage.ets

import { curves } from '@kit.ArkUI';

@Entry
@Component
struct SharedElementTransitionPage {
  @State isDetail: boolean = false
  @State selectedIndex: number = 0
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
      if (!this.isDetail) {
        // 首页：网格图片列表
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceEvenly }) {
          ForEach(this.images, (item: string, index: number) => { //ForEach不是组件，进行所有页面的渲染
            Image(item)
              .width(100)
              .height(100)
              .borderRadius(10)
              .onClick(() => {
                this.selectedIndex = index //// 保存点击位置(即获取选中的下标)
                animateTo({
                  //duration过渡时间
                  duration: 300,
                  curve: curves.springMotion()
                }, () => {
                  this.isDetail = true //显隐，点击小图之后isDetail为true，执行else{}中的语句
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
        Stack() {
          Column() { //背景变黑，遮罩层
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

          Column() {
            Swiper() {
              ForEach(this.images, (item: string) => {
                Image(item) //选中图片
                  .width('100%')
                  .height(300)
                  .objectFit(ImageFit.Cover) //图片的填充，拉伸，即进行全屏，4：3，或铺满屏幕等等效果
                  .geometryTransition(`sharedImage${this.selectedIndex}`)
                  .id(`sharedImage${this.selectedIndex}`)
                Text('图片详情页')
                  .fontSize(20)
                  .margin({ top: 20 })
              })
            }
            .indicator(false)
            .index(this.selectedIndex)
            .onChange((index) => {
              this.selectedIndex = index
            })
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