/*
* todo 案例：我的书架
* todo 1 获取图书
* 获取图书数据
* 渲染到页面上
* 增加动画效果，没有数据时显示loading
* todo 2 新增图书
* 点击提交数据，非空判断，promptAction提示
* 不为空，提交。出入输入的数据外creator?
* 提示用户并返回上一页
* 更新首页数据。onPageShow / 参数传递
* todo 3 删除图书
* 侧滑删除按钮，点击弹框确认，参考promptAction.showDialog
* 删除
* 重新获取数据
* todo 4 全部删除
* 逐个调用删除
* todo 5 修改图书
* 点击id跳转编辑页
* 查询回显
* 保存，提示用户，跳转首页
 */

import { router } from '@kit.ArkUI'

export interface Book {
  id: number
  bookname: string
  author: string
  publisher: string
}

export const creator: string = 'itheima'

@Entry
@Component
struct Day02_01_BookShelf {
  creator: string = creator
  @State books: Book[] = [{
    "id": 366351,
    "bookname": "《西游记》",
    "author": "吴承恩",
    "publisher": "人民文学出版社"
  }]
  @State isLoading: boolean = true

  build() {
    Column() {
      // 头部
      this.HeaderBuilder()
      LoadingProgress()
        .width(50)

      List({ space: 15 }) {
        ForEach(this.books, (item: Book) => {
          ListItem() {
            bookItem({ data: item })
          }
          .swipeAction({
            end: () => {
              this.itemEnd(item)
            },
            edgeEffect: SwipeEdgeEffect.Spring
          })
          .onClick(() => {

          })
        })
      }
      .padding(20)
    }
    .height('100%')
    .width('100%')
  }

  @Builder
  HeaderBuilder() {
    Row() {
      Image($r('app.media.ic_public_drawer_filled'))
        .width(20);

      Text('我的书架')
        .fontSize(25)

      Image($r('app.media.ic_public_add'))
        .width(20)
        .onClick(() => {
          router.pushUrl({
            url: 'pages/Day02_01_BookShelf_Add'
          })
        })
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .height(60)
    .padding(10)
    .border({ width: { bottom: 2 }, color: '#f0f0f0' })
    .backgroundColor(Color.White)
  }

  @Builder
  itemEnd(item: Book) {
    Row() {
      Button('删除')
        .type(ButtonType.Normal)
        .backgroundColor('#da3231')
        .onClick(() => {
          AlertDialog.show({ message: '点了删除' })
        })
        .height('100%')
    }

  }
}

@Component
struct bookItem {
  data: Partial<Book> = {}

  build() {
    Row({ space: 10 }) {
      Image($r('app.media.ic_public_cover'))
        .width(108)
        .height(108)
      Column({ space: 5 }) {

        Text('书名：' + this.data.bookname)
          .fontSize(20)
        Text('作者：' + this.data.author)
          .fontSize(14)
          .fontColor(Color.Gray)
        Blank()
        Text('出版社: ' + this.data.publisher)
          .fontSize(14)
          .fontColor(Color.Gray)
      }
      .padding({ top: 10, bottom: 10 })
      .height(108)
      .alignItems(HorizontalAlign.Start)
    }
  }
}