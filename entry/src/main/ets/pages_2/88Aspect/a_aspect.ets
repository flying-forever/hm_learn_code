/*
* todo 简介：埋点，可以运行时改变行为？
* todo 注意struct的build方法会提示找不到。
 */

import { JSON, util } from '@kit.ArkTS';


@Entry
@Component
struct A_aspect {
  @State message: string = 'Dog:';
  changeMessage(){
    this.message += ' bark'
  }
  build() {
    Column(){
      Text(this.message).onClick(()=>{
        this.changeMessage()
      })
    }
  }
}


setTimeout(()=>{
  console.log(`setTimeout ok...`)
  util.Aspect.addBefore(A_aspect, 'changeMessage', false, (instance: A_aspect)=>{
    instance.message += ' 狗叫'
    console.log('before the Hello World')
    // console.log(`${JSON.stringify(instance)}`)
  })
}, 5000)


// todo 篡改系统库的方法。如果新方法中要使用原方法，应该在回调外部保存一份。（我之前从回调内instance取来保存，还是递归）
let mathRandom = Math.random
util.Aspect.replace(Math, 'random', true, (instance: Math) =>{
  // console.log(`实例信息：${JSON.stringify(instance)}`)  // 啥也没有
  let f: Function = mathRandom
  return f() * 10
})


function f_aspect(){
  let x = [Math.random(), Math.random(), Math.random()]
  console.log(`随机数：${x}`)
}


f_aspect()


