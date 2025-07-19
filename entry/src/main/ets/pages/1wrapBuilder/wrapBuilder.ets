/*
  帮别人看@Builder的更新问题。
 */
@Entry
@Component
struct WrapBuilderPage {

  @State obj:obj_1 = new obj_1('人人人',0)

  build() {
    Column(){
      builderVar.builder(this.obj)
      Divider()
      builderVar.builder({txt_1: this.obj.txt_1, num_1: this.obj.num_1})
      // builderVar.builder({})
      Button('change name')
        .onClick(()=>{
          this.obj.txt_1 = '1'
          this.obj.num_1 = 3
          console.log('',this.obj.txt_1,this.obj.num_1 ,this.obj)
        })
    }
  }
}

interface obj_3 {
  obj: obj_1
}

interface obj_2{
  txt_1:string
  num_1:number
}

class obj_1{
  txt_1:string
  num_1:number
  constructor(text_1:string,number_1:number) {
    this.txt_1 = text_1
    this.num_1 = number_1
  }
}


@Builder
function showText(context:obj_2){
  Text(context.txt_1)
  Text(context.num_1.toString())
}

let builderVar:WrappedBuilder<[obj_2]> = wrapBuilder(showText)