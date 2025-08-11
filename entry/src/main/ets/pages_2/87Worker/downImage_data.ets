import { http } from '@kit.NetworkKit';
import { fileIo } from '@kit.CoreFileKit';
import image from '@ohos.multimedia.image';
import { JSON } from '@kit.ArkTS';


export let img_list: string[] = [
  'https://sns-avatar-qc.xhscdn.com/avatar/63896acf9cd275d6e92d8bca.jpg',
  'https://sns-avatar-qc.xhscdn.com/avatar/1040g2jo30u00hslmkoe0407bna3hji6r7amf53o',
  'https://sns-avatar-qc.xhscdn.com/avatar/654ca7075bc17f00019cf218.jpg',
  'https://sns-avatar-qc.xhscdn.com/avatar/1000g2jo2n6qrsj4jo0605p3ro593orafsk0eis0',
  'https://sns-avatar-qc.xhscdn.com/avatar/6540ac8a11557fc364f5aa83.jpg',
  'https://sns-avatar-qc.xhscdn.com/avatar/65debeab4eabfff265c20188.jpg',
  'https://sns-avatar-qc.xhscdn.com/avatar/1000g2jo2qns269gji0005p53udd486fkkjl6q3g',
  'https://sns-avatar-qc.xhscdn.com/avatar/1040g2jo30sk6lp8tk05g5oj3cllk1ph2js2vtpo',
  'https://sns-avatar-qc.xhscdn.com/avatar/5c973892ab65af0001194315.jpg',
  'https://sns-avatar-qc.xhscdn.com/avatar/652d08b327f43d57947f5438.jpg',
]


export class NetImageOP {
  static dir: string = getContext().cacheDir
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


  // 2 根据图片名，检查图片是否在沙箱
  static async checkImage(fname: string): Promise<boolean>{
    let result = await fileIo.access(NetImageOP.toCachePath(fname))

    console.log(`checkImage完成: result: ${result}`)
    return result
  }


  // 3 从沙箱加载图片
  static async loadImage_2(fname: string): Promise<PixelMap> {
    // todo [成功] 改用ImageSource方式读取缓存文件——成功
    let source: image.ImageSource = image.createImageSource(NetImageOP.toCachePath(fname))
    let a: PixelMap = source.createPixelMapSync({
      editable: true,
      desiredPixelFormat: image.PixelMapFormat.RGBA_8888,
    })

    console.log(`loadImage_2完成，pixelMap比特大小：${a.getPixelBytesNumber()}},
      \n 颜色空间：${JSON.stringify(a.getColorSpace())}`)
    return a
  }
}


export function tryf(func: Function): void {
  try{
    return func()
  }catch (e){
    console.log(`${func.name}错误：${e}`)
  }
}
