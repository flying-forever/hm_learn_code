import { titleVM, TitleVM } from "../vm/TitleVM"

@Component
export struct Title {
  d: TitleVM = titleVM
  build() {
    Column(){
      Text(this.d.text).onClick(()=>{
        this.d.changeText('@')
      })
    }
  }
}