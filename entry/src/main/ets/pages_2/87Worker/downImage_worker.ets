import { PreImageOP } from '../92preImage/a_modle';
import { JSON, MessageEvents, worker } from '@kit.ArkTS';
import { img_list, NetImageOP } from './downImage_data';
import { emitter } from '@kit.BasicServicesKit';
import { promptAction } from '@kit.ArkUI';


@Entry
@Component
struct DownImage_worker {
  @State message: string = '用Worker下载图片';
  @State img_s: string[] = []
  @State img_s_left: string[] = []
  @State img_s_right: string[] = []

  aboutToAppear(): void {
    // this.go()        // 正常下载，但不知道什么时候下载完
    // this.go_get_url('../../workers/worker_2')    // 崩溃，基于上下文获取沙箱目录失败。
    // this.go_get_url('../../workers/worker_3')       // 正常，并在下载完成时拿到url和通知
    this.go_worker_s('../../workers/worker_3')   // 双线程并发下载
  }


  go() {
    // todo 能下载图片到缓存，但是Worker传对象方式不能传异步方法，所以拿不到保存图片完成后的url。不能配合ui显示。
    let url_s = img_list

    // 1 启动线程
    let w1 = new worker.ThreadWorker('../../workers/worker_1')
    w1.registerGlobalCallObject('obj', new DownImageFunc())
    w1.onmessage = (e: MessageEvents) => {
      let url: string = e.data
      this.img_s.push(url)
    }

    // 2 线程下载图片，返回沙箱url
    for (let url of url_s) {
      w1.postMessage(url)
    }
  }


  go_get_url(worker_path: string = '../../workers/worker_3') {
    let url_s = img_list
    let time_s = Date.now()

    // 1 启动线程
    let w = new worker.ThreadWorker(worker_path)
    w.onmessage = (e: MessageEvents) => {
      let url: string = e.data
      this.img_s_left.push(url)

      if (this.img_s_left.length == url_s.length) {
        emitter.emit('img ok')
      }
    }

    // 2 线程下载图片，返回沙箱url
    for (let url of url_s) {
      w.postMessage(url)
    }

    // 3 下载完五张图片后更新UI
    emitter.on('img ok', () => {
      let time_e = Date.now()
      let duration = time_e - time_s
      console.log(`保存的本地url列表：${JSON.stringify(this.img_s)}`)
      promptAction.openToast({ message: `图像下载完成，耗时：${duration} ms` })
    })
  }


  go_worker_s(worker_path: string = '../../workers/worker_3') {
    // todo 在worker文件中导入pages文件中定义的类，显示没有初始化。
    let url_s = img_list
    let time_s = Date.now()

    // 1 启动线程
    let w = new worker.ThreadWorker(worker_path)
    let w_2 = new worker.ThreadWorker(worker_path)
    let onf = (img_s_target: string[]) => {  // 函数工厂
      return (e: MessageEvents) => {
        let url: string = e.data
        this.img_s.push(url)
        img_s_target.push(url)

        if (this.img_s.length == url_s.length) {
          emitter.emit('img ok')
        }
      }
    }
    w.onmessage = onf(this.img_s_left)
    w_2.onmessage = onf(this.img_s_right)

    // 2 线程下载图片，返回沙箱url
    for (let i = 0; i < url_s.length; i++) {
      if (i < 5) {
        w.postMessage(url_s[i])
      } else {
        w_2.postMessage(url_s[i])
      }
    }

    // 3 下载完所有图片后提示完成
    emitter.on('img ok', () => {
      let time_e = Date.now()
      console.log(`保存的本地url列表：${JSON.stringify(this.img_s)}`)
      promptAction.openToast({ message: `图像下载完成，耗时：${time_e - time_s} ms` })
    })
  }


  build() {
    Column() {
      Text(this.message).fontSize(32).fontColor(Color.Orange)
      Row() {
        List({ space: 10 }) {
          ForEach(this.img_s_left, (item: string, index: number) => {
            ListItem() {
              Image(`file://${item}`).width(100)
            }.padding(8).border({ width: 1, radius: 8 })
          })
        }.width('50%').height('95%')

        Column() {
          List({ space: 10 }) {
            ForEach(this.img_s_right, (item: string, index: number) => {
              ListItem() {
                Image(`file://${item}`).width(100)
              }.padding(8).border({ width: 1, radius: 8 })
            })
          }.width('50%').height('95%')
        }

      }
    }
  }
}


class DownImageFunc {
  download: (ImageUrl: string) => void = (ImageUrl: string) => {
    let p: Promise<string> = NetImageOP.downImage(ImageUrl)
  }
}
