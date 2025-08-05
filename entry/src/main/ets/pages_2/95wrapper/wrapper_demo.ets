import { JSON } from '@kit.ArkTS'

// todo 1 类装饰器处理拿到名字还能干什么呢？
// todo 带参数的装饰器则多套一层
function Sealed(o: Function) {
  console.log(`run Sealed`)
  console.log(`${JSON.stringify(o)}`)
  console.log(`name: ${o.name}`)
}

// 定义一个装饰器工厂函数，接收参数
function Sealed2(param: string) {
  console.log(`@Sealed2:: with param ${param}`);
  // 返回实际的类装饰器
  return (target: Function) => {
    console.log(`@Sealed2 class: ${target.name}`);
  };
}

// todo 执行顺序：Sealed2的外层 -> Sealed -> Sealed2的里层
@Sealed2('hello world')
@Sealed
class WA {
  name: string = 'hello'
}


// todo 2 函数装饰器，可以修改函数行为。貌似只能装饰方法，不允许装饰全局函数
function MyDescriptor(target: Object, key: string, descriptor: PropertyDescriptor) {
  console.log(`@MyDescriptor::${key}`)
  const originalMethod: Function = descriptor.value

  descriptor.value = (...args: Object[]) => {
    // 获取被装饰方法的名称、入参、返回值
    console.log(`Calling ${target.constructor.name} method ${key} with argument: ${args}`)
    const result: Object = originalMethod(...args)
    console.log(`Method ${key} returned: ${result}`)
    return result
  }

  return descriptor
}


@Entry
@Component
struct Wrapper_demo {
  @State message: string = 'Hello World';

  @MyDescriptor
  wf(){
    console.log('wf...')
    return 'wfEnd...'
  }

  aboutToAppear(): void {
    this.wf()
  }

  build() {
    Text(this.message)
  }
}