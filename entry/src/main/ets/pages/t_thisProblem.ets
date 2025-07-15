/*
  它不知道你处于同一个组件内。
  * 这个函数(getName)也可能是别人传入的。
 */
@Entry
@Component
struct T1 {
  @State name: string = 'hello'

  aboutToAppear(): void {
    console.log('aboutToAppear')
    this.getName(() => {this.printThisName()})
    this.getName(this.printThisName)
  }
  getName(func: ()=>void){
    func()
  }
  printThisName(){
    console.log('hello: ', this.name)
  }
  build(){
  }
}