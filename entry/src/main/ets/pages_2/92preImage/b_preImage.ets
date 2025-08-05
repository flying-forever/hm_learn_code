import {PreImageOP, ImageUrl, ImageName, ImageFormat} from './a_modle'

@Entry
@Component
export struct B_preImage {
  @State message: string = 'Hello World';
  @StorageLink('img') img: PixelMap | undefined = undefined
  @StorageLink('img2') img2: PixelMap | undefined = undefined
  aboutToAppear(): void {
    console.log(`从AppStorage获取PixelMap大小，img1: ${this.img?.getPixelBytesNumber()}, img2: ${this.img2?.getPixelBytesNumber()}`)
  }
  build() {
    Column({space: 10}){
      Text('图片').fontSize(32)
      Text('img')
      Image(this.img).height(100)
      Text('img2')
      Image(this.img2).height(100)
      Text('img file')
      // todo 正常显示，直接给Image传入文件
      Image(`file://${getContext().cacheDir}/${ImageName}.${ImageFormat}`).width(100)
    }
  }
}