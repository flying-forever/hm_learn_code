
@Entry
@Component
struct WrapBuilderPage {
  o: A = new A(1, new B(1, new C(1, '小王')) )
  oo: AA = {x: 1, c: new B(1, new C(1, '大王'))}

  build() {
    Column(){
      Text(this.o.c.c.x.toString())
      Text(this.o.c.c.name)
        .onClick(()=>{
          this.o.c.c.name += '帅'
        })

      Button('change c object').onClick(()=>{
        this.o.c.c = new C(this.o.c.c.x + 2, '小张')
      })
      Button('change c x').onClick(()=>{
        this.o.c.c.x = this.o.c.c.x - 1  // ui不刷新
      })
      Divider()

      Text(this.oo.c.c.name)
        .onClick(()=>{
          this.oo.c.c.name += '帅'
        })
    }
  }
}

class A{
  x: number = 1
  c: B
  constructor(x: number = 1, c: B) {
    this.x = x
    this.c = c
  }
}

interface AA{
  x: number
  c: B
}

@ObservedV2
class B{
  x: number = 2
  @Trace c: C
  constructor(x: number, c:C) {
    this.x = x
    this.c = c
  }
}

@ObservedV2
class C{
  x: number = 3
  @Trace name: string = '小王'
  constructor(x: number, name: string) {
    this.x = x
    this.name = name
  }
}
