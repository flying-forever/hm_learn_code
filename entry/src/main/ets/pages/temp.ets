import { router } from '@kit.ArkUI'

function foo(x: number): string;            /* 第一个函数定义 */
function foo(x: string): string;            /* 第二个函数定义 */
function foo(x: number | string): string {  /* 函数实现 */
  // console.log(x.toString())
  return x.toString()
}
// console.log('',foo(123))
foo('123')
foo(123)



@Entry
@Component
struct Temp {
  build(){
Column(){
  Button()
    .onClick(()=>{
      foo(20)
      foo('dad')
      router.back(1, {})
    })
}
  }
}