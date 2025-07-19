/*
  Provide的值可以初始化传给Provide，但是不会绑定了，仅用于初始化。
 */
@Entry
@Component
struct A {
  @Provide('x') x: number = 99
  build() {
    Column({space: 5}){
      Text(`A:${this.x}`)
      B()
      E({jasd: this.x})
    }
  }
}

@Component
struct B {
  build(){
    C()
  }
}

@Component
struct C {
  @Consume('x') x: number
  build(){
    Column(){
      Text(`C:${this.x}`).onClick(()=>{
        this.x += 1
      })
      D({y: this.x})
    }
  }
}

@Component
struct D {
  @Link y: number
  build(){
    Text(`D:${this.y}`).onClick(()=>{
      this.y += 2
    })
  }
}

@Component
struct E {
  @Provide('z') jasd: number = 0
  build(){
    Text(`E:${this.jasd}`).onClick(()=>{
      this.jasd += 2
    })
  }
}

