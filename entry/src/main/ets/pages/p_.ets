


@Entry
@Component
struct ParentComponent {
  add: string = 'add'
   // @State parentSelectedDate: Date = new Date('2021-08-08');
   @State dads : app[] =[new app()]
  dad: app = new app()

  build() {
    Column() {
      Text(this.dads[0].shuzu.de.age.toString())
        .onClick(()=>{
          this.dads[0].ddsd()
        })

      Text(this.dads[0].dsd.toString())
      Button('change app.dsd:number').onClick(()=>{
        this.dads[0].dsd += 2
      })

      Divider()
    }
  }
}

@ObservedV2
class app{
  @Trace dsd:number=333
  @Trace count:dddd={
    name : '222',
    age : this.dsd
  }
  @Trace shuzu:dddd1={
    eee: '444',
    de: this.count
  }
  // @Trace shuzu:dddd1=new dddd1('444', this.count)  // 它没变

  ddsd(){
    this.dsd+=1
    console.log("ewqsdad",this.dsd.toString())
  }
}

@ObservedV2
class dddd{
  @Trace name : string = '222'
  @Trace age : number = 11
}

@ObservedV2
class dddd1{
  @Trace eee: string = '222'
  @Trace de: dddd = new dddd()
  // constructor(eee: string, de: dddd) {
  //   this.eee = eee
  //   this.de = de
  // }
}