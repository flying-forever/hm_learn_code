/*
* todo ImageKnife尝试失败。
 */

import { CacheStrategy, ImageKnife, ImageKnifeComponent } from '@ohos/imageknife';
import { JSON } from '@kit.ArkTS';

let url_Imageknife_pre: string = 'https://ts1.tc.mm.bing.net/th/id/R-C.6f18e58bf3bacbcee226cb76dfc089a3?rik=61%2bMLnhOzFiZOg&riu=http%3a%2f%2fimages.shejidaren.com%2fwp-content%2fuploads%2f2014%2f07%2f085628m6c.jpg&ehk=v1vDvzVgPRc3irw6n%2bs5gF%2b5SEc1uCstErDhRaxqlgE%3d&risl=&pid=ImgRaw&r=0'
let url2_Imageknife_pre: string = 'https://ts1.tc.mm.bing.net/th/id/R-C.8bbf769b39bb26eefb9b6de51c23851d?rik=crTnc5i8A%2b8p7A&riu=http%3a%2f%2fpicview.iituku.com%2fcontentm%2fzhuanji%2fimg%2f202207%2f09%2fe7196ac159f7cf2b.jpg%2fnu&ehk=DYPLVpoNAXLj5qzwgR5vHf9DladFh%2b34s4UcuP3Kn6E%3d&risl=&pid=ImgRaw&r=0'


@Entry
@Component
struct Imageknife_pre {
  @State message: string = 'Hello World';
  async aboutToAppear(): Promise<void> {
    console.log(`aboutToAppear start`)
    this.init()
    console.log(`aboutToAppear end`)
  }

  async init(){
    // await ImageKnife.getInstance().initFileCache(getContext(), 256, 256 * 1024 * 1024)
    try{
      ImageKnife.getInstance().preLoadCache(url2_Imageknife_pre).then((v)=>{
        console.log(`预加载图片到：${v}`)
      }).catch((e:object)=>{
        console.log(`${JSON.stringify(e)}`)
      })
    }catch (e){
      console.log(`${e}`)
    }
  }

  build() {
    Column(){
      ImageKnifeComponent({
        imageKnifeOption: {
          loadSrc: url_Imageknife_pre,
          placeholderSrc: $r("app.media.heart"),
          errorholderSrc: $r("app.media.heart_fill"),
          objectFit: ImageFit.Auto,
          progressListener: (progress)=>{
            console.log(`进度:${progress}`)
          },
          writeCacheStrategy: CacheStrategy.Default,
          onLoadListener: {
            onLoadFailed: (err, request)=>{
              ImageKnife.getInstance().reload(request)
              // ImageKnife.getInstance().preload()
            }
          }
        }
      }).width(200).height(200)
    }
  }
}