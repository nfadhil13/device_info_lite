package com.example.device_info_lite

import io.flutter.plugin.common.EventChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class DummyHandler(
    val scope : CoroutineScope
) : EventChannel.StreamHandler {

    override fun onListen(
        arguments: Any?,
        events: EventChannel.EventSink?
    ) {
        scope.launch {
            for(i in 1..5) {
                withContext(Dispatchers.IO) {
                    delay(1000)
                }
                events?.success(i)
            }
        }
    }

    override fun onCancel(arguments: Any?) {

    }


    suspend fun download(onChange : (Int) -> Unit) {
        for(i in 1..5) {
            delay(1000)
            onChange(i);
        }
    }
}