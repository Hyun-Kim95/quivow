package com.quivow.quivow_app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import org.json.JSONObject

class QuivowHomeWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        appWidgetIds.forEach { widgetId ->
            appWidgetManager.updateAppWidget(widgetId, buildViews(context))
        }
    }

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        requestUpdate(context)
    }

    companion object {
        private const val PREFS_FILE = "FlutterSharedPreferences"
        private const val SNAPSHOT_KEY = "flutter.quivow_widget_snapshot_v1"

        fun requestUpdate(context: Context) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val component = ComponentName(context, QuivowHomeWidgetProvider::class.java)
            val ids = appWidgetManager.getAppWidgetIds(component)
            if (ids.isEmpty()) return
            ids.forEach { id ->
                appWidgetManager.updateAppWidget(id, buildViews(context))
            }
        }

        private fun buildViews(context: Context): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.quivow_home_widget)
            val raw = context.getSharedPreferences(PREFS_FILE, Context.MODE_PRIVATE)
                .getString(SNAPSHOT_KEY, null)
            val snapshot = parseSnapshot(raw)

            val label = snapshot.optString("label", "D+0")
            val remaining = snapshot.optInt("remainingDays", 42)
            val message = snapshot.optString("widgetMessage", "")

            views.setTextViewText(R.id.widgetLabel, label)
            views.setTextViewText(R.id.widgetRemaining, "남은 ${remaining}일")
            views.setTextViewText(
                R.id.widgetMessage,
                if (message.isBlank()) "오늘도 차분히 이어가요" else message
            )

            val launchIntent = Intent(context, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                launchIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widgetRoot, pendingIntent)
            return views
        }

        private fun parseSnapshot(raw: String?): JSONObject {
            return try {
                if (raw.isNullOrBlank()) JSONObject() else JSONObject(raw)
            } catch (_: Exception) {
                JSONObject()
            }
        }
    }
}
