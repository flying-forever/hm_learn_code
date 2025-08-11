/*
* todo 异步锁，需要锁的任务如果不Promise-resolve阻塞的话，不同异步任务谁先执行是不可预测的。
* todo await一个Promise中的for循环，并不能让锁内代码恢复调度执行。 毕竟@Concurrent中是线程的主代码。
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
    return new Promise(async (resolve, reject)=>{
      for(let i=0; i<count; i++) { let x = i; if(x==50){await ''} }
      console.log(`0 forSleep end...`)
      resolve()
    })
  }

  for(let i=0;i<10;i++) {
    // await timeSleep(1)       // 可以恢复锁的调度
    // await forSleep(123456)   // 无法恢复锁的调度
    // forSleep(123456)
    number.changeNum(1)

    // await number.changeNumPromise(1)
    console.log('4 我是taskFunc:' + number.count.toString())
  }
}


@Entry
@Component
struct Lsx_Problem {
  @State message: string = 'Hello World111';
  myNum: myNumber = new myNumber()
  aboutToAppear(): void {
    let task3=new taskpool.Task (taskFunc, this.myNum)
    taskpool.execute(task3,taskpool.Priority.HIGH)

    // task3=new taskpool.Task (taskFunc, this.myNum)
    taskpool.execute(task3,taskpool.Priority.HIGH)
  }

  build() {
    Row() {
      Column() {
        Text(this.message)
        Button('暂停')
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