import { http } from '@kit.NetworkKit';
import { fileIo } from '@kit.CoreFileKit';
import image from '@ohos.multimedia.image';
import { JSON } from '@kit.ArkTS';


export let ImageUrl = 'https://ts1.tc.mm.bing.net/th/id/R-C.987f582c510be58755c4933cda68d525?rik=C0D21hJDYvXosw&riu=http%3a%2f%2fimg.pconline.com.cn%2fimages%2fupload%2fupc%2ftx%2fwallpaper%2f1305%2f16%2fc4%2f20990657_1368686545122.jpg&ehk=netN2qzcCVS4ALUQfDOwxAwFcy41oxC%2b0xTFvOYy5ds%3d&risl=&pid=ImgRaw&r=0'
export let ImageName = 'lc'
export let ImageFormat = 'jpeg'


export function tryf(func: Function): void {
  try{
    return func()
  }catch (e){
    console.log(`${func.name}错误：${e}`)
  }
}


export class PreImageOP {
  static dir: string = getContext().cacheDir
  static path: string = `${PreImageOP.dir}/${ImageName}.${ImageFormat}`
  static fmode: number = fileIo.OpenMode.CREATE | fileIo.OpenMode.READ_WRITE


  // 1 下载图片到沙箱
  static async downImage(){
    // a 网络请求获取数据
    let imgRes = await http.createHttp().request(ImageUrl)
    let x = imgRes.result as ArrayBuffer

    // b 保存到目录
    let f = fileIo.openSync(PreImageOP.path, PreImageOP.fmode)
    fileIo.writeSync(f.fd, x)
    fileIo.closeSync(f.fd)

    console.log(`downImage完成，path：${PreImageOP.path}`)
  }


  // 2 检查图片是否在沙箱
  static async checkImage(pathInCache: string): Promise<boolean>{
    let result = await fileIo.access(PreImageOP.path)

    console.log(`checkImage完成: result: ${result}`)
    return result
  }


  // 3 把图片加载到内存
  static async loadImage(): Promise<PixelMap> {
    // todo [失败] 先fileIo读ArrayBuffer，然后image.createPixelMapSync，显示为马赛克
    let pack = image.createPixelMapSync(new ArrayBuffer(1), {size: {height: 1, width: 1}})
    try{
      // a 文件信息
      let f = fileIo.openSync(PreImageOP.path, PreImageOP.fmode)
      let size: number = fileIo.statSync(f.fd).size

      // b 读取
      let buffer = new ArrayBuffer(size)
      fileIo.readSync(f.fd, buffer)

      // c 解码
      pack = image.createPixelMapSync(buffer, {
        size: {height: 160, width: 256},
      })

      // c-2 解码
      // let opts: image.InitializationOptions = {
      //   editable: true, pixelFormat: image.PixelMapFormat.RGBA_8888,
      //   size: { height: 160, width: 256 } ,
      // }
      // pack = image.createPixelMapSync(buffer, opts)


      console.log(`loadImage 系统文件大小：${size}, 创建pixelMap大小：${pack.getPixelBytesNumber()}`)
      return pack
    } catch (e) {
      console.log(`${e}`)
    }
    return pack
  }


  static async loadImage_2(): Promise<PixelMap> {
    // todo [成功] 改用ImageSource方式读取缓存文件——成功
    let source: image.ImageSource = image.createImageSource(PreImageOP.path)
    let a: PixelMap = source.createPixelMapSync({
      editable: true,
      desiredPixelFormat: image.PixelMapFormat.RGBA_8888,
    })

    console.log(`loadImage_2完成，pixelMap比特大小：${a.getPixelBytesNumber()}},
      \n 颜色空间：${JSON.stringify(a.getColorSpace())}`)
    return a
  }
}