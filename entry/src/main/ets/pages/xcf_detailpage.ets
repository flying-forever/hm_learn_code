import { Food, FoodList } from './xcf_foodData';
import { router } from '@kit.ArkUI';
import { Category } from './xcf_categoryData';

@Entry
@Component
struct CategoryPage {
  // 渲染食物列表
  // 作为一个页面，不能使用@Prop来接收属性。它应该有独立性。
  @State foods: Food[] = []
  @State category: Category = {id: '', title: '', cover: ''}

  aboutToAppear(): void {
    // 接收路由传递而来的数据
    console.log(JSON.stringify(router.getParams()))
    // let d = router.getParams() as Map<string, Category>
    // let x: Category = d['category']

    let d = router.getParams() as Category
    console.log('数据转换', d.title)

    this.category = d
    this.foods = FoodList.filter((value: Food, index: number, array: Food[])=>{
      return this.category.id == value.categoryId
    })
  }

  build() {
    Column() {
      // 顶部
      TopCom({category: this.category})

      // 列表
      List({ space: 20 }) {
        ForEach(this.foods, (food: Food) => {
          ListItem() {
            Row() {
              // Image('https://i2.chuimg.com/3aa00aab70a7447a898156deaae4a204_1242w_994h.jpg?imageView2/1/w/280/h/190/interlace/1/q/75')
              Image(food.cover)
                .width(150)
                .height(110)
                .borderRadius(10)
              Column() {
                Text(food.title)
                Text() {
                  Span(`评分:${food.score}    `)
                  Span(`${food.count} 人做过`)
                }
                .fontSize(12)

                Row({ space: 10 }) {
                  // 作者头像
                  // Image('https://i2.chuimg.com/03dd6d2842564e00978c3e29ce523664_3024w_3024h.jpg?imageView2/1/w/160/h/160/interlace/1/q/75')
                  Image(food.author.avatar)
                    .width(20)
                    .height(20)
                    .borderRadius(10)
                  // 作者昵称
                  Text(food.author.nickname)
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
  @Prop category: Category
  build() {
    Stack() {
      // 顶部封面
      // Image('https://i2.chuimg.com/3aa00aab70a7447a898156deaae4a204_1242w_994h.jpg')
      Image(this.category.cover)
        .height('100%')
        .width('100%')
      Column() {
        // 返回按钮
        Image($r('app.media.ic_public_arrow_left'))
          .fillColor(Color.White)
          .width(30)
          .onClick(()=>{
            router.back()
          })

        // 顶部标题
        Text(this.category.title)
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