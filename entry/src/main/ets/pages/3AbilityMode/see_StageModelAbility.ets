import { AbilityStage, Want } from '@kit.AbilityKit';


export default class MyAbilityStage extends AbilityStage {
  // todo 在指定实例模式下，根据所返回的string类型来决定是否返回新的还是之前的
  onAcceptWant(want: Want): string {
    if (want.abilityName === 'EntryAbility') {
      // 返回的字符串KEY标识为自定义拼接的字符串内容
      if (want.parameters) {
        return `SpecifiedAbilityInstance_${want.parameters.instanceKey}`;
      }
    }
    return 'MyAbilityStage';
  }
  onCreate(): void {
    console.log('MyAbilityStage onCreate创建了')
  }
}