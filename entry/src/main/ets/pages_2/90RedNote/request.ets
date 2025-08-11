import axios, { AxiosError, AxiosInstance, AxiosResponse } from "@ohos/axios"
import { list } from "./readNode_data"


let ins: AxiosInstance = axios.create({})


// 响应拦截器
ins.interceptors.response.use((response: AxiosResponse)=>{
  return response
}, (err: AxiosError)=>{
  console.log(`err code ${err.code}`)
  if (err.code == '404') {

  }
  return Promise.reject(err)
})


export class Whttp {
  static async getImage(url: string) {
    let r: AxiosResponse<ArrayBuffer> = await ins.get<ArrayBuffer, AxiosResponse<ArrayBuffer>, null>(url)
    let arr: ArrayBuffer = r.data

    console.log(`getImage长度：${arr.byteLength}`)
  }

  static async testCoverRequest(){
    Whttp.getImage(list[0].avatar)
    Whttp.getImage(list[0].cover)
  }
}