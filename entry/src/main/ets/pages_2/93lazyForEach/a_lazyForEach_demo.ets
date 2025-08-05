import { People, PeopleSource } from './a_dataSource';

@Entry
@Component
struct A_lazyForEach {

  @State message: string = 'A_lazyForEach';
  source: PeopleSource = new PeopleSource([
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 2, 'jerry', 2),
  ])

  build() {
    Column(){
      Text(this.message).fontSize(32)
      List({space: 10}){
        LazyForEach(this.source, (it: People, i: number)=>{
          ListItem(){
            Column({space: 5}){
              Row(){
                Text(`${it.name}`)
                Text(`${it.age}`)
              }
              Row(){
                Text(it.dog.name)
                Text(`${it.dog.age}`)
              }
            }.onClick(()=>{
              this.source.pushData(new People('点击', 3, 'tom', 4))
            })
          }
        })
      }
    }
  }
}

