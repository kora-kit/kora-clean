package dev.brick.brick_clean

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import java.time.YearMonth
import java.time.format.TextStyle
import java.util.Locale

class ReviewWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        render(context, manager, ids)
    }

    companion object {
        fun render(context: Context, manager: AppWidgetManager, ids: IntArray) {
            if (ids.isEmpty()) return
            val views = views(context, ReviewWidgetStore.read(context))
            for (id in ids) manager.updateAppWidget(id, views)
        }

        private fun views(context: Context, figures: ReviewWidgetFigures?): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.review_widget)
            val now = YearMonth.now()
            val current = figures?.takeIf { YearMonth.of(it.year, it.month) == now }
            val resources = context.resources
            if (current == null) {
                views.setTextViewText(R.id.widget_title, resources.getString(R.string.widget_neutral_title))
                views.setTextViewText(R.id.widget_left, resources.getString(R.string.widget_neutral_message))
                views.setViewVisibility(R.id.widget_reviewed, View.GONE)
                views.setViewVisibility(R.id.widget_streak, View.GONE)
                views.setOnClickPendingIntent(R.id.widget_root, open(context, null))
                return views
            }
            val month = now.month.getDisplayName(TextStyle.FULL_STANDALONE, Locale.getDefault())
            views.setTextViewText(R.id.widget_title, month)
            views.setTextViewText(
                R.id.widget_left,
                resources.getQuantityString(R.plurals.widget_left, current.left, current.left),
            )
            views.setTextViewText(
                R.id.widget_reviewed,
                resources.getQuantityString(R.plurals.widget_reviewed, current.reviewed, current.reviewed),
            )
            views.setTextViewText(
                R.id.widget_streak,
                resources.getQuantityString(R.plurals.widget_streak, current.streak, current.streak),
            )
            views.setViewVisibility(R.id.widget_reviewed, View.VISIBLE)
            views.setViewVisibility(R.id.widget_streak, View.VISIBLE)
            views.setOnClickPendingIntent(R.id.widget_root, open(context, current))
            return views
        }

        private fun open(context: Context, figures: ReviewWidgetFigures?): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
                if (figures != null) {
                    data = Uri.parse("brickclean://app/review/month-${figures.year}-${figures.month}/all")
                }
            }
            return PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }
    }
}
