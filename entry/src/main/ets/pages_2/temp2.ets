// import {} from './temp3'

@Entry
@Component
struct Temp2 {
  aboutToAppear(): void {
    // for(let i=0; i< 1234567; i++){
    //   let y:number = i + 9
    //   console.log('hello')
    // }
  }
  build() {
   Column(){
      Text('长列表')
      List(){
        ForEach(Array.from({length: 1000}), (item: string, i: number)=>{
          ListItem(){
            Text(`hello ${i}`)
          }
        })
      }
   }
  }
}