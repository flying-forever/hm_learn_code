interface AAAA {
  name: string,
  age: number
  // f(): void
  f: ()=>void
}

class BBBB implements AAAA {
  name: string = 'bb'
  age: number = 0

  constructor(name:string) {
    this.name = name
  }
  f(){
    console.log('调用BBBB的f')
  }
}

@Entry
@Component
struct t03 {
  build() {
    Column() {
      Text('hello')
    }
  }
  aboutToAppear(): void {
    let aa: AAAA = {
      name: 'aa',
      age: 1,
      f:()=>{
        console.log('我传入的方法')
      }
    }
    let b = new BBBB('bbbbb')
    aa.f()

    let aa_json = JSON.stringify(aa)
    console.log(aa_json)
    let aa_huilai = JSON.parse(aa_json) as AAAA
    console.log('获取属性', aa_huilai.name)
    // aa_huilai.f()  // todo 接口序列化后丢失方法

    let bb_json = JSON.stringify(b)
    console.log(bb_json)
    let bb_hui = JSON.parse(bb_json) as BBBB
    console.log('获取属性b', bb_hui.name)
  }
}