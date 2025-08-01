import { common } from '@kit.AbilityKit';
import util from '@ohos.util';
import ThingsModel from './ThingsModel';
import { tasks } from '../resources/defaultTasks'
import { fileIo } from '@kit.CoreFileKit';

export default class TodoListModel {
  things: Array<ThingsModel> = [];

  constructor(things: Array<ThingsModel>) {
    this.things = things;
  }

  async loadTasks(context: common.UIAbilityContext) {
    // todo 从对象读数据
    let x: ThingsModel[] = JSON.parse(tasks)
    this.things = x

    // todo 原代码
    // let getJson = await context.resourceManager.getRawFileContent('defaultTasks.json');
    // let textDecoderOptions: util.TextDecoderOptions = { ignoreBOM: true };
    // let textDecoder = util.TextDecoder.create('utf-8', textDecoderOptions);
    // let result = textDecoder.decodeToString(getJson, { stream: false });
    // this.things = JSON.parse(result);

    // todo 从相对目录文本文件读数据：失败，找不到文件。
    // try{
    //   let y: string = fileIo.readTextSync('../resources/defaultTasks.json')
    //   console.log(y)
    //   this.things = JSON.parse(y)
    // }catch (e) {
    //   console.log(`loadTasks err: ${e}`)
    // }
  }
}