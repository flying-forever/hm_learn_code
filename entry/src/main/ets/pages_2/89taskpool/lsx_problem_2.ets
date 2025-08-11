/*
* todo 如果异步锁的代码是在@Current中，会被优先调度吗？
 */

import { ArkTSUtils, taskpool } from '@kit.ArkTS';

@Sendable
class myNumber {
  count: number = 0
  clock1: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock()

  public changeNum(num:number = 1) {
    console.log('1 changeThree enter...')
    this.clock1.lockAsync(() => {
      console.log('2 changeThree lockAsync...')
      this.count += num
      console.log('3 changeThree res：', this.count)
    },ArkTSUtils.locks.AsyncLockMode.EXCLUSIVE)
  }

  public changeNumPromise(num:number = 1): Promise<void> {
    // console.log('1 changeNumPromise enter...')
    return new Promise((ok, no)=>{
      this.clock1.lockAsync(() => {
        // console.log('2 changeNumPromise lockAsync...')
        this.count += num
        ok()
      },ArkTSUtils.locks.AsyncLockMode.EXCLUSIVE)
    })
  }
}



@Concurrent
async function taskFunc(number: myNumber) {
  let timeSleep = async (s: number = 1000): Promise<void>=>{
    return new Promise((resolve, reject)=>{
      setTimeout(()=>{
        resolve()
      }, s)
    })
  }
  let forSleep = async (count: number = 123456): Promise<void>=>{
    return new Promise((resolve, reject)=>{
      for(let i=0; i<count; i++) { let x = i; }
      resolve()
    })
  }

  for(let i=0;i<1000;i++) {
    // await timeSleep(1)       // 可以恢复锁的调度
    // await forSleep(123456)   // 无法恢复锁的调度
    // number.changeNum(1)

    await number.changeNumPromise(1)
    console.log('4 我是taskFunc:' + number.count.toString())
  }
}


@Entry
@Component
struct Lsx_Problem_2 {
  @State message: string = 'Hello World111';
  myNum: myNumber = new myNumber()
  aboutToAppear(): void {
    let task3=new taskpool.Task (taskFunc, this.myNum)
    taskpool.execute(task3,taskpool.Priority.HIGH)
  }

  build() {
    Row() {
      Column() {
        Text(this.message)
        Button('你好')
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {

          })
      }
      .width('100%')
    }
    .height('100%')
  }
}