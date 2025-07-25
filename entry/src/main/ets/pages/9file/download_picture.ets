import { fileIo, fileIo as fs, statfs } from '@kit.CoreFileKit'
import { BusinessError } from '@kit.BasicServicesKit'
import { http } from '@kit.NetworkKit'

let context = getContext()
let cache_dir: string = context.cacheDir


async function load_draw() {
  let res: http.HttpResponse = await http.createHttp().request('https://ts4.tc.mm.bing.net/th/id/OIP-C.-yunHKHDnlbDLZXFYuvUqwHaE8?r=0&rs=1&pid=ImgDetMain&o=7&rm=3')
  let f = fs.openSync(`${cache_dir}/pic_${Date.now()}.jpg`, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
  fs.writeSync(f.fd, res.result as ArrayBuffer)
  fs.closeSync(f.fd)
  console.log('load ok')
}

async function gogogo(){
  load_draw()
}

@Entry
@Component
struct download_pic {

  aboutToAppear(): void {
    gogogo()
  }

  build() {
    Column(){
      Text('Hello World')
    }
  }
}