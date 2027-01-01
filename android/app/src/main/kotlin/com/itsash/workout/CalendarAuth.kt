package com.itsash.workout

import android.app.Activity
import androidx.activity.result.IntentSenderRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.fragment.app.FragmentActivity
import com.google.android.gms.auth.api.identity.AuthorizationRequest
import com.google.android.gms.auth.api.identity.AuthorizationResult
import com.google.android.gms.auth.api.identity.Identity
import com.google.android.gms.common.api.Scope
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class CalendarAuth(private val activity: FragmentActivity) {
    private val client by lazy { Identity.getAuthorizationClient(activity) }
    private var pending: MethodChannel.Result? = null
    private val consent = activity.registerForActivityResult(ActivityResultContracts.StartIntentSenderForResult()) {
        if (it.resultCode != Activity.RESULT_OK) finish(null, "cancelled")
        else runCatching { finish(client.getAuthorizationResultFromIntent(it.data)) }
            .onFailure { finish(null) }
    }

    private fun finish(auth: AuthorizationResult?, code: String = "auth") {
        val reply = pending ?: return
        pending = null
        val token = auth?.accessToken
        if (token.isNullOrBlank()) reply.error(code, "Google authorization unavailable", null)
        else reply.success(token)
    }

    fun attach(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "workout/calendar").setMethodCallHandler { call, result ->
            if (call.method != "authorize") return@setMethodCallHandler result.notImplemented()
            if (pending != null) return@setMethodCallHandler result.error("busy", "Authorization pending", null)
            pending = result
            runCatching {
                val request = AuthorizationRequest.builder().setRequestedScopes(listOf(
                    Scope("https://www.googleapis.com/auth/drive.file"),
                    Scope("https://www.googleapis.com/auth/calendar.events.owned")
                )).build()
                client.authorize(request).addOnSuccessListener { auth ->
                    runCatching {
                        val intent = auth.pendingIntent
                        if (auth.hasResolution() && intent != null)
                            consent.launch(IntentSenderRequest.Builder(intent).build())
                        else finish(auth)
                    }.onFailure { finish(null) }
                }.addOnFailureListener { finish(null) }.addOnCanceledListener { finish(null, "cancelled") }
            }.onFailure { finish(null) }
        }
    }
}
