/*
* todo 简介
* todo 1 以request字符串精准通知指定线程
* todo 2 循环定时器让@Sendable触发UI更新
 */

import { ArkTSUtils, JSON, taskpool } from '@kit.ArkTS';

@Concurrent
function notifyAll(name: string) {
  ArkTSUtils.locks.ConditionVariable.request(name).notifyAll();
}

@Concurrent
async function waitFor(name: string, index:number) {
  await ArkTSUtils.locks.ConditionVariable.request(name).waitFor(300000).then(() => {
    console.log(`TaskPool Thread WaitFor: success ${index}`);
  });
}

@Concurrent
async function waitForJerry(name: string, jerry: Jerry) {
  await ArkTSUtils.locks.ConditionVariable.request(name).waitFor(1000).then(() => {
    console.log(`TaskPool Thread waitForJerry: success`);
    setInterval(()=>{
      jerry.age += 1
      jerry.name += 'Tom'
    }, 1000)
  });
}

@Entry
@Component
struct HuanXing {
  @State message: string = 'Hello World';
  jerry = new Jerry()
  @State jerry2: Jerry2 = new Jerry2(this.jerry)
  aboutToAppear(): void {
    setInterval(()=>{
      this.jerry2 = new Jerry2(this.jerry)
    }, 100)
    // this.
  }
  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            // 创建conditionVariable对象

            // 将实例conditionVariable传递给wait线程
            // taskpool.execute(waitFor, 'a',1);
            // taskpool.execute(waitFor, 'b',2);
            // taskpool.execute(waitFor, 'b',4);
            // taskpool.execute(waitFor, 'c',3);
            //
            // taskpool.execute(notifyAll, 'b');

            taskpool.execute(waitForJerry, '123', this.jerry);
          })

        Text(`${JSON.stringify(this.jerry2)}`)
      }
      .width('100%')
    }
    .height('100%')
  }
}


@Sendable
class Jerry {
  name: string = 'jerry'
  age: number = 0
}

class Jerry2 {
  name: string = 'jerry'
  age: number = 0
  constructor(x: Jerry) {
    this.name = x.name
    this.age = x.age
  }
}
