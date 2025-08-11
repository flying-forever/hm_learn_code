import { ErrorEvent, MessageEvents, ThreadWorkerGlobalScope, worker } from '@kit.ArkTS';
import { NetImageOP } from '../pages_2/87Worker/downImage_data';

const workerPort: ThreadWorkerGlobalScope = worker.workerPort;

/**
 * Defines the event handler to be called when the worker thread receives a message sent by the host thread.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessage = (event: MessageEvents) => {
  console.log(`1 worker2 onmessage...`)

  let url: string = event.data

  // todo 失败：显示NetImageOP没有初始化。
  // `ReferenceError: NetImageOP is not initialized`
  NetImageOP.downImage(url).then((save_url: string)=>{
    workerPort.postMessage(save_url)
    console.log(`3 worker2 down end...`)
  })

  console.log(`2 worker2 onmessage end...`)
};

/**
 * Defines the event handler to be called when the worker receives a message that cannot be deserialized.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessageerror = (event: MessageEvents) => {
};

/**
 * Defines the event handler to be called when an exception occurs during worker execution.
 * The event handler is executed in the worker thread.
 *
 * @param event error message
 */
workerPort.onerror = (event: ErrorEvent) => {
};