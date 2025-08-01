import { AbilityStage, Want } from "@kit.AbilityKit";

// todo 注意是在entryability使用
export class MyAbilityStage extends AbilityStage {
  onAcceptWant(want: Want): string {
    if(want.abilityName == 'EntryAbility'){
      // console.log('AbilityStage: ', JSON.stringify(want.parameters))
      let x = want.parameters?.key
      // todo 以便非指定实例模式时，运行正常
      if (x != undefined){
        console.log(`launch:${x}`)
        return `${want.abilityName}${x}`
      }
    }
    // todo 对其他ability使用单实例模式
    // return want.abilityName ?? 'WhatAbility'

    // todo 多实例
    return `${want.abilityName}${Math.random().toString()}`
  }
}

// todo 此文件中不应导出其他的类
class AStage {
  private static instance: AStage
  key: string
  private constructor(key: string) {
    this.key = key
  }
  public static getInstance(key: string): AStage {
    if(!AStage.instance) {
      console.log('AStage单例：新实例')
      AStage.instance = new AStage(key)
    } else {
      console.log('AStage单例：旧实例')
    }
    return AStage.instance
  }
}

export let a = AStage.getInstance('Key')
export function b(){
  console.log('hellob')
}