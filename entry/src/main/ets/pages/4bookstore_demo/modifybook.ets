import { promptAction, router } from '@kit.ArkUI'
import { Book, BookAxios, BookRequest } from './core'

interface RouterP {
  id: number
}

@Entry
@Component
struct BookShelf_Edit {
  @State bookname: string = ''
  @State author: string = ''
  @State publisher: string = ''
  bid: number = -1

  aboutToAppear(): void {
    let id: number = (router.getParams() as RouterP).id
    // BookRequest.getBook(id).then((value: Book | null)=>{
    //   this.bookname = value?.bookname ?? ''
    //   this.author = value?.author ?? ''
    //   this.publisher = value?.publisher ?? ''
    //   this.bid = value?.id ?? -1
    // }).catch((err: Error)=>{
    //   console.log(`${err}`)
    // })

    BookAxios.getBook(id).then((value: Book | null)=>{
      this.bookname = value?.bookname ?? ''
      this.author = value?.author ?? ''
      this.publisher = value?.publisher ?? ''
      this.bid = value?.id ?? -1
    }).catch((err: Error)=>{
      console.log(`${err}`)
    })
  }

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

            // BookRequest.putBook(this.bid, {
            //   bookname: this.bookname,
            //   author: this.author,
            //   publisher: this.publisher,
            //   id: this.bid
            // }).then(()=>{
            //   promptAction.openToast({message: `修改成功：${this.bookname}`})
            //   router.back()
            // })

            BookAxios.putBook(this.bid, {
              bookname: this.bookname,
              author: this.author,
              publisher: this.publisher,
              id: this.bid
            }).then(()=>{
              promptAction.openToast({message: `修改成功：${this.bookname}`})
              router.back()
            })

          })

      }
      .padding(20)
    }
    .title('修改图书')
    .titleMode(NavigationTitleMode.Mini)
    .backButtonIcon($r('app.media.ic_public_arrow_left'))
  }
}