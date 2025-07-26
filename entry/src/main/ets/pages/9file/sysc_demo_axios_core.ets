import { JSON } from "@kit.ArkTS"
import { Userinfo } from './sysc_demo_core'
import axios, { Axios, AxiosInstance, AxiosResponse, FormData } from "@ohos/axios"


let axios_creator: string = 'lc_coder'

interface default_xy_axios {
  message: string
  data: Userinfo
}

class Userinfo2 extends Userinfo {
  creator: string = axios_creator
}

function get_imgUrl_from_body(x: object): string {
  return x['data']['url'] as string
}


export class SyscAxios {
  // todo 静态方法，应该搭配静态属性使用。
  static ins = axios.create({baseURL: 'https://hmajax.itheima.net/api'})

  static async upload(uri_in_cache: string): Promise<string> {
    let formData = new FormData()
    let a = `internal://cache/${uri_in_cache}`;   console.log(`axios upload from: ${a}`)
    formData.append('img', a)

    let b: AxiosResponse<object> = await SyscAxios.ins.post<object, AxiosResponse<object>, FormData>('/uploadimg', formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
      context: getContext(),
    })
    let uri: string = get_imgUrl_from_body(b.data);   console.log(`上传完成：${uri}`)
    return uri
  }

  static async post_self_info(pinfo: Userinfo): Promise<void> {
    // todo 在原对象上扩展一个属性
    let pinfo_post: Userinfo2 = pinfo as Userinfo2
    pinfo_post.creator = axios_creator

    let res: AxiosResponse<default_xy_axios> = await SyscAxios.ins.put<default_xy_axios, AxiosResponse<default_xy_axios>, Userinfo2>(`/settings`, pinfo_post)
    let info: Userinfo = res.data.data
    console.log(`axios post info: ${JSON.stringify(info)}`)
  }

  static async get_self_info(): Promise<Userinfo> {
    // todo 省略了json解析的步骤。直接把捕捉错误的责任留给外层。（像axios它自己也没有捕捉错误，而是抛出。
    let res: AxiosResponse<default_xy_axios> = await SyscAxios.ins.get<default_xy_axios, AxiosResponse<default_xy_axios>, null>(`/settings?creator=${axios_creator}`)
    let info: Userinfo = res.data.data
    console.log(`axios get info: ${JSON.stringify(info)}`)
    return info
  }
}