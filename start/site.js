// Visits are counted without cookies and without anything kept in the browser: PostHog's own snippet, and only
// what is written here is sent.
!function(t,e){var o,n,p,r;e.__SV||(window.posthog=e,e._i=[],e.init=function(i,s,a){function g(t,e){var o=e.split(".");2==o.length&&(t=t[o[0]],e=o[1]),t[e]=function(){t.push([e].concat(Array.prototype.slice.call(arguments,0)))}}(p=t.createElement("script")).type="text/javascript",p.crossOrigin="anonymous",p.async=!0,p.src=s.api_host.replace(".i.posthog.com","-assets.i.posthog.com")+"/static/array.js",(r=t.getElementsByTagName("script")[0]).parentNode.insertBefore(p,r);var u=e;for(void 0!==a?u=e[a]=[]:a="posthog",u.people=u.people||[],Object.defineProperty(u,"toString",{configurable:!0,enumerable:!0,writable:!0,value:function(t){var e="posthog";return"posthog"!==a&&(e+="."+a),t||(e+=" (stub)"),e}}),Object.defineProperty(u.people,"toString",{configurable:!0,enumerable:!0,writable:!0,value:function(){return u.toString(1)+".people (stub)"}}),o="init capture register register_once register_for_session unregister unregister_for_session getFeatureFlag getFeatureFlagResult isFeatureEnabled reloadFeatureFlags updateEarlyAccessFeatureEnrollment getEarlyAccessFeatures on onFeatureFlags onSessionId getSurveys getActiveMatchingSurveys renderSurvey canRenderSurvey getNextSurveyStep identify setPersonProperties group resetGroups setPersonPropertiesForFlags resetPersonPropertiesForFlags setGroupPropertiesForFlags resetGroupPropertiesForFlags reset get_distinct_id getGroups get_session_id get_session_replay_url alias set_config startSessionRecording stopSessionRecording sessionRecordingStarted captureException loadToolbar get_property getSessionProperty createPersonProfile opt_in_capturing opt_out_capturing has_opted_in_capturing has_opted_out_capturing clear_opt_in_out_capturing debug".split(" "),n=0;n<o.length;n++)g(u,o[n]);e._i.push([i,s,a])},e.__SV=1)}(document,window.posthog||[]);
const TOKEN = 'phc_uj6fPmEQDoUScK6AGYjv5R5WwCTA9eU6yCYhs3C9CBKs', HOST = 'https://us.i.posthog.com'
if (location.hostname.endsWith('.github.io')) posthog.init(TOKEN, {
  api_host: HOST, defaults: '2026-08-30', persistence: 'memory', person_profiles: 'never', respect_dnt: true,
  autocapture: false, capture_pageleave: false, disable_session_recording: true, disable_surveys: true,
})

for (const el of document.querySelectorAll('[data-got]')) el.addEventListener('click', () => posthog.capture?.('got', { what: el.dataset.got }))

const copy = document.querySelector('.command button'), usual = copy.textContent
copy.addEventListener('click', async () => {
  try { await navigator.clipboard.writeText(document.querySelector('.command code').textContent) }
  catch { return getSelection().selectAllChildren(document.querySelector('.command code')) }
  copy.textContent = copy.dataset.done
  setTimeout(() => { copy.textContent = usual }, 2000)
})

// Sent by itself: the person has to know whether the address has arrived.
const form = document.querySelector('form'), answer = form.querySelector('.answer'), send = form.querySelector('button')
form.addEventListener('submit', async e => {
  e.preventDefault()
  send.disabled = true
  answer.textContent = ''
  const ok = await fetch(HOST + '/i/v0/e/', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({
    api_key: TOKEN, event: 'early_access', distinct_id: crypto.randomUUID(),
    properties: { $set: { email: form.email.value.trim(), lang: document.documentElement.lang } },
  }) }).then(r => r.ok, () => false)
  send.disabled = false
  answer.textContent = ok ? form.dataset.done : form.dataset.failed
  if (ok) form.reset()
})
