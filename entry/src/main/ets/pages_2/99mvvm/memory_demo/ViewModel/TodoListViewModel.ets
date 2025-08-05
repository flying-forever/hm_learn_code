import ThingsViewModel from "./ThingsViewModel";
import { common } from "@kit.AbilityKit";
import TodoListModel from "../Model/TodoListModel";

@Observed
export class ThingsViewModelArray extends Array<ThingsViewModel> {
}

@Observed
export default class TodoListViewModel {
  @Track isChoosen: boolean = true;
  @Track things: ThingsViewModelArray = new ThingsViewModelArray();

  async loadTasks(context: common.UIAbilityContext) {
    // 先从Model拿到数据
    let todoList = new TodoListModel([]);
    await todoList.loadTasks(context);

    // 然后把Model数据转换成ViewModel
    for(let thing of todoList.things) {
      let thingsViewModel = new ThingsViewModel();
      thingsViewModel.updateTask(thing);
      this.things.push(thingsViewModel);
    }
  }

  chooseAll(): void {
    for(let things of this.things) {
      things.isFinish = this.isChoosen;
    }
    this.isChoosen = !this.isChoosen;
  }
}