/*
* todo 案例：我的书架
* todo 1 获取图书
* √ 获取图书数据
* √ 渲染到页面上
* √ 增加动画效果，没有数据时显示loading
* todo 2 新增图书
* √ 点击提交数据，非空判断，promptAction提示
* √ 不为空，提交。除了输入的数据外creator?
* √ 提示用户并返回上一页
* √ 更新首页数据。onPageShow / 参数传递
* todo 3 删除图书
* √ 侧滑删除按钮，点击弹框确认，参考promptAction.showDialog
* √ 删除
* √ 重新获取数据：（用查询id移除数组项代替了，没有再次请求数据）
* todo 4 全部删除
* √ 逐个调用删除
* todo 5 修改图书
* √ 点击id跳转编辑页
* √ 查询回显
* √ 保存，提示用户，跳转首页
 */

import { promptAction, router } from '@kit.ArkUI'
import { http } from '@kit.NetworkKit'
import { Book, DefaultResponse, BookListResponse, BookRequest, BookAxios } from './core'

let a: Book | string = ''
let b = a as Object as Book
b.id

@Entry
@Component
struct Day02_01_BookShelf {
  @State books: Book[] = []
  @State isLoading: boolean = true
  @State showAllDeleteBtn: boolean = false

  build() {
    Column() {
      // 头部
      this.HeaderBuilder()
      if(this.isLoading) {
        LoadingProgress()
          .width(50)
      }
      if(this.books.length == 0) {
        Text('空').fontSize(20)
          .position({left: '50%', top: '50%'})
      }

      List({ space: 15 }) {
        ForEach(this.books, (item: Book) => {
          ListItem() {
            bookItem({ data: item }).width('100%')
          }
          .swipeAction({
            end: () => {
              this.itemEnd(item)
            },
            edgeEffect: SwipeEdgeEffect.Spring
          })
          .onClick(() => {
            // 跳转到编辑页
            console.log('click 跳转到编辑页')
            router.pushUrl({url: '/pages/4bookstore_demo/modifybook'.slice(1), params: {
              id: item.id
            }}, (err)=>{
              // todo 没有错误信息也会调用这个回调，此时err为`undefined`
              console.log('跳转失败', err)
            })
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
        .width(20)
        .onClick(()=>{
          this.showAllDeleteBtn = !this.showAllDeleteBtn
        })
      if(this.showAllDeleteBtn) {
        Text('全部删除')
          .padding(4)
          .borderWidth(1).borderRadius(5)
          .position({left: 28, top: 5})
          .onClick(()=>{
            this.deleteAll().then(()=>{
              promptAction.openToast({message: '全部删除成功'})
            }, ()=>{
              promptAction.openToast({message: '没能全部删除'})
            }).then(()=>{
              this.showAllDeleteBtn = false
            })
          })
      }

      Text('我的书架')
        .fontSize(25)

      Image($r('app.media.ic_public_add'))
        .width(20)
        .onClick(() => {
          console.log('click add book')
          router.pushUrl({
            url: 'pages/4bookstore_demo/newbook',
          }).catch((err: string)=>{
            console.log('跳转错误add', err)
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
          // AlertDialog.show({ message: '点了删除' })
          this.getUIContext().showAlertDialog({
            title: `提示`,
            message: `确定删除${item.bookname}吗？`,
            confirm: {
              value: "删除",  // 按钮内文本
              action: ()=>{
                // BookRequest.deleteBook(item).then(()=>{
                //   this.books.splice(this.books.findIndex((v:Book)=>{return v.id == item.id}), 1)
                // })

                BookAxios.deleteBook(item.id).then(()=>{
                  this.books.splice(this.books.findIndex((v:Book)=>{return v.id == item.id}), 1)
                })
                console.log(`删除:${item.bookname}`)
              }
            }
          })
        })
        .height('100%')
    }

  }

  // aboutToAppear(): void {
  //   this.getBooks().then(()=>{
  //     this.isLoading = false
  //   })
  // }

  onPageShow(): void {
    this.isLoading = true
    // BookRequest.getBooks().then((books)=>{
    //   this.isLoading = false
    //   this.books = books
    // })
    BookAxios.getBooks().then((books)=>{
      this.isLoading = false
      this.books = books
    })
  }

  // 修改数据库，不更新ui
  async deleteAll(){
    let promises: Promise<Book>[] = []
    for(let item of this.books) {
      // promises.push(this.deleteBook(item))
      promises.push(BookAxios.deleteBook(item.id))
    }
    return Promise.all(promises).then(()=>{
      this.books = []
      console.log('deleteAll 全部删除成功')
      Promise.resolve()
    }, ()=>{
      Promise.reject()
    })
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
