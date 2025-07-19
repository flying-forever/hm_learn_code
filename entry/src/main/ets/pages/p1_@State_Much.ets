interface SheHui{
  family:Family
}
interface Family{
  name:string
  father:Father
}
interface Father{
  name:string
  son:Son
}
interface Son{
  name:string
  toy:Toy
}
interface Toy{
  name:string
}



@Entry
@Component
struct TestBuilder{
  // todo 邪修：嵌套@State完成嵌套修改
  @State toy:Toy = {name:'小熊玩具'}
  @State son:Son = {name:'大头儿子',toy:this.toy}
  @State father:Father = {name:'小头爸爸',son:this.son}
  @State family:Family = {name:'围裙妈妈家',father:this.father}
  @State shehui:SheHui = {family:this.family}

  build() {
    Column(){

      TEST({family:this.family})
      TEST(this.shehui)

      Button('Entry内修改')
        .onClick(()=>{
          this.shehui.family.name = '阿里巴巴'
          this.shehui.family.father.name = '京东'
          this.shehui.family.father.son.name = '淘宝'
          this.shehui.family.father.son.toy.name = '电商'
        })

    }
  }
}

@Builder
function TEST(SHEHUI:SheHui){
  Column(){
    Text(SHEHUI.family.name)
    Text(SHEHUI.family.father.name)
    Text(SHEHUI.family.father.son.name)
    Text(SHEHUI.family.father.son.toy.name)
    Button('builder内修改')
      .onClick(()=>{
        // todo 直接修改family会报错，但观测只有两层。蛋壳模型。
        // todo 传引用，修改会同步到父组件。
        // SHEHUI.family = {name: 'a', father: {name: 'b', son: {name:'c', toy:{name:'d'}}}}
        SHEHUI.family.name = '光头强的小木屋'
        SHEHUI.family.father.name = '强子他爹'
        SHEHUI.family.father.son.name = '光头强'
        SHEHUI.family.father.son.toy.name = '电锯'
      })
  }
}