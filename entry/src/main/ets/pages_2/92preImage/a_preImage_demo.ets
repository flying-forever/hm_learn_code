import { promptAction, router } from '@kit.ArkUI';
import { JSON } from '@kit.ArkTS';
import {PreImageOP, ImageUrl, ImageName, ImageFormat, tryf} from './a_modle'


@Entry
@Component
struct Ademo_preImage {
  @State message: string = '图片预加载';

  aboutToAppear(): void {
    tryf(()=>{this.go()})
  }

  async go(){
    await PreImageOP.downImage()
    let have: boolean = await PreImageOP.checkImage(ImageName)
    if(have) {
      let img: PixelMap = await PreImageOP.loadImage()
      AppStorage.setOrCreate('img', img)

      let img2: PixelMap = await PreImageOP.loadImage_2()
      AppStorage.setOrCreate('img2', img2)

      promptAction.showToast({message: 'pixelMap保存到AppStorage了'})
    }
  }

  build() {
    Column(){
      Text(this.message).fontSize(32)
      Text('我跳').onClick(()=>{
        // router.pushNamedRoute({name: 'B_preImage'})
        router.pushUrl({url: '/pages_2/92preImage/b_preImage'.slice(1)})
      })
    }
  }
}

