export class myBasicSource<T> implements IDataSource{
  protected list: T[] = []
  listeners: DataChangeListener[] = []

  constructor(_list: T[]) {
    this.list = _list
  }

  totalCount(): number {
    return this.list.length
  }

  getData(index: number): T {
    return this.list[index]
  }

  // todo 只被调用了一次，也就是说监听器列表中只有一个监听器。
  registerDataChangeListener(listener: DataChangeListener): void {
    // console.log(`没有实现`)
    if (this.listeners.indexOf(listener) < 0) {
      console.info('add listener');
      this.listeners.push(listener);
    }
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    // console.log(`没有实现`)
    const pos = this.listeners.indexOf(listener);
    if (pos >= 0) {
      console.info('remove listener');
      this.listeners.splice(pos, 1);
    }
  }

  notifyAdd(i: number){
    this.listeners.forEach((value: DataChangeListener, index: number, array: DataChangeListener[])=>{
      value.onDataAdd(i)
    })
  }
}
