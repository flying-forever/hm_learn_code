import { emitter } from '@kit.BasicServicesKit'
import { fileIo } from '@kit.CoreFileKit'
import { http } from '@kit.NetworkKit'
import { common } from '@kit.AbilityKit'
import { taskpool } from '@kit.ArkTS'

class progress {
  receiveSize: number = 0
  totalSize: number = 0
}

@Entry
@Component
struct Vedio {
  context=this.getUIContext().getHostContext() as common.UIAbilityContext
  myProgress1 = new progress()
  @State pg1: number = 0
  @State pg2: number = 0
  @State pg3: number = 0
  @State pg4: number = 0
  @State pg5: number = 0

  httpList: string[] = [
    'http://vodpub6.v.news.cn/yqfbzx-original/20230818/20230818bd5de7446029436cb41e0ff2c37e1c54_606f38a617a746988c4bb396538066dd.mp4',
    'http://flv4mp4.people.com.cn/videofile7//pvmsvideo/2023/6/29/DangWang-LiuYuanYuan_73783a6224527dc7b5448ded2f8de997_ms_hd.mp4',
    'http://1400174353.vod2.myqcloud.com/d1db0086vodtranscq1400174353/ecd7c16d5285890816910419633/v.f30.mp4',
    'https://recordcdn.quklive.com/upload/vod/user1587016609771948/1754451384079344/1/video.mp4'
  ]

  build() {
    Column() {
      Row() {
        Progress({ value: 24, total: 100, type: ProgressType.Linear }).value(this.pg1)
      }

      Row() {
        Progress({ value: 24, total: 100, type: ProgressType.Linear }).value(this.pg2)
      }

      Row() {
        Progress({ value: 24, total: 100, type: ProgressType.Linear }).value(this.pg3)
      }

      Row() {
        Progress({ value: 24, total: 100, type: ProgressType.Linear }).value(this.pg4)
      }

      Row() {
        Progress({ value: 24, total: 100, type: ProgressType.Linear }).value(this.pg5)
      }

      Button('开始下载')
        .onClick(() => {
          emitter.on('dataReceiveProgress', (progressData) => {
            let data = progressData.data as object
            this.myProgress1.receiveSize = data['rec']
            this.myProgress1.totalSize = data['to']
            console.log('进度' + this.myProgress1.receiveSize)
          })
          // taskpool.execute(startLoad,)
          startLoad(this.context)
        })

    }
  }
}

function startLoad(context:Context) {
  let MyData: ArrayBuffer = new ArrayBuffer(0)
  let httpReqqust = http.createHttp()
  httpReqqust.requestInStream('https://recordcdn.quklive.com/upload/vod/user1587016609771948/1754451384079344/1/video.mp4',
    (err, data) => {
    })
  httpReqqust.on("headerReceive", (header) => {
  })
  httpReqqust.on("dataReceive", (data) => {
    const newRes = new ArrayBuffer(MyData.byteLength + data.byteLength);
    const resView = new Uint8Array(newRes);
    resView.set(new Uint8Array(MyData));
    resView.set(new Uint8Array(data), MyData.byteLength);
    MyData = newRes;
    console.log('数据接收' + MyData.byteLength)
  })
  httpReqqust.on('dataEnd', () => {
    let file=fileIo.openSync(`${context.cacheDir}/test.mp4`)
    fileIo.writeSync(file.fd, MyData);
    fileIo.closeSync(file.fd);
    console.info('No more data in response, data receive end'+MyData.byteLength);
  });
  httpReqqust.on("dataReceiveProgress", (progress) => {
    let eventData: emitter.EventData = {
      data: {
        rec: progress.receiveSize,
        to: progress.totalSize
      }
    };
    emitter.emit('dataReceiveProgress', eventData);
  })
}

function saveToSx() {

}
