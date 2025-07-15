/*
* ui监听深度：可以监听对象属性本身的变化，和数组插入、重新赋值元素是一个类型。
 */
interface User {
  age: number
}
interface WrapUser {
  user: User
}

@Entry
@Component
struct T_objectState {
  @State user: User = {age: 1}
  @State list: string[] = ['list:']

  @Builder B(user: User){
    Text(`B age ${user.age}`)
  }
  @Builder C(wrap_user: WrapUser){
    Text(`C age ${wrap_user.user.age}`)
  }

  build() {
    Column(){
      Column(){
        /*
          即使触发了父组件的ui更新，但下面Builder B整个结构仍然被复用了，它一直指向一个user，没有变。
          * 而A、C结构，用`{}`包裹，就都会重新创建对象并传入。
         */
        A({user: this.user})
        this.B(this.user)
        this.C({user: this.user})
      }.onClick(()=>{
        this.user.age += 1
      })

      Column(){
        Text(this.list.join())
      }.margin({top: 20}).onClick(()=>{
        this.list[0] = this.list.length.toString()
        this.list.push('好')  // 插入数组元素触发ui更新
      })
    }
    /*
    ui更新并不会调用onAppear周期。
     */
    .onAppear(()=>{
      console.log('--> 页面T_objectState onAppear')
    })
  }
}

@Component
struct A {
  @Prop user: User
  build() {
    Column(){
      Text(`A age ${this.user.age}`)
    }
  }
}