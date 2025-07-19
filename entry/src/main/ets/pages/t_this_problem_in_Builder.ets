// let a: string[] = ['a', 'b']
// let b: string[] = a
// console.log((a === b) + '')
// let c: string[] = [...a]
// console.log((a === c) + '')

let c: string = '1'


@Entry
@Component
struct T1 {
  @State label: string = 'world'
  @Builder y(){
    Text(this.label).fontColor(Color.Green).onClick(()=>{
      this.label += 'y'
    })
  }
  build(){
    Column({space: 20}){
      Text('change entry label').onClick(()=>{
        this.label += 'x'
      })
      T2({x: ()=>{this.y()}})
      T2({x: this.y})  // 点击修改子组件
      Text('entry: ' + this.label)
    }
  }
}

@Component
struct T2 {
  @State label: string = 'hello'
  @Builder defaultx(){Text('default')}
  @BuilderParam x: ()=>void = this.defaultx
  build(){
    Column({space: 20}){
      this.x()
      Text('child: ' + this.label)
    }
  }
}