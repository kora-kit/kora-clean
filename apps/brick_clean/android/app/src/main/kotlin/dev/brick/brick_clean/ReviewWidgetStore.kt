package dev.brick.brick_clean

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context

data class ReviewWidgetFigures(
    val year: Int,
    val month: Int,
    val left: Int,
    val reviewed: Int,
    val streak: Int,
)

object ReviewWidgetStore {
    const val CHANNEL = "dev.brick.brick_clean/home_widget"
    private const val PREFERENCES = "brick_clean_widget"
    private val KEYS = listOf("year", "month", "left", "reviewed", "streak")

    fun publish(context: Context, figures: Map<*, *>?) {
        val editor = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE).edit().clear()
        if (figures != null) {
            for (key in KEYS) {
                val value = (figures[key] as? Number)?.toInt() ?: continue
                editor.putInt(key, value)
            }
        }
        editor.apply()
        val manager = AppWidgetManager.getInstance(context)
        val ids = manager.getAppWidgetIds(ComponentName(context, ReviewWidgetProvider::class.java))
        ReviewWidgetProvider.render(context, manager, ids)
    }

    fun read(context: Context): ReviewWidgetFigures? {
        val preferences = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
        if (KEYS.any { !preferences.contains(it) }) return null
        return ReviewWidgetFigures(
            year = preferences.getInt("year", 0),
            month = preferences.getInt("month", 0),
            left = preferences.getInt("left", 0),
            reviewed = preferences.getInt("reviewed", 0),
            streak = preferences.getInt("streak", 0),
        )
    }
}
