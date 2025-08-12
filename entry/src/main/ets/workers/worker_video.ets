import { ErrorEvent, MessageEvents, ThreadWorkerGlobalScope, worker } from '@kit.ArkTS';
import { http } from '@kit.NetworkKit';
import { fileIo } from '@kit.CoreFileKit';
import image from '@ohos.multimedia.image';
import { JSON } from '@kit.ArkTS';
import fileIO from '@ohos.fileio';
import { emitter } from '@kit.BasicServicesKit';

const workerPort: ThreadWorkerGlobalScope = worker.workerPort;
let video_context: Context | undefined = undefined
//
// emitter.on('sendContext', (r)=>{
//   console.log('emitter拿到context：', `${JSON.stringify(r.data)}`)
//   video_context = r.data as Context
// })

/**
 * Defines the event handler to be called when the worker thread receives a message sent by the host thread.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessage = (event: MessageEvents) => {
  // todo 需要先保证有context
  // todo 接收postMessage的url

  console.log(`onmessage:, ${JSON.stringify(event.data)}`)
  let url: string = event.data as string
  let p = NetVideoOP.downVideo(url)

  let fname: string = `${Date.now()}`
  let offset: number = 0
  p.then((ins)=>{
    // 通知下载进度到ui
    ins.on('dataReceiveProgress', (info)=>{
      // console.log(`${JSON.stringify(info)}`)
      workerPort.postMessage(info)
    })

    // 保存到沙箱
    ins.on('dataReceive', (data)=>{
      console.log(`dataReceive: ${data.byteLength}`)
      NetVideoOP.save(data, fname, video_context!, offset)
      offset += data.byteLength
    })
  })
};

/**
 * Defines the event handler to be called when the worker receives a message that cannot be deserialized.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessageerror = (event: MessageEvents) => {
};

/**
 * Defines the event handler to be called when an exception occurs during worker execution.
 * The event handler is executed in the worker thread.
 *
 * @param event error message
 */
workerPort.onerror = (event: ErrorEvent) => {
};


class NetVideoOP {
  static dir: string = '/data/storage/el2/base/haps/entry/cache'
  static fmode: number = fileIo.OpenMode.CREATE | fileIo.OpenMode.READ_WRITE
  static VideoFormat = 'mp4'
  // static toCachePath(fname: string): string {
  //   return `${NetVideoOP.dir}/${fname}.${NetVideoOP.ImageFormat}`
  // }

  // 下载视频到内存
  static async downVideo(url: string): Promise<http.HttpRequest> {
    let ins: http.HttpRequest = http.createHttp()
    ins.requestInStream(url, (err,code)=>{
      console.log(`downVideo err: ${err}, ${code}`)
    })
    return ins
  }

  // 把视频片段保存到沙箱
  static async save(data: ArrayBuffer, filename: string, context: Context, offset: number=0) {
    console.log(`save start...`)

    let path: string = `${NetVideoOP.dir}/${filename}.mp4`
    let f = fileIo.openSync(path, NetVideoOP.fmode)
    fileIo.writeSync(f.fd, data, {offset: offset})
    fileIo.close(f.fd)

    console.log(`save ok...`)
  }
}