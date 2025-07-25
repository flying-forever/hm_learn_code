import { http } from '@kit.NetworkKit'

export class BookRequest {
  static async getBooks(creator: string): Promise<Book[]>  {
    let hp = http.createHttp()
    return new Promise((resolve, reject)=>{
      hp.request(`https://hmajax.itheima.net/api/books?creator=${creator}`).then((value: http.HttpResponse)=>{
        if (value.responseCode == 200) {
          let r = JSON.parse(value.result.toString()) as BookListResponse
          resolve(r.data)
          console.log('长度：', r.data.length.toString())
        } else {
          reject('响应错误')
          console.log(`响应错误：${value.result.toString()}`)
        }
      }, (reason: string)=>{
        reject('获取响应失败')
        console.log(`获取响应失败：${reason}`)
      })
    })
  }

  static async getBook(id: number){
    let hp = http.createHttp()
    return new Promise<Book>((resolve, reject)=>{
      hp.request(`https://hmajax.itheima.net/api/books/${id}`).then((value: http.HttpResponse)=>{
        if (value.responseCode == 200) {
          let r = JSON.parse(value.result.toString()) as BookResponse
          resolve(r.data)
        } else {
          console.log(`响应错误：${value.result.toString()}`)
          reject('getBook2 响应错误')
        }
      }, (reason: string)=>{
        console.log(`获取响应失败：${reason}`)
        reject('getBook2 获取响应失败')
      })
    })
  }

  static async __getBook(id: number): Promise<Book | null>{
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

  static async postNewBooke(book: Book){
    let req = http.createHttp()
    return req.request(`https://hmajax.itheima.net/api/books`, {
      method: http.RequestMethod.POST,
      header: {
        contentType: 'application/json'
      },
      extraData: {
        bookname: book.bookname,
        author: book.author,
        publisher: book.publisher,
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

  static  async deleteBook(item: Book) {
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

export interface PostNewResponse {
  message: string,
  data: Book
}

export let creator: string = 'mjx_smart'
