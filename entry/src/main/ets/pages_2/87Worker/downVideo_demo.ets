import { PreImageOP } from '../92preImage/a_modle';
import { JSON, MessageEvents, worker } from '@kit.ArkTS';
import { img_list, NetImageOP } from './downImage_data';
import { emitter } from '@kit.BasicServicesKit';
import { promptAction } from '@kit.ArkUI';
import { http } from '@kit.NetworkKit';

let videos: string[] = [
  'https://vdept3.bdstatic.com/mda-rh98eejrjnj18kjf/cae_h264/1754805816756074996/mda-rh98eejrjnj18kjf.mp4?v_from_s=hkapp-haokan-nanjing&auth_key=1754974716-0-0-223d4fa38adb8f34250ea99d260b178b&bcevod_channel=searchbox_feed&cr=0&cd=0&pd=1&pt=3&logid=3516676667&vid=9382752393597851228&klogid=3516676667&abtest=',
  'https://vdept3.bdstatic.com/mda-rh98eejrjnj18kjf/cae_h264/1754805816756074996/mda-rh98eejrjnj18kjf.mp4?v_from_s=hkapp-haokan-nanjing&auth_key=1754974716-0-0-223d4fa38adb8f34250ea99d260b178b&bcevod_channel=searchbox_feed&cr=0&cd=0&pd=1&pt=3&logid=3516676667&vid=9382752393597851228&klogid=3516676667&abtest=',
  'https://vdept3.bdstatic.com/mda-rh98eejrjnj18kjf/cae_h264/1754805816756074996/mda-rh98eejrjnj18kjf.mp4?v_from_s=hkapp-haokan-nanjing&auth_key=1754974716-0-0-223d4fa38adb8f34250ea99d260b178b&bcevod_channel=searchbox_feed&cr=0&cd=0&pd=1&pt=3&logid=3516676667&vid=9382752393597851228&klogid=3516676667&abtest=',
  'https://vdept3.bdstatic.com/mda-rh98eejrjnj18kjf/cae_h264/1754805816756074996/mda-rh98eejrjnj18kjf.mp4?v_from_s=hkapp-haokan-nanjing&auth_key=1754974716-0-0-223d4fa38adb8f34250ea99d260b178b&bcevod_channel=searchbox_feed&cr=0&cd=0&pd=1&pt=3&logid=3516676667&vid=9382752393597851228&klogid=3516676667&abtest=',
  'https://vdept3.bdstatic.com/mda-rh98eejrjnj18kjf/cae_h264/1754805816756074996/mda-rh98eejrjnj18kjf.mp4?v_from_s=hkapp-haokan-nanjing&auth_key=1754974716-0-0-223d4fa38adb8f34250ea99d260b178b&bcevod_channel=searchbox_feed&cr=0&cd=0&pd=1&pt=3&logid=3516676667&vid=9382752393597851228&klogid=3516676667&abtest=',
]

@Entry
@Component
struct DownVideo_demo {
  @State message: string = '用Worker下载视频';
  @State getP_s: number[] = [0, 0, 0, 0, 0]  // 进度条显示的宽度
  @State allP_s: number[] = [0, 0, 0, 0, 0]
  @State receive_size: number[] = [0, 0, 0, 0, 0]  //
  @State all_size: number[] = [0, 0, 0, 0, 0]

  aboutToAppear(): void {
    this.go_worker_s('../../workers/worker_video', 0)
    this.go_worker_s('../../workers/worker_video', 1)
    this.go_worker_s('../../workers/worker_video', 2)
    this.go_worker_s('../../workers/worker_video', 3)
    this.go_worker_s('../../workers/worker_video', 4)
  }

  go_worker_s(worker_path: string = '../../workers/worker_3', index: number) {
    // 1 启动线程
    let w = new worker.ThreadWorker(worker_path)
    emitter.emit('sendContext', {data: getContext()})

    w.onmessage = (event) => {
      let info: http.DataReceiveProgressInfo = event.data
      console.log(`宿主接收info：${JSON.stringify(info)}`)
      this.getP_s[index] = info.receiveSize / info.totalSize * 250
      this.allP_s[index] = 250

      this.receive_size[index] = Math.round(info.receiveSize / 1000)
      this.all_size[index] = Math.round(info.totalSize / 1000)
    }
    w.postMessage(videos[index])
  }


  build() {
    Column({space: 10}) {
      Text(this.message).fontSize(32).fontColor(Color.Orange)
      this.pro(0)
      this.pro(1)
      this.pro(2)
      this.pro(3)
      this.pro(4)
    }.width('100%').height('90%')
  }

  @Builder pro(i: number){
    Row(){
      Text(this.receive_size[i].toString() + 'k')
      Stack(){
        Column().backgroundColor(Color.Red).height(20).width(this.allP_s[i])
        Column().backgroundColor(Color.Green).height(20).width(this.getP_s[i])
      }.alignContent(Alignment.TopStart)
      Text(this.all_size[i].toString() + 'k')
    }.width('100%')
  }
}
