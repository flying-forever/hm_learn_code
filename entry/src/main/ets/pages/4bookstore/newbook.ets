import { promptAction, PromptAction, router } from '@kit.ArkUI'
import { request } from '@kit.BasicServicesKit'
import { http } from '@kit.NetworkKit'
import { Book, creator } from './bookdemo'
import { JSON } from '@kit.ArkTS'

interface PostNewResponse {
  message: string,
  data: Book
}

@Entry
@Component
struct BookShelf_Add {
  @State bookname: string = ''
  @State author: string = ''
  @State publisher: string = ''

  build() {
    Navigation() {
      Column({ space: 10 }) {
        Row() {
          Text('图书姓名:')
          TextInput({
            placeholder: '请输入图书名字',
            text: $$this.bookname
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()
        Row() {
          Text('图书作者:')
          TextInput({
            placeholder: '请输入图书作者',
            text: $$this.author
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()
        Row() {
          Text('图书出版社:')
          TextInput({
            placeholder: '请输入图书出版社',
            text: $$this.publisher
          })
            .height(30)
            .backgroundColor(Color.Transparent)
            .layoutWeight(1)
            .padding({ left: 10, top: 0, bottom: 0 })
        }

        Divider()


        Button('保存')
          .width('100%')
          .margin({ top: 20 })
          .type(ButtonType.Normal)
          .borderRadius(10)
          .onClick(() => {
            // 1 检验字段
            let A = this.bookname != ''
            let B = this.author != ''
            let C = this.publisher != ''
            if (!(A && B && C)){
              promptAction.openToast({message: '有字段为空', duration: 1000})
            }
            // 2 发起请求
            this.postNewBooke().then(()=>{
              promptAction.openToast({message: `添加成功：${this.bookname}`, duration: 1000})
              router.back()
            })
          })

      }
      .padding(20)
    }
    .title('新增图书')
    .titleMode(NavigationTitleMode.Mini)
    .backButtonIcon($r('app.media.ic_public_arrow_left'))
  }

  async postNewBooke(){
    let req = http.createHttp()
    return req.request(`https://hmajax.itheima.net/api/books`, {
      method: http.RequestMethod.POST,
      header: {
        contentType: 'application/json'
      },
      extraData: {
        bookname: this.bookname,
        author: this.author,
        publisher: this.publisher,
        creator: creator,
      }
    }).then((res: http.HttpResponse)=>{
      // todo 请求代码看文档，前面get是200代码成功
      if (res.responseCode == 201) {
        let book = JSON.parse(res.result.toString()) as PostNewResponse
        console.log(`新增图书响应：${JSON.stringify(book)}`)
        return Promise.resolve()
      } else {
        console.log(`响应错误：${res.result.toString()}`)
        return Promise.reject()
      }
    }, (reason:string )=>{
      console.log('新增图书，获取响应失败：', reason)
    })
  }
}