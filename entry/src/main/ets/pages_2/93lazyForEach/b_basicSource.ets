export class ObservedBasicSource<T> implements IDataSource{
  protected list: BSList<T> = new BSList()

  constructor(_list: T[]) {
    this.list = new BSList<T>(..._list)
  }

  totalCount(): number {
    return this.list.list.length
  }

  getData(index: number): T {
    return this.list.list[index]
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    console.log(`没有实现`)
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    console.log(`没有实现`)
  }
}

@ObservedV2
class BSList<T> {
  @Trace list: T[] = []
  constructor(...items: T[]) {
    this.list = items
  }
  push(...items: T[]){
    this.list.push(...items)
  }
}