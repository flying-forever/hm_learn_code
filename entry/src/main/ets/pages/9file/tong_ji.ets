import { fileIo as fs, statfs } from '@kit.CoreFileKit'
import { BusinessError } from '@kit.BasicServicesKit'

let context = getContext()
let cache_dir: string = context.cacheDir


function create_files() {
  let mode = fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE
  let s1 = 'before you go?'
  let s2 = 'good morning!'

  // 1 创建单个文件
  let file: fs.File = fs.openSync(`${cache_dir}/jerry.txt`, mode)
  let file_: fs.File = fs.openSync(`${cache_dir}/jerry2.txt`, mode)
  fs.writeSync(file.fd, s1)
  fs.writeSync(file_.fd, s1)

  // 2 在目录中创建一个文件
  // todo 如果异步创建目录，后面在目录中创建文件时，可能还没有目录，而报错。
  let dirname = 'onedir'
  fs.mkdirSync(`${cache_dir}/${dirname}`)
  let file2: fs.File = fs.openSync(`${cache_dir}/${dirname}/jerry3.txt`, mode)
  fs.writeSync(file2.fd, s2)
}


 function tong_ji_files() {
  let files = fs.listFileSync(`${cache_dir}`, {
    recursion: false,
    listNum: 0,
    filter: {}
  })
  console.log('cache下文件列表：' ,JSON.stringify(files))

  // 循环统计
  let size: number = 0
  for (let name of files) {
    let stat = fs.statSync(`${cache_dir}/${name}`)
    size += stat.size
  }
  console.log('cache大小统计：', size.toString())


}


async function tong_ji_sys() {
  // todo 都有同步接口，但试试异步的。
  let total_size: number = await statfs.getTotalSize(`${cache_dir}`)
  let free_size: number = await statfs.getFreeSize(`${cache_dir}`)
  let use_size = total_size - free_size
  console.log(`totol:${total_size}, free:${free_size}, use:${use_size}`)
}


function delete_files() {
  let files = fs.listFileSync(`${cache_dir}`, {
    recursion: false,
    listNum: 0,
    filter: {}
  })
  console.log('cache下准备删除：' ,JSON.stringify(files))

  // 循环删除
  for (let name of files) {
    let path = `${cache_dir}/${name}`
    let stat = fs.statSync(path)
    if (stat.isDirectory()) {
      fs.rmdirSync(path)
    } else {
      fs.unlinkSync(path)
    }
  }
  console.log('cache下删除结束')
}


async function gogogo(){
  create_files()
  tong_ji_files()
  await tong_ji_sys()

  console.log('\n--------------------\n')

  delete_files()
  tong_ji_files()
  await tong_ji_sys()
}


@Entry
@Component
struct tong_ji {

  aboutToAppear(): void {
    gogogo()
  }

  build() {
    Column(){
      Text('Hello World')
    }
  }
}