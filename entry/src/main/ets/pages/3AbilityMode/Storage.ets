
// interface Storage {
//   key: string
// }
// let s: Storage = {key: '小白'}
export let ls = new LocalStorage()
ls.setOrCreate('key', 'Key')
