import { http } from '@kit.NetworkKit'
import axios, {AxiosInstance, AxiosResponse} from '@ohos/axios'
import { JSON } from '@kit.ArkTS'


export class BookAxios {
  static ins: AxiosInstance = axios.create({
    baseURL: 'https://hmajax.itheima.net'
  })

  static async postBook(book: Book): Promise<Book> {
    let bp: BookAxiosPost = book as BookAxiosPost
    bp.creator = book_creator
    let res: AxiosResponse<Book> = await BookAxios.ins.post<number, AxiosResponse<Book>, BookAxiosPost>('/api/books', bp)
    return res.data  // todo 响应层数错了
  }

  static async getBooks(): Promise<Book[]> {
    let res: AxiosResponse<BookListResponse> = await BookAxios.ins.get<number, AxiosResponse<BookListResponse>, null>(`/api/books?creator=${book_creator}`)
    console.log(`getBooks`, JSON.stringify(res.data))
    return res.data.data
  }

  static async getBook(id: number): Promise<Book>{
    let res: AxiosResponse<BookResponse> = await BookAxios.ins.get<number, AxiosResponse<BookResponse>, null>(`/api/books/${id}`)
    return res.data.data
  }

  static async putBook(id: number, book: Book): Promise<Book>{
    let bp: BookAxiosPost = book as BookAxiosPost
    bp.creator = book_creator
    let res: AxiosResponse<Book> = await BookAxios.ins.put<number, AxiosResponse<Book>, BookAxiosPost>(`/api/books/${id}`, bp)
    return res.data  // todo 响应层数错了
  }

  static async deleteBook(id: number): Promise<Book>{
    try{
      let res: AxiosResponse<Book> = await BookAxios.ins.delete<number, AxiosResponse<Book>, null>(`/api/books/${id}`)
      return res.data  // todo 响应层数错了
    }catch (e){
      console.log(`deleteBook err: ${e}`)
    }
    return {bookname: '', publisher: '', author: '', id: -1}
  }
}

interface BookAxiosPost extends Book {
  creator: string
}

// ————————————————————————————————————————————————————————————

export class BookRequest {
  static async getBooks(): Promise<Book[]>  {
    let hp = http.createHttp()
    return new Promise((resolve, reject)=>{
      hp.request(`https://hmajax.itheima.net/api/books?creator=${book_creator}`).then((value: http.HttpResponse)=>{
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
        creator: book_creator,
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
        creator: book_creator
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

let book_creator: string = 'mjx_smart'
