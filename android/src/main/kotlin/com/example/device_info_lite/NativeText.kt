package com.example.device_info_lite

import android.content.Context
import android.graphics.Color
import android.view.View
import android.widget.TextView
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class NativeViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as Map<*, *>?;
        return NativeView(context, viewId, creationParams)
    }
}

internal class NativeView(context: Context, id: Int, creationParams: Map<*, *>?) : PlatformView {
    private val textView: TextView

    override fun getView(): View {
        return textView
    }

    override fun dispose() {}

    init {
        textView = TextView(context)
        textView.textSize = extractParams<Double>(creationParams, "fontSize")?.toFloat() ?: 10f
        textView.setBackgroundColor(Color.rgb(255, 255, 255))
        textView.text = extractParams<String>(creationParams, "text")
    }

    inline fun <reified T>extractParams(creationParams: Map<*, *>?, key : String) : T? {
        if(creationParams == null) return null;
        val value = creationParams[key]
        if(value is T) return value;
        return null;
    }


}

//internal class NativeView(context: Context, id: Int, creationParams: Map<*, *>?) : PlatformView {
//    private val textView: TextView = TextView(context)
//
//    override fun getView(): View {
//        return textView
//    }
//
//    override fun dispose() {}
//
//    init {
//        textView.textSize = 10f
//        textView.setBackgroundColor(Color.rgb(255, 255, 255))
//        textView.text = extractText(creationParams);
//    }
//
//    fun extractText(creationParams: Map<*, *>?) : String {
//        if(creationParams == null) return "PARAMS EMPTY"
//        val text = creationParams["text"]
//        if(text is String) return text;
//        return "TEXT IS NOT STRING or NOT FOUND"
//    }
//}