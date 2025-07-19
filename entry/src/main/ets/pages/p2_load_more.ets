import { collections } from '@kit.ArkTS'

@Entry
@Component
struct Index {
  sc: Scroller = new Scroller()
  @State arr: string[] = Array.from({ length: 15 })
  build() {
    WaterFlow({ scroller: this.sc }) {
      ForEach(this.arr, (item: string, index: number) => {
        FlowItem() {
          Text(index.toString())
        }
        .width('100%')
        .height(60)
        .backgroundColor('#ff33be8f')

      })
    }
    .rowsGap(5)
    .onScrollIndex((start:number,last: number) => {
      if (last + 5 >= this.arr.length) {

        // this.arr.push(...(Array.from({ length: 10 }) as string[]))

        // todo 1 展开和as string[]的优先级？（不是此问题）
        // this.arr.push(...Array.from({ length: 10 }) as string[])

        // todo 2 无值的空数组，直接赋值可以正常触发更新
        // this.arr = [...this.arr, ...Array.from({ length: 10 }) as string[]]

        // todo 3 无值的空数组，即使用有值的push触发更新，无值部分也不会显示在屏幕上。是id的问题吗？
        // let y: string[] = Array.from({ length: 5 })
        // this.arr.push(...y)
        // this.arr.push('0')

        // todo 4 有值的数组正常触发更新
        // let x = ['0', '0']
        // this.arr.push(...x)

        // todo 5 空字符串正常触发更新
        // let x = ['', '']
        // this.arr.push(...x)

        // todo 6 Array.from({ length: x })的类型是undefined，即使标记为string（绕过了类型检查）.不能触发更新。寻常办法甚至没法把undefined放进string数组。见ArrayLike接口。
        // let y: string[] = Array.from({ length: 10 })
        // let z = y[0]
        // console.log(z, typeof z, typeof this.arr[0])  // undefined
        // this.arr.push(z)

        // todo 7 Array从正经可迭代对象初始化，正常刷新。
        // let x: string[] = Array.from(['', '', ''])
        // this.arr.push(...x)

        // todo N 目前不知道为什么push undefined的数组项就无法渲染。而undefined初始化、重新赋值整个arr，都是正常渲染的。

        console.log('触发', this.arr.length)
      }
    })
  }
}
