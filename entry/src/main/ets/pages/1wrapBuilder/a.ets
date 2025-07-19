let builderMap: Map<string, object> = new Map()
export default builderMap;

@Builder function A(text: string){
  Text('A' + text)
}
@Builder function B(text: string){
  Text('B' + text)
}

builderMap.set("A", wrapBuilder<[string]>(A))
builderMap.set("B", wrapBuilder<[string]>(B))
