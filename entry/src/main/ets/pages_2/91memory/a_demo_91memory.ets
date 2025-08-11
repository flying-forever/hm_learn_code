import { LRUCacheUtil } from './a_lru_cache';


@Entry
@Component
struct A_demo_91memory {
  @State message: string = 'Hello World';
  aboutToAppear(): void {
    setTimeout(()=>{
      this.go()
    }, 100)
  }
  go(){
    let ch = LRUCacheUtil.getInstance()
    ch.putCache('1', 'hello')
    console.log(`容量：${ch.getCapacity()}, 获取：${ch.getCache('1')}`)
    ch.putCache('2', 'world')
    ch.putCache('3', 'world')
    console.log(`获取：${ch.getCache('1')}`)
    ch.putCache('4', 'world')
    console.log(`获取：${ch.getCache('1')}`)
    ch.putCache('5', 'world')
    ch.putCache('6', 'world')
    ch.putCache('7', 'world')
    ch.putCache('8', 'world')
    console.log(`获取：${ch.getCache('5')}`)  // 太久没用，变成undefined
    console.log(`获取：${ch.getCache('1')}`)  // 太久没用，变成undefined
  }
  build() {
    Column(){
      Text(this.message)
    }
  }
}