import { Category, CategoryContainer } from './xcf_categoryData'
import { router } from '@kit.ArkUI'

import { Want, common } from '@kit.AbilityKit'
import { BusinessError } from '@kit.BasicServicesKit';


@Component struct TryAbility {
  // context = getContext(this) as common.UIAbilityContext;
  context = this.getUIContext().getHostContext() as common.UIAbilityContext

  build(){
    Column(){
      Text('启动').fontColor(Color.White)
    }.width(50).height(25).backgroundColor(Color.Green)
     .justifyContent(FlexAlign.Center)

    .onClick(()=>{
      let wantInfo: Want = {
        deviceId: '',
        bundleName: 'com.example.new',  // 什么意思
        moduleName: 'entry',
        abilityName: 'newAbility',
        parameters: {
          info: "来自EntryAbility的页面"
        },
      }

      this.context.startAbility(wantInfo).then(()=>{
        console.log('start Ability success...')
      }).catch((error: BusinessError)=>{
        console.log('start Ability failed...')
      })
    })
  }
}

AppStorage.setOrCreate('ax', '打篮球')

@Entry
@Component
struct XCFDemo {
  @State list: CategoryContainer[] = CategoryContainer.getCategoryContainerList()
  @StorageLink('ax') ax: string = ''

  build() {
    Column() {

      TryAbility()
        .position({right: 5, top: 15})
        .zIndex(1)
      Text(this.ax)
        .position({right: 70, top: 15})
        .zIndex(1)
        .onClick(()=>{
          this.ax += '球'
        })

      // Column() {
      //   // Image('https://i1.chuimg.com/a243ec26a56011e6bc9d0242ac110002_200w_200h.jpg')
      //   Image('http://43.156.101.31/getfile/db9ee4e27869450c89bbf27c9dc54b2a.jpg')
      //     .width(100).height(100)
      //     .onError((e) => {console.log(`图片${0}错误：${e.message}`)})
      //     .onComplete(()=>{console.log('图片加载完成')})
      // }.backgroundColor(Color.Black)

      // 顶部
      TopCom()
      // 内容
      ContentCom({datas: this.list})
        .layoutWeight(1)

      // 底部
      BottomCom()

    }
    .width('100%')
    .height('100%')
  }
}

// 顶部组件：图片代替
@Component
struct TopCom {
  build() {
    Image($r('app.media.ic_public_XCF_TOP'))
      .width('100%')
  }
}

// 内容组件：渲染列表
@Component
struct ContentCom {
  @Link datas: CategoryContainer[]

  build() {
    Scroll() {
      Column({ space: 30 }) {
        ForEach(this.datas, (item: CategoryContainer) => {
          Column({ space: 15 }) {
            Text(item.title)
              .fontSize(20)
              .alignSelf(ItemAlign.Start)
              .fontWeight(FontWeight.Medium)
            Grid() {
              ForEach(item.categorizes, (cateItem: Category, index: number) => {
                GridItem() {
                  Stack({ alignContent: Alignment.Bottom }) {
                    // Image('https://i1.chuimg.com/a243ec26a56011e6bc9d0242ac110002_200w_200h.jpg')
                    Image(cateItem.cover)
                      // .onError((e) => {console.log(`图片${index}错误：${e.message}`)})
                      // .onComplete(()=>{console.log('图片加载完成')})
                    Text(cateItem.title)
                      .fontColor(Color.White)
                      .fontSize(14)
                      .padding({ bottom: 10 })
                  }
                  .borderRadius(10)
                  .clip(true)
                  .onClick(()=>{
                    console.log('点击具体的菜')
                    router.pushUrl({url: "pages/xcf_detailpage", params: cateItem})
                  })
                }
              })
            }
            .columnsTemplate('1fr 1fr 1fr')
            .columnsGap(10)
            .rowsGap(10)
          }
          .height(240)
        })
      }
      .padding(20)
    }
    .scrollBar(BarState.Off)
    .edgeEffect(EdgeEffect.Spring)

  }
}

// 底部组件：图片代替
@Component
struct BottomCom {
  build() {
    Image($r('app.media.ic_public_XCF_Bottom'))
      .width('100%')
  }
}