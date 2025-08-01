import { componentSnapshot } from '@kit.ArkUI'
import { image } from '@kit.ImageKit'
import fileIo from '@ohos.file.fs'
import { buffer } from '@kit.ArkTS'
import { BusinessError } from '@kit.BasicServicesKit'
import { photoAccessHelper } from '@kit.MediaLibraryKit'


async function getSnapshot(): Promise<ArrayBuffer> {
  // pixel截图，编码成png格式的buffer
  let buffer: ArrayBuffer = new ArrayBuffer(1)
  try {
    let pixel = componentSnapshot.getSync('root', {scale: 1, waitUntilRenderFinished: true})
    let imgPacker = image.createImagePacker()
    buffer = await imgPacker.packToData(pixel, {format: 'image/png' ,quality: 100})
  } catch(err) {
    console.log(`buffer err: ${err}`)
  }

  console.log(`getSnapshot end`)
  return buffer
}


function save_image_buffer(buffer: ArrayBuffer, format: string='png'): string {
  // 保存到文件系统
  let cachedir: string = getContext().cacheDir
  let mode = fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE
  let path = `${cachedir}/snap${Date.now()}.${format}`

  let f = fileIo.openSync(path, mode)
  fileIo.writeSync(f.fd, buffer)
  fileIo.closeSync(f)

  console.log(`save image end, dir: ${path}`)
  return path
}


function read_image_to_buffer(fullpath: string): ArrayBuffer {
  let mode = fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE
  let f = fileIo.openSync(fullpath, mode)
  let buffer = new ArrayBuffer(209 * 183)  // 只能提前指定buffer大小吗？
  fileIo.readSync(f.fd, buffer)
  return buffer
}


async function buffer_yaSuo(buffer: ArrayBuffer): Promise<ArrayBuffer> {
  // buffer解码成pixel，然后重新编码buffer时压缩
  let buffer_new = new ArrayBuffer(2)
  try {
    let pixel = image.createPixelMapSync(buffer, {size: {width: 209, height:183}})  // from GRA_8888 to RGBA_8888
    let packer = image.createImagePacker()
    buffer_new = await packer.packToData(pixel, {format: 'image/png' ,quality: 100})
  } catch (err) {
    console.log(`buffer_yaSuo err: ${JSON.stringify(err)}`)
  }
  console.log(`buffer_yaSuo end`)
  return buffer_new
}


function see_image_info(fullpath: string){
  // todo 咋读到undefined
  let imgSrouce = image.createImageSource(fullpath)  // 仅支持沙箱路径
  imgSrouce.getImageInfo((err, info)=>{
    console.log(`source err: ${err}`)
    console.log(`sourceFormat: ${info.pixelFormat}`)
  })
}


// --------------------------------------------------


function resource2cache() {
  // 本地图片保存
  // todo 从svg保存png，能保存，但文件系统打开显示`format problem`
  let mode = fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE
  getContext().resourceManager.getMediaContent($r('app.media.book').id, 0)
    .then((arr)=>{
      let file = fileIo.openSync(`${getContext().cacheDir}/test.png`, mode)
      fileIo.writeSync(file.fd, arr.buffer)
    })
  console.log(`resource2cache end`)
}


// --------------------------------------------------


async function saveButtonClick(buffer: ArrayBuffer) {
  // todo 安全控件使用，保存到媒体库
  let helper = photoAccessHelper.getPhotoAccessHelper(getContext())
  try {
    let uri: string = await helper.createAsset(photoAccessHelper.PhotoType.IMAGE, 'png')
    // let f = fileIo.openSync(uri, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE)  // todo ? 是不是不用create，上面create这里仅打开？
    let f = fileIo.openSync(uri, fileIo.OpenMode.READ_WRITE)  // todo ? 是不是不用create，上面create这里仅打开？
    fileIo.writeSync(f.fd, buffer)
    fileIo.closeSync(f.fd)  // todo 不关闭的话，不能立即在图库看到图片，需要等关闭应用。

    console.log(`saveButton end`)
  } catch (e) {
    console.log(`saveButtonClick err: ${JSON.stringify(e)}`)
  }
}


async function gogogo() {
  // todo 1 压缩后还是马赛克
  // let buffer = await getSnapshot()
  // let fullpath = save_image_buffer(buffer, 'jpeg')

  let buffer2 = await getSnapshot()
  let fullpath2 = save_image_buffer(buffer2, 'png')  

  // let buffer_read = read_image_to_buffer(fullpath)
  // let buffer_2 = await buffer_yaSuo(buffer_read)  // todo 直接用上面的buffer提示我ImageSource错误。
  // let path_2 = save_image_buffer(buffer_2)


  // todo 2 本地图片保存
  // resource2cache()


  // todo 3 保存图片到媒体库

}


@Entry
@Component
struct Conponent_snapshot {
  build() {
    Column(){
      Column(){
        Image($r('app.media.heart_fill')).width(50)
        Text('起来').fontSize(32)
      }
      .id('root')
      .padding(8)
      .backgroundColor(Color.Green)
      .onClick(()=>{
        gogogo()
      })

      // 安全控件
      SaveButton({text: SaveDescription.SAVE})
        .onClick(async (event: ClickEvent, result: SaveButtonOnClickResult, error?: BusinessError<void>)=>{
          if(result == SaveButtonOnClickResult.SUCCESS) {
            console.log('click SaveButton success')

            let buffer = await getSnapshot()
            saveButtonClick(buffer)
          }
        })
    }
  }
}