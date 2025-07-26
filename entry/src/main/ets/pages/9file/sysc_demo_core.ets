import { http } from "@kit.NetworkKit"
import { JSON } from "@kit.ArkTS"
import { photoAccessHelper } from "@kit.MediaLibraryKit"
import { fileIo as fs } from "@kit.CoreFileKit"
import { request } from "@kit.BasicServicesKit"

export let sysc_creator: string = 'lc_coder'

export interface default_xy {
  message: string
  data: string
}


export class Userinfo {
  avatar: string | undefined = undefined
  nickname: string = 'null'
  email: string = 'null'
  desc: string = 'null'
  gender: 0 | 1 = 0
}


export interface ImgRes {
  message: string
  data: ImgInfo
}


export interface ImgInfo {
  url: string
}


export class SyscImg {
  // todo 上传头像：1选择图片，2拷贝到缓存，3上传。

  static async upload(uri_in_cache: string) {
    let up_path = `internal://cache/${uri_in_cache}`
    console.log(`will upload: ${up_path}`)

    let result_uri = ''
    try{
      // todo 不知道怎么阻塞并返回这个值
      let ret: Promise<string> = new Promise((resolve, reject)=>{
        request.uploadFile(getContext(), {
          url: 'https://hmajax.itheima.net/api/uploadimg',
          header: {
            ContentType: "multipart/form-data"
          },
          method: 'POST',
          files: [{uri: up_path, name: 'img', filename: 'abc.png', type: 'image/png'}],
          data: []
        }).then((value: request.UploadTask)=>{

          value.on('progress', (uploadedSize: number, totalSize: number)=>{
            console.log(`上传进度：${uploadedSize}/${totalSize}`)
          })
          value.on('fail', (data)=>{
            console.log(`fail:: ${JSON.stringify(data)}`)
          })
          value.on('complete', (data)=>{
            console.log(`complete:: ${JSON.stringify(data)}`)
          })
          value.on('headerReceive', (header: object)=>{
            console.log(`headerReceive:: ${JSON.stringify(header)}`)
            let body: string = header['body']
            console.log(JSON.stringify(body))
            let res = JSON.parse(body) as ImgRes
            let uri = res.data.url
            console.log(`最终网络保存uri：${uri}`)

            resolve(uri)
          })
        }).catch((reason: Error)=>{
          console.log(`上传失败：${JSON.stringify(reason)}`)
        })
      })

      result_uri = await ret
      console.log(`网络uri保存完成...`)  // todo await阻塞不到里面的.then

      // todo http版，失败
      // let uri_in_cache: string = 'temp.png'
      // let save_uri: string = `${getContext().cacheDir}/${uri_in_cache}`
      //
      // let f = fs.openSync(save_uri, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
      // let buffer = new ArrayBuffer(500 * 500)
      // fs.readSync(f.fd, buffer)
      //
      // let r = await http.createHttp().request('https://hmajax.itheima.net/api/uploadimg', {
      //   method: http.RequestMethod.POST,
      //   header: {
      //     // contentType: 'multipart/form-data',
      //     "Content-Type": "multipart/form-data",  // todo 上面的请求头应该是错了，现在拿到了第二个错误：{"code":2300026,"message":"Failed to open/read local data from file/application"}
      //   },
      //   multiFormDataList: [
      //     {
      //       name: 'img',
      //       contentType: 'image/png',
      //       remoteFileName: 'img',
      //       // data: buffer,  // todo 错误：{"name":"BusinessError","code":401}
      //       filePath: save_uri,  // 与data 2选1
      //     }
      //   ]
      // })
      //
      // if (r.responseCode != 200) {
      //   console.log(`请求错误, ${r.responseCode}, ${(r.result as default_xy).message}`)
      // }
      // let rr = JSON.parse(r.result.toString()) as default_xy
      // console.log(`取出upload响应: ${JSON.stringify(rr)}`)

    }catch (e) {
      console.log(`upload err: ${JSON.stringify(e)}`)
    }
    return result_uri
  }


  static async img_save_cache(uri: string) {
    let uri_in_cache: string = 'temp.png'
    let save_uri: string = `${getContext().cacheDir}/${uri_in_cache}`

    let f = fs.openSync(uri, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
    let f_target = fs.openSync(save_uri, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
    try{
      let buffer: ArrayBuffer = new ArrayBuffer(300 * 300)
      fs.readSync(f.fd, buffer)
      fs.writeSync(f_target.fd, buffer)

      console.log(`save ${save_uri}`)
    }catch (e) {
      console.log(`img_save err: ${e}`)
    }finally {
      fs.closeSync(f.fd)
      fs.closeSync(f_target.fd)
    }
    return uri_in_cache
  }

  static async drag_pick() {
    let picker = new photoAccessHelper.PhotoViewPicker()
    let re: photoAccessHelper.PhotoSelectResult = await picker.select({maxSelectNumber: 1})
    let uri: string = re.photoUris[0]
    console.log(`select ${uri}`)
    return uri
  }
}


export class SyscRequest {
  static async post_self_info(pinfo: Userinfo): Promise<void> {
    try {
      let r = await http.createHttp().request(`https://hmajax.itheima.net/api/settings`, {
        method: http.RequestMethod.PUT,  // todo 之前写成post，获取不到数据
        header: {
          contentType: 'application/json'
        },
        extraData: {
          avatar: pinfo.avatar,
          nickname: pinfo.nickname,
          email: pinfo.email,
          desc: pinfo.desc,
          gender: pinfo.gender,
          creator: sysc_creator
        },
      })
      if (r.responseCode != 200) {
        console.log(`请求错误, ${r.responseCode}, ${(r.result as default_xy).message}`)
      }
      let rr = JSON.parse(r.result.toString()) as default_xy

      let info = rr.data as Object as Userinfo
      console.log(`编辑info: ${JSON.stringify(info)}`)
    } catch (err) {
      console.log(`err: ${err}`)
    }
  }

  static async get_self_info(): Promise<Userinfo> {
    let info = new Userinfo()
    try {
      let r = await http.createHttp().request(`https://hmajax.itheima.net/api/settings?creator=${sysc_creator}`)
      if (r.responseCode != 200) {
        console.log(`请求错误`)
      }
      let rr = JSON.parse(r.result.toString()) as default_xy // todo 记得parse，你不能从string里点出属性

      info = rr.data as Object as Userinfo
      console.log(`取出info: ${JSON.stringify(info)}`)
    } catch (err) {
      console.log(`err: ${err}`)
    }
    return info
  }
}