import { BParam, GTC, GTC2 } from './global_tc_core';

@Entry
@Component
struct Global_tc_demo {
  @State message: string = 'Hello World';
  gtc2: GTC2 = new GTC2(this.getUIContext())
  gtc3: GTC2 = new GTC2(this.getUIContext())
  param2: BParam = {
    text: 'hello world',
    text3: '换肤',
    cancelTap: ()=>{
      this.gtc2.close(this.getUIContext())
    },
    okTap: ()=>{
      this.gtc3.show(this.getUIContext(), this.param3)
    },
    thirdTap: ()=>{
      console.log(`thirdTap`)
      this.param2.backColor = Math.random() > 0.5 ? Color.Pink : Color.Orange
      this.gtc2.updateContent(this.param2)  // todo 记录：gtc2写成gtc3，导致更新不了。
    }
  }
  param3: BParam = {
    text: 'good morning',
    cancelTap: ()=>{
      this.gtc3.close(this.getUIContext())
    },
    okTap: ()=>{
      this.gtc3.updateCustomerDiaLogConfig(this.getUIContext())
    },
    text2: '移动'
  }

  build() {
    Column(){
      Text(this.message).onClick(()=>{
        this.gtc2.show(this.getUIContext(), this.param2, 10, 100, 100)
      })
    }
  }
}