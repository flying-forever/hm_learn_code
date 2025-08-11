import { myBasicSource } from './lazyforeach'
import { list as wlist, WaterFlowItem } from './readNode_data'
import { Whttp } from './request'


/*
* todo .cachedCount怎么消不了滑动白块。
 */
@Component
export struct newDemo {
  list = new myBasicSource<WaterFlowItem>(wlist)
  build() {
    Column() {
      Image($r('app.media.ic_xhs_top'))
        .width('100%')
      WaterFlow() {
        LazyForEach(this.list, (item: WaterFlowItem, index: number) => {
          flowItemBuilder(item)
        })
      }
      .cachedCount(4)

      .edgeEffect(EdgeEffect.Spring)
      .backgroundColor('#f3f3f3')
      .rowsGap(5)
      .columnsGap(5)
      .columnsTemplate('1fr 1fr')
      .padding(5)
      .layoutWeight(1)
      .onReachEnd(() => {
        // 到达底部
        console.log('bottom')
      })
      Image($r('app.media.ic_xhs_bottom'))
        .width('100%')
    }

  }
}

@Builder
function flowItemBuilder(item: WaterFlowItem) {
  FlowItem() {
    Column() {
      Image(item.avatar)
        .width('100%')
        .backgroundColor(Color.Gray)
      Column({ space: 10 }) {
        Text(item.displayTitle)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Row() {
          Row({ space: 5 }) {
            Image(item.avatar)
              .width(20)
              .borderRadius(10)
            Text(item.nickName)
              .fontSize(12)
          }

          Row({ space: 5 }) {
            Image($r('app.media.ic_public_favor'))
              .width(15)
              .fillColor(Color.Gray)
            Text('xxx')
              .fontColor(Color.Gray)
              .fontSize(12)
          }
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .padding(10)
    }
    .borderRadius(5)
    .clip(true)
  }
  .backgroundColor(Color.White)
}