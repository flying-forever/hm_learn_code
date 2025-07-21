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

import { PromptAction, promptAction, router } from '@kit.ArkUI'
import { http } from '@kit.NetworkKit'

export interface Book {
  id: number
  bookname: string
  author: string
  publisher: string
}

export interface DefaultResponse {
  message: string
  data: object
}

export interface BookListResponse {
  message: string
  data: Book[]
}

export interface BookResponse {
  message: string
  data: Book
}

export const creator: string = 'mjx'

export class BookRequest {
  static async getBook(id: number): Promise<Book | null>{
    let hp = http.createHttp()
    return hp.request(`https://hmajax.itheima.net/api/books/${id}`).then((value: http.HttpResponse)=>{
      if (value.responseCode == 200) {
        let r = JSON.parse(value.result.toString()) as BookResponse
        return r.data
      } else {
        console.log(`响应错误：${value.result.toString()}`)
        return null
      }
    }, (reason: string)=>{
      console.log(`获取响应失败：${reason}`)
      return null
    })
  }

  static async putBook(id: number, book: Book): Promise<Book | null>{
    let hp = http.createHttp()
    return hp.request(`https://hmajax.itheima.net/api/books/${id}`, {
      method: http.RequestMethod.PUT,
      header: {
        contentType: 'application/json'
      },
      extraData: {
        bookname: book.bookname,
        author: book.author,
        publisher: book.publisher,
        creator: creator
      }
    }).then((value: http.HttpResponse)=>{
      if (value.responseCode == 200) {
        let r = JSON.parse(value.result.toString()) as BookResponse
        return r.data
      } else {
        console.log(`响应错误：${value.result.toString()}`)
        return null
      }
    }, (reason: string)=>{
      console.log(`获取响应失败：${reason}`)
      return null
    })
  }
}

@Entry
@Component
struct Day02_01_BookShelf {
  creator: string = creator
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
            router.pushUrl({url: '/pages/4bookstore/modifybook'.slice(1), params: {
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
            url: 'pages/4bookstore/newbook'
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
                this.deleteBook(item).then(()=>{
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

  aboutToAppear(): void {
    this.getBooks().then(()=>{
      this.isLoading = false
    })
  }

  onPageShow(): void {
    this.isLoading = true
    this.getBooks().then(()=>{
      this.isLoading = false
    })
  }

  // 修改数据库，不更新ui
  async deleteAll(){
    let promises: Promise<void>[] = []
    for(let item of this.books) {
      promises.push(this.deleteBook(item))
    }
    return Promise.all(promises).then(()=>{
      console.log('deleteAll 全部删除成功')
      Promise.resolve()
    }, ()=>{
      Promise.reject()
    })
  }

  // 请求数据并更新ui，两部分一起封装
  async getBooks(){
    let hp = http.createHttp()
    return hp.request(`https://hmajax.itheima.net/api/books?creator=${this.creator}`).then((value: http.HttpResponse)=>{
      if (value.responseCode == 200) {
        let r = JSON.parse(value.result.toString()) as BookListResponse
        this.books = r.data
        console.log('长度：', r.data.length.toString())
      } else {
        console.log(`响应错误：${value.result.toString()}`)
      }
    }, (reason: string)=>{
      console.log(`获取响应失败：${reason}`)
    })
  }

  // 用上了resolve
  async deleteBook(item: Book) {
    let req = http.createHttp()
    return req.request(`https://hmajax.itheima.net/api/books/${item.id}`, {
      method: http.RequestMethod.DELETE
    }).then((res: http.HttpResponse)=>{
      if(res.responseCode == 200) {
        console.log(`成功删除：${item.bookname}`)
        Promise.resolve(item.id)
      } else {
        console.log(`响应失败：`, res.result.toString())
        Promise.reject()
      }
    }, (reason: string )=>{
      console.log('deleteBook 获取响应失败:', reason)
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
