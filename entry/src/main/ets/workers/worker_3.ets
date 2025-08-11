import { ErrorEvent, MessageEvents, ThreadWorkerGlobalScope, worker } from '@kit.ArkTS';
import { http } from '@kit.NetworkKit';
import { fileIo } from '@kit.CoreFileKit';
import image from '@ohos.multimedia.image';
import { JSON } from '@kit.ArkTS';

const workerPort: ThreadWorkerGlobalScope = worker.workerPort;


workerPort.onmessage = (event: MessageEvents) => {
  console.log(`a worker3 onmessage...`)

  let url: string = event.data

  Jerry.bark()
  NetImageOP.downImage(url).then((save_url: string)=>{
    workerPort.postMessage(save_url)
    console.log(`b worker3 down end...`)
  })

  console.log(`c worker3 onmessage end...`)
};


workerPort.onmessageerror = (event: MessageEvents) => {
};


workerPort.onerror = (event: ErrorEvent) => {
};


class NetImageOP {
  static dir: string = '/data/storage/el2/base/haps/entry/cache'
  static fmode: number = fileIo.OpenMode.CREATE | fileIo.OpenMode.READ_WRITE
  static ImageFormat = 'jpeg'
  static toCachePath(fname: string): string {
    return `${NetImageOP.dir}/${fname}.${NetImageOP.ImageFormat}`
  }


  // 1 下载图片到沙箱
  static async downImage(ImageUrl: string): Promise<string>{
    // a 网络请求获取数据
    let imgRes = await http.createHttp().request(ImageUrl)
    let x = imgRes.result as ArrayBuffer

    // b 保存到目录
    let path: string = NetImageOP.toCachePath(`worker_${JSON.stringify(Date.now())}`)
    let f = fileIo.openSync(path, NetImageOP.fmode)
    fileIo.writeSync(f.fd, x)
    fileIo.closeSync(f.fd)

    console.log(`downImage完成，path：${path}`)
    return path
  }
}


class Jerry {
  static bark(){
    console.log('Jerry bark in worker')
  }
}
