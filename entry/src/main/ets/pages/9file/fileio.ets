import { fileIo as fs } from '@kit.CoreFileKit'

@Entry
@Component
struct Fileio {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    let context = getContext()
    let d: string = context.cacheDir
    let file: fs.File = fs.openSync(`${d}/jerry.txt`, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
    fs.writeSync(file.fd, 'before you go?', {offset: 0, length: 14})

    let content: ArrayBuffer = new ArrayBuffer(100)
    fs.read(file.fd, content)

    fs.closeSync(file.fd)
  }

  build() {
    Column(){
      Text('Hello World')
    }
  }
}