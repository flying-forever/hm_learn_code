import { taskpool } from '@kit.ArkTS'

// sort
// 1. 输入数组
// 2. 指定数值时间后苏醒
// todo 改进方法：根据最大/最小数，自动控制排序时间。

@Concurrent
async function produce(xin: number): Promise<number> {

  let getnum = (x: number): Promise<number> => {
    console.info(`producing: ${x}`);
    return new Promise((resolve, reject) => {
      setTimeout(() => {
        resolve(x)
      }, Math.round(x * 1000))
    })
  }

  let y = await getnum(xin)
  return y
}

class Sorter {
  static async sort(nums: number[]) {
    let r_nums: number[] = []
    let waits: Promise<void>[] = []

    for (let num of nums) {
      let producer: taskpool.Task = new taskpool.Task(produce, num)  // todo 参数由代理传入
      let p: Promise<void> = taskpool.execute(producer).then((v: Object)=>{
        r_nums.push(v as number)
        console.log(`ok: ${v}`)
      })
      waits.push(p)
    }

    await Promise.all(waits)
    return r_nums
  }
}


@Entry
@Component
struct t04_Object_object {
  async f(){
    let nums: number[] = [1, 5, 3, 2.1, 4]
    console.log(`排序前：${nums}`)

    let sorted = await Sorter.sort(nums)
    console.log(`排序后：${sorted}`)
  }

  aboutToAppear(): void {
    this.f()
    console.log('hello, world')
  }

  build() {
    Column() {
      Text('hello')
    }
    .width('100%').height('100%')
    .justifyContent(FlexAlign.Center)
  }
}