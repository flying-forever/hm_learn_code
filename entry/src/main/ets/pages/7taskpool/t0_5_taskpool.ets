import { taskpool } from '@kit.ArkTS'


@Concurrent
async function produce(): Promise<number> {
  // console.info('producing...');
  // return Math.random();

  // todo 写成闭包函数。不能访问外部函数获得变量，因为Actor模型店内存隔离吗？
  // todo @Concurrent不能返回一个Promise，只能直接返回变量。它包装成Promise。
  console.info(`producing...`);
  let getnum = (): Promise<number> => {
    let x: number = Math.random()
    console.info(`producing ${x} ...`);

    return new Promise((resolve, reject) => {
      setTimeout(() => {
        resolve(x)
      }, Math.round(x * 1000 * 3))
    })
  }

  let y = await getnum()
  return y
}

function consume(v: number): void {
  console.log(`consume: ${v}`)
}


@Entry
@Component
struct t04_Object_object {
  aboutToAppear(): void {
    // todo 如果使用同一个producer，那么此时Actor模型就和内存共享模型一样了。读写相互等待，变成同步效果。
    // let producer: taskpool.Task = new taskpool.Task(produce)
    for (let i = 0; i < 10; i++) {
      let producer: taskpool.Task = new taskpool.Task(produce)

      taskpool.execute(producer).then((v: Object) => {
        consume(v as number)
      }, (reason: Error) => {
        console.log(`consume ${i} 失败, ${reason}`)
      })
    }
  }

  build() {
    Column() {
      Text('hello')
    }
  }
}