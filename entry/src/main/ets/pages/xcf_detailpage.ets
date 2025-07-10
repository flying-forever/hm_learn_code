import { Food } from './xcf_foodData';

@Entry
@Component
struct CategoryPage {
  // 渲染食物列表
  foods: Food[] = []

  aboutToAppear(): void {
    // 接收路由传递而来的数据

  }

  build() {
    Column() {
      // 顶部
      TopCom()

      // 列表
      List({ space: 20 }) {
        ForEach(Array.from({ length: 3 }), (food: Food) => {
          ListItem() {
            Row() {
              Image('https://i2.chuimg.com/3aa00aab70a7447a898156deaae4a204_1242w_994h.jpg?imageView2/1/w/280/h/190/interlace/1/q/75')
                .width(150)
                .height(110)
                .borderRadius(10)
              Column() {
                Text('好吃的便当')
                Text() {
                  Span(`评分:10.0    `)
                  Span(`300 人做过`)
                }
                .fontSize(12)

                Row({ space: 10 }) {
                  // 作者头像
                  Image('https://i2.chuimg.com/03dd6d2842564e00978c3e29ce523664_3024w_3024h.jpg?imageView2/1/w/160/h/160/interlace/1/q/75')
                    .width(20)
                    .height(20)
                    .borderRadius(10)
                  // 作者昵称
                  Text('做饭爱好者')
                    .fontSize(10)
                    .fontColor(Color.Gray)
                }
              }
              .alignItems(HorizontalAlign.Start)
              .justifyContent(FlexAlign.SpaceBetween)
              .layoutWeight(1)
              .padding({ top: 5, bottom: 5, left: 10 })
              .height(110)
            }
          }
        })
      }
      .padding(20)
      .layoutWeight(1)
    }
    .height('100%')
  }
}

@Component
struct TopCom {
  build() {
    Stack() {
      // 顶部封面
      Image('https://i2.chuimg.com/3aa00aab70a7447a898156deaae4a204_1242w_994h.jpg')
        .height('100%')
        .width('100%')
      Column() {
        // 返回按钮
        Image($r('app.media.ic_public_arrow_left'))
          .fillColor(Color.White)
          .width(30)

        // 顶部标题
        Text('分类名')
          .fontColor(Color.White)
          .fontSize(30)
      }
      .justifyContent(FlexAlign.SpaceAround)
      .alignItems(HorizontalAlign.Start)
      .padding(20)
      .backgroundColor('rgba(0,0,0,0.4)')
      .width('100%')
      .height('100%')
    }
    .height(220)
  }
}