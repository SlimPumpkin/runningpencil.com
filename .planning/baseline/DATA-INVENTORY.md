# 데이터 목록 (Data Inventory)

**작성일:** 2026-11-15
**기준:** BASE-03 — 앱 러닝펜슬이 모으고 저장하고 내보내는 개인정보 항목의 필드 단위 목록
**읽는 곳:** Phase 6 삭제 안내, Phase 7 처리방침, Phase 8 약관과 위치약관
**기준 앱 커밋:** 앱 저장소 `running_pencil`의 `1bfa4795` (2026-12-04)

> 이 저장소(`SlimPumpkin/runningpencil.com`)는 **PUBLIC**입니다. `.planning/`은 사이트에 배포되지 않지만 GitHub에서 누구나 봅니다. 그래서 이 목록에는 필드 이름, 컬렉션 이름, 경로와 행 번호만 적고 식별자·비밀·호스트 이름·실제 사용자 데이터 값(uid, 이메일, 좌표, 토큰)은 적지 않습니다 (D-18).
>
> 리전과 설정 값은 dev 프로젝트 기준입니다. prod·stg 프로젝트는 아직 없습니다 (D-08). dev에서 확인한 값은 prod 값이 아니며, 그런 칸에는 「근거: dev」를 붙였습니다.
>
> 이 목록은 데이터가 어디서 와서 어디에 저장되고 어디로 가는지의 사실만 적습니다. 수탁, 제3자 제공, 국외 이전의 법적 구분은 Phase 7이 정했습니다: 07-EVIDENCE 「07-06 처리 근거」.
>
> 본표의 「수탁자」 열에서 Google Firebase·GCP와 네이버클라우드를 수탁자로, 로그인 제공자를 수탁자가 아닌 곳으로 둔 것은 이 목록의 판단이 아니라 `.planning/REQUIREMENTS.md`의 PRIV-03과 `.planning/ROADMAP.md`의 Phase 7 성공 기준 2를 옮긴 것입니다. 그 밖의 받는 곳 가운데 구간 E의 Meta (Facebook SDK)는 Phase 7이 정했습니다: Meta로의 자동 이벤트 전송은 앱에서 끕니다(D-06). 앱 작업(D-07)은 07-08이 앱 커밋 `f2c86631`에서 확인했고, 구간 E의 Facebook SDK 행은 그 사실로 고쳤습니다.
>
> 법률 검토 전 초안입니다.

## 재확인 규칙

앱은 계속 바뀝니다. 이 목록의 행 번호는 모두 기준 앱 커밋 `1bfa4795` 기준입니다 (D-09). 앱 저장소는 작업 트리를 열지 않고 `git -C "$HOME/dv/woody/running_pencil" show <커밋>:<경로>`로 확정 커밋의 파일만 읽습니다.

1. Phase 6, 7, 8을 시작할 때마다 앱 저장소에서 아래 명령을 돌립니다. 경로 자리에는 「근거로 삼은 경로」 목록의 경로를 모두 넣습니다.

   ```bash
   git -C "$HOME/dv/woody/running_pencil" diff 1bfa4795..<새 확정 커밋> -- <근거로 삼은 경로>
   ```

2. 바뀐 파일이 있으면 그 파일을 근거로 삼은 행만 다시 확인해 고칩니다.
3. 고친 뒤 이 머리의 기준 앱 커밋을 앱이 알린 확정 커밋으로 올리고, 행 번호도 새 커밋 기준으로 고칩니다.
4. `config/dev.json`은 앱 저장소가 추적하지 않는 로컬 설정 파일이라 `git diff`에 나오지 않습니다. 재확인 때마다 파일을 직접 다시 엽니다. 이 목록은 그 파일에서 `enabledAuthProviders`와 `emailDelivery` 두 키만 인용합니다. 확정 커밋으로 읽을 수 없는 파일이라 재기준 때는 다시 열지 않습니다 (Phase 08.1 D-14).

2026-11-20 정정 (Phase 6 연구): 기준 커밋 `3afb2085` 시점에 이미 있던 오류(구간 D·G 연결 해제 대상, 구간 C 기록 삭제, 구간 A·H 익명 약관 기록)를 고쳤다. 기준 앱 커밋은 그대로이고, D-05 앱 작업 뒤 재기준은 따로 한다.

재기준 (Phase 6, D-06·D-36): D-05 앱 작업 뒤 앱 커밋 `92e986c3`로 올렸다. 법적 문구는 초안이다 (결정 목록 U2)

- 새 기준은 사용자가 고른 앱 작업 커밋이고(Phase 6 D-36) 재기준한 날의 앱 HEAD가 아니다. 그 뒤 앱 HEAD에 더해진 커밋은 앱의 계획 문서만 바꿨고 근거 경로는 그대로다 (2026-11-26 확인, 06-EVIDENCE 「06-04 앱 사실」).
- 행 번호는 `3afb2085`부터 바뀐 파일의 인용만 다시 찾아 고쳤다. 바뀌지 않은 파일의 행 번호는 그대로다.

남는 데이터 결정 반영 (Phase 6 06-13, D-33): 06-06 사용자 결정과 삭제 안내 기간 문구를 해당 행에 적었다. 기준 앱 커밋은 06-04 재기준 그대로다.

재기준 (Phase 7, D-10): D-07 앱 작업 뒤 사용자가 고른 앱 커밋 `f2c86631`로 올렸다. 운영자 Mac에서만 도는 `tools/course-editor/`는 이용자 데이터를 처리하지 않아 이 목록 범위 밖이다(07-RESEARCH 항목 14)

- 새 기준은 사용자가 고른 앱 작업 커밋이고(07-EVIDENCE `## 07-07 앱 작업 보고`) 재기준한 날의 앱 HEAD가 아니다. 앱 작업 ①~⑤의 사실은 07-08이 이 커밋의 코드에서 확인했다(07-EVIDENCE `## 07-08 앱 사실`). ②의 「바꾼 값이 다음 실행에도 유지됨」은 앱이 실행할 때 SDK를 다시 부르는 것이 아니라 두 SDK가 설정을 스스로 유지하는 것으로, 사용자가 이것을 ② 충족으로 받아들였다(2026-11-30, `accept-sdk`).
- `92e986c3..f2c86631`에서 바뀐 근거 경로는 여섯이다: `android/app/src/main/AndroidManifest.xml`, `docs/guide.md`, `docs/kit-fork.md`, `ios/Runner/Info.plist`, `lib/features/settings/presentation/app_settings_sections.dart`, `lib/l10n/app_ko.arb`. 이 여섯 파일을 가리키는 인용 41곳을 새 커밋에서 같은 내용의 줄로 다시 찾아, 행 번호가 달라진 34곳을 고쳤다. 바뀌지 않은 파일의 행 번호는 그대로다.
- 이 사이에 든 킷 v1.0.0-rc.17 반영(merge)은 로그인 화면·시트의 로그인 이벤트를 앱 함수로 넘기는 자리를 더했다. 그 앱 함수가 비어 있어 새로 모으는 정보는 없다 (`lib/features/auth/presentation/app_login_events.dart:15`). 같은 범위의 `lib`·`functions/src` 변경에 새 Analytics 이벤트나 새 Firestore 컬렉션·필드 쓰기는 없다. 마케팅 스위치는 이미 있던 `termsAccepted.marketing`만 바꾸고, 새 SharedPreferences 키는 분석 스위치 값 하나다(구간 E 「기기 안 설정」).
- `f2c86631` 뒤의 앱 HEAD(`8a37edc6`)에서는 근거 경로 셋(`docs/kit-fork.md`, `infra/router/deploy.sh`, `lib/l10n/app_ko.arb`)이 더 바뀌었다. 파일 이름만 쟀고 이 목록의 사실로 쓰지 않았다. 다음 재기준 때 본다.
- `config/dev.json`의 두 키(`enabledAuthProviders`, `emailDelivery`)는 다시 열어 보니 인용과 같다(18·19행).

처리방침 첫 개정 반영 (quick 261201-b0w, 2026-12-01): 앱 `1f10449c`에서 확인한 LINE 이메일 조건, 완주 판정, 시작 전 출발 확인, 길찾기를 적었다. 고친 자리는 「근거로 삼은 경로」, 구간 B의 LINE 행과 표 아래 불릿, 구간 C의 본표 네 행과 「위치를 읽는 세 시점」 표·불릿, 구간 D의 「카카오맵 길찾기」 행이다. 기준 앱 커밋은 `f2c86631` 그대로이고 재기준은 Phase 08.1에서 한다. 새로 인용한 파일은 두 커밋에서 같고, `firestore.rules`만 바뀌었지만 새로 인용한 줄은 같은 자리에 있다.

처리방침 두 번째 개정 반영 (quick 261201-i2q, 2026-12-01): 앱 `b5374f35`에서 확인한 위치를 받는 방법, 장소 검색, 출발 확인, 출발 지점 번호, 기록을 시작할 때의 첫 위치, 길찾기를 적었다. 고친 자리는 「근거로 삼은 경로」, 「읽는 법」의 출처 예시, 구간 C의 본표 세 행(`runs/{runId}.path`, `runs/{runId}`의 나머지 필드, `active_run.jsonl`)과 「위치를 읽는 세 시점」 표·불릿, 구간 D의 `snapRoute`·`searchPlaces`·「지도 앱 길찾기」 행이다. 기준 앱 커밋은 `f2c86631` 그대로이고 재기준은 Phase 08.1에서 한다. 새로 적은 근거의 파일 가운데 `run_session_notifier.dart`, `directions_uri.dart`, `course_directions_button.dart`, `course_editor_screen.dart`, `place_search_screen.dart`, `pre_start_screen.dart`, `course_detail_panel.dart`는 `f2c86631`과 달라서, 이번에 적은 행 번호는 `b5374f35`에서만 맞다. 같은 날 앱 `049e2f21`에 기록된 Android 실기기 결과를 구간 C의 「기록을 시작할 때의 첫 위치」 불릿과 구간 D의 「지도 앱 길찾기」 행에 더했다. 사이트는 시험하지 않고 앱의 기록만 읽었다.

기록 중 안내 반영 (quick 261201-nr9, 2026-12-01): 앱 `b5374f35`에서 확인한, 기록 중 화면이 받은 위치로 보여 주는 것을 적었다. 고친 자리는 「근거로 삼은 경로」와 구간 C 「위치를 읽는 세 시점」의 「기록 중」 행과 「기록 중 안내」 불릿이다. 기준 앱 커밋은 `f2c86631` 그대로이고 재기준은 Phase 08.1에서 한다. 이번에 인용한 파일 가운데 `app_ko.arb`만 `f2c86631`과 달라서, 이번에 적은 이 파일의 행 번호는 `b5374f35`에서만 맞다.

재기준 (Phase 08.1, D-14): 앱 확정 커밋 `1bfa4795`로 올렸다.

- 새 기준은 앱이 알린 지인 배포 빌드의 확정 커밋이고 재기준한 날의 앱 HEAD가 아니다. 앱 작업 트리는 열지 않고 `git show 1bfa4795:<경로>`로만 읽었다.
- `f2c86631..1bfa4795`에서 바뀐 근거 경로는 38개다(`config/dev.json`을 뺀 「근거로 삼은 경로」 128개 가운데). 이 38개 파일을 가리키는 인용 233곳을 `1bfa4795`에서 같은 내용의 줄로 다시 찾고(같은 줄이 없으면 앞뒤 줄로 정함), 행 번호가 달라진 160곳을 고쳤다. 바뀌지 않은 파일의 행 번호는 그대로다.
- 줄에 적힌 다른 앱 커밋(`1f10449c`, `b5374f35`, `049e2f21`) 기준 인용도 같은 방법으로 옮겼다. 이제 이 목록의 모든 행 번호는 `1bfa4795` 기준이고, 줄에 남은 「앱 `<커밋>` … 확인」은 그 사실을 처음 확인한 기록이다.
- 사실 자체가 바뀌어 같은 줄을 찾지 못한 인용 14곳은 행 번호를 고치지 않았다. 이 인용과 사실이 바뀐 행은 「새 처리 반영 (Phase 08.1)」 기록에서 고친다.
- `config/dev.json`은 확정 커밋으로 읽을 수 없는 파일이라 다시 열지 않았다.

## 근거로 삼은 경로

앱 저장소 기준 경로입니다. 표의 근거 칸과 본문 문장에서 근거로 쓴 경로를 모두 적습니다.

- `firestore.rules`
- `storage.rules`
- `functions/src/auth/identity_index.ts`
- `functions/src/auth/mirror_account_email.ts`
- `functions/src/auth/delete_user_account.ts`
- `functions/src/auth/kakao_custom_token.ts`
- `functions/src/auth/naver_profile_to_custom_token.ts`
- `functions/src/auth/line_custom_token.ts`
- `functions/src/index.ts`
- `functions/src/shared/region.ts`
- `lib/features/auth/data/auth_repository.dart`
- `lib/features/auth/data/kakao_sdk_client.dart`
- `lib/features/auth/data/line_sdk_client.dart`
- `lib/l10n/app_ko.arb`
- `docs/kit-fork.md`
- `config/dev.json`
- `functions/src/running_pencil/cleanup_user_data.ts`
- `functions/src/running_pencil/snap_route.ts`
- `functions/src/running_pencil/search_places.ts`
- `functions/src/running_pencil/region/resolve_region.ts`
- `functions/src/running_pencil/region/on_course_written.ts`
- `functions/src/shared/ncp_maps_params.ts`
- `functions/src/shared/naver_api_hub_params.ts`
- `lib/core/location/location_platform.dart`
- `lib/features/runs/application/run_log_store.dart`
- `lib/features/courses/data/course_repository.dart`
- `android/app/src/main/AndroidManifest.xml`
- `ios/Runner/Info.plist`
- `infra/router/Caddyfile`
- `infra/router/deploy.sh`
- `pubspec.yaml`
- `lib/features/notifications/domain/fcm_token.dart`
- `lib/features/notifications/application/notification_settings_notifier.dart`
- `lib/core/router/auth_guard.dart`
- `lib/core/analytics/analytics_service.dart`
- `lib/core/analytics/analytics_observer.dart`
- `lib/features/onboarding/presentation/onboarding_screen.dart`
- `lib/features/demo/presentation/demo_screen.dart`
- `lib/core/bootstrap.dart`
- `lib/core/auth/provider_id.dart`
- `lib/core/auth/auth_strategies_registry.dart`
- `lib/core/providers/locale_provider.dart`
- `lib/core/providers/theme_provider.dart`
- `lib/features/onboarding/presentation/onboarding_notifier.dart`
- `functions/src/shared/rate_limit.ts`
- `functions/src/shared/client_ip_hash.ts`
- `functions/src/email/email_hash.ts`
- `functions/src/email/send_verification_mail.ts`
- `functions/src/email/send_password_reset_mail.ts`
- `extensions/firestore-send-email.env`
- `lib/core/config/app_config.dart`
- `lib/features/terms/presentation/terms_notifier.dart`
- `lib/core/location/location_service.dart`
- `lib/features/runs/application/run_notification_permission.dart`
- `lib/features/runs/application/tracking_mode_preference.dart`
- `lib/features/courses/application/directions_app_preference.dart`
- `lib/features/home/application/dismissed_announcement.dart`
- `functions/src/auth/lookup_sign_in_methods.ts`
- `infra/router/RUNBOOK.md`
- `docs/guide.md`
- `lib/core/firebase/firebase_options_prod.dart`
- `lib/core/firebase/firebase_options_stg.dart`
- `lib/features/settings/data/disconnect/disconnect_steps.dart`
- `lib/features/settings/data/disconnect/disconnect_step.dart`
- `lib/features/settings/data/disconnect/server_disconnect_step.dart`
- `lib/features/settings/data/disconnect/google_disconnect_step.dart`
- `lib/features/settings/data/disconnect/apple_disconnect_step.dart`
- `lib/features/settings/data/disconnect/naver_disconnect_step.dart`
- `lib/features/settings/data/disconnect/line_disconnect_step.dart`
- `lib/features/settings/presentation/withdrawal_disconnect_notifier.dart`
- `lib/features/runs/data/run_repository.dart`
- `functions/src/running_pencil/user_data_cleanup.ts`
- `functions/src/running_pencil/operator/operator_delete_user_data.ts`
- `functions/src/running_pencil/operator/account_deletion_steps.ts`
- `infra/operator/delete_user_data.mjs`
- `docs/operator-delete-tool.md`
- `functions/src/running_pencil/location_use_records/on_run_written.ts`
- `functions/src/running_pencil/location_use_records/location_use_record.ts`
- `docs/location-use-records.md`
- `lib/features/runs/domain/record_deletion_targets.dart`
- `lib/features/runs/application/record_deleter.dart`
- `lib/features/courses/presentation/_widgets/course_delete_menu_button.dart`
- `lib/features/settings/presentation/app_settings_sections.dart`
- `lib/features/runs/presentation/delete_all_records_setting_row.dart`
- `lib/features/settings/presentation/account_screen.dart`
- `lib/features/settings/presentation/_widgets/danger_zone_section.dart`
- `lib/features/settings/presentation/_widgets/profile_photo_tile.dart`
- `lib/features/settings/presentation/_widgets/profile_photo_sheet.dart`
- `lib/features/courses/presentation/_widgets/course_status_marks.dart`
- `lib/features/courses/presentation/course_detail_screen.dart`
- `lib/features/onboarding/presentation/app_terms_confirmations.dart`
- `lib/features/courses/domain/course_visibility.dart`
- `lib/shared/firestore/firestore_limits.dart`
- `lib/features/privacy/application/analytics_collection_notifier.dart`
- `lib/features/privacy/data/marketing_consent_repository.dart`
- `ios/Runner.xcodeproj/project.pbxproj`
- `lib/features/onboarding/presentation/_widgets/terms_checkbox_group.dart`
- `lib/features/terms/presentation/app_terms_documents.dart`
- `lib/features/auth/presentation/app_login_events.dart`
- `lib/features/runs/domain/run_session_reducer.dart`
- `packages/geo/lib/completion_tracker.dart`
- `packages/geo/lib/sample_filter.dart`
- `packages/geo/lib/completion_policy.dart`
- `lib/features/runs/domain/run_record_builder.dart`
- `lib/features/runs/domain/run_log_replay.dart`
- `lib/features/runs/domain/start_gate.dart`
- `lib/features/runs/application/pre_start_gate.dart`
- `lib/features/runs/presentation/_widgets/pre_start_panel.dart`
- `lib/features/courses/presentation/_widgets/course_directions_button.dart`
- `lib/features/courses/domain/directions_uri.dart`
- `lib/features/courses/application/directions_launcher.dart`
- `lib/features/home/presentation/home_screen.dart`
- `lib/core/remote_config/feature_flag.dart`
- `lib/core/location/location_sample_bus.dart`
- `lib/features/runs/application/run_session_notifier.dart`
- `packages/geo/lib/run_log_meta.dart`
- `lib/features/runs/presentation/pre_start_screen.dart`
- `lib/features/courses/presentation/_widgets/course_detail_panel.dart`
- `packages/geo/lib/directions_target.dart`
- `lib/features/editor/presentation/course_editor_screen.dart`
- `lib/features/editor/presentation/place_search_screen.dart`
- `lib/core/places/functions_place_searcher.dart`
- `pubspec.lock`
- `lib/shared/map/run_location_tracker.dart`
- `lib/shared/map/run_map_view.dart`
- `lib/features/runs/presentation/_widgets/run_stats_panel.dart`
- `lib/features/runs/presentation/_widgets/run_banner_view.dart`
- `lib/features/runs/domain/run_session_policy.dart`
- `lib/features/runs/domain/run_scene_builder.dart`

## 읽는 법

**본표의 열 열 개** (구간 A, C, D, E, F)

- 항목: 필드 하나, 또는 한 덩어리로 다루는 필드 묶음입니다. Firestore 필드는 `컬렉션/{문서}.필드` 꼴로 적습니다.
- 범주: 아래 범주 태그 가운데 하나입니다. 처리방침은 범주로 묶어 쓰고, 이 열로 어느 필드에서 나왔는지 거슬러 올라갑니다.
- 출처: 값이 어디서 오는지입니다 (사용자 입력, 로그인 제공자 응답, 기기의 위치 서비스, 서버 기록 등).
- 목적: 앱이 그 값을 쓰는 곳입니다.
- 저장 위치(리전): 값이 저장되는 서비스와 리전입니다. 저장하지 않고 처리만 하면 처리 위치를 적습니다.
- 수탁자: 값을 저장하거나 처리하는 외부 회사입니다. 법적 성격(수탁인지 제3자 제공인지)은 여기서 정하지 않습니다.
- 국외 이전: 값이 국외에 저장되거나 처리되는지에 대한 사실입니다.
- 보유 기간: 값이 남아 있는 기간입니다.
- 삭제 방식: 탈퇴나 본인 삭제 때 값이 어떻게 지워지는지입니다.
- 근거: 앱 저장소의 파일 경로와 행 번호입니다.

**범주 태그 열 개**

- 계정
- 프로필
- 위치 기록
- 코스
- 뱃지
- 외부 요청
- 기기
- 알림
- 분석·크래시
- 서버 보조

**근거 표기**

- 근거 칸의 앱 저장소 경로는 백틱으로 감싼 저장소 기준 전체 경로이고, 행 번호를 `:` 뒤에 붙입니다 (예: `firestore.rules:54-64`). 파일 전체가 근거이면 경로만 적습니다.
- 근거가 코드가 아니면 종류를 글로 적습니다: 「dev 설정 기록(문서)」(앱 저장소의 운영 문서에 적힌 dev 프로젝트 설정), 「공식 문서: 도메인/경로」, 「미확인」.
- 「근거: 코드」는 값이 코드에 상수로 박혀 있다는 뜻입니다 (예: Cloud Functions 리전 `functions/src/shared/region.ts:2`).
- 「근거: dev」는 dev 프로젝트(설정 파일, 운영 문서)에서 확인한 값이라는 뜻입니다. prod 값이 아닙니다.
- 「근거: dev CLI, YYYY-MM-DD 조회」는 dev 프로젝트를 읽기 전용 CLI(`gcloud`, `firebase`)로 그날 조회한 값이라는 뜻입니다. prod 값이 아닙니다. 구간 H의 근거 종류 칸에는 「dev CLI」로, 근거 칸에는 「dev CLI: 명령 이름 (YYYY-MM-DD)」로 적습니다.

**「미확인」과 「CLI 미확인」**

- 「미확인」: 이번에 확인하지 못한 칸입니다. 빈 칸이 아니라 글자 「미확인」으로 적습니다. 일부만 확인된 칸은 확인된 부분과 미확인 부분을 함께 적습니다.
- 「CLI 미확인」: dev 프로젝트를 읽기 전용 CLI(`gcloud`, `firebase`)로 조회해야 알 수 있는 값입니다. 01-08 계획이 2026-11-15에 조회해 이 표기가 붙어 있던 칸을 모두 채웠습니다 (「CLI 조회 기록」).

## A. 계정·프로필

| 항목 | 범주 | 출처 | 목적 | 저장 위치(리전) | 수탁자 | 국외 이전 | 보유 기간 | 삭제 방식 | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| Firebase Auth 사용자 레코드 (uid, 이메일, 표시 이름, 사진 URL, 연결된 제공자) | 계정 | 로그인 제공자 응답. 재로그인 때 이메일·표시 이름·사진 URL을 제공자 값으로 갱신 | 로그인과 계정 식별 | Firebase Authentication, 미국 (공식 문서) | Google (Firebase·GCP) | 있음. 미국 (Firebase Authentication은 미국 데이터센터에서만 운영, 공식 문서) | 삭제 요청까지. 삭제 뒤 180일 안에 라이브·백업에서 제거 (공식 문서) | 탈퇴 시 `deleteUserAccount`가 Auth 계정을 삭제 | `functions/src/auth/identity_index.ts:64-92`, `functions/src/auth/delete_user_account.ts:291`, 공식 문서: firebase.google.com/support/privacy |
| `users/{uid}.termsAccepted` (맵: `version`, `service`, `privacy`, `marketing`, `acceptedAt`) | 계정 | 가입 때 약관 동의 화면 (사용자 입력). 마케팅 정보 수신은 앱 설정 「설정 → 개인정보 → 마케팅 정보 수신」에서 바꿀 수 있음 (Phase 7 D-08. 정식 회원에게만 보이고 둘러보기에서는 숨음. 스위치는 `marketing` 하나만 바꿈). 온보딩 「상세 보기」는 사이트 처리방침을 엶 (D-33) | 이용약관·처리방침 동의 기록, 마케팅 정보 수신 동의 여부 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 (본인이 지울 수 없음) | 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `firestore.rules:54-64`, `firestore.rules:460`, `functions/src/auth/delete_user_account.ts:325-346`, `firestore.rules:450-454`, `lib/features/privacy/data/marketing_consent_repository.dart:64-69`, `lib/features/settings/presentation/app_settings_sections.dart:46`, `lib/l10n/app_ko.arb:633`, `lib/features/onboarding/presentation/_widgets/terms_checkbox_group.dart:145`, `lib/features/terms/presentation/app_terms_documents.dart:22` |
| `users/{uid}.signUpProviderId` (가입 수단 문자열, 한 번만 기록) | 계정 | 가입 때 앱 또는 Functions가 기록 | 가입 수단 기록 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 (변경·삭제 불가) | 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `firestore.rules:82-90`, `functions/src/auth/identity_index.ts:1117`, `functions/src/auth/delete_user_account.ts:325-346` |
| `users/{uid}.customPhotoUrl` (null 또는 Firebase Storage 다운로드 URL, 2048자 이하) | 프로필 | 사용자가 올린 프로필 사진의 주소 | 직접 고른 프로필 사진 표시 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴 또는 본인 삭제까지 | 본인이 null로 지울 수 있음. 앱 「내 계정」 → 프로필 사진 → 「올린 사진 삭제」(`settingsProfilePhotoRemove`)로 본인이 지울 수 있음. 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `firestore.rules:104-110`, `functions/src/auth/delete_user_account.ts:325-346`, `lib/l10n/app_ko.arb:392`, `lib/features/settings/presentation/_widgets/profile_photo_sheet.dart:95` |
| `users/{uid}.linkedProviders[]` (`providerId`, `providerUserId` 배열) | 계정 | 로그인 제공자 응답의 회원번호 (Functions가 기록) | 한 계정에 여러 로그인 수단 연결 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 | 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `functions/src/auth/identity_index.ts:1106-1124`, `functions/src/auth/delete_user_account.ts:325-346` |
| `users/{uid}.providerLinkedAt` (제공자별 연결 시각 맵) | 계정 | 서버 시각 (Functions가 기록) | 로그인 수단 연결 시각 기록 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 | 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `functions/src/auth/identity_index.ts:1113`, `functions/src/auth/delete_user_account.ts:325-346` |
| `users/{uid}.email`, `users/{uid}.emailVerified` (계정 대표 이메일 사본, 인증 여부) | 계정 | Firebase Auth 레코드와 로그인 토큰에서 복사 (Functions가 기록) | 계정 이메일 표시와 확인 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 | 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `functions/src/auth/mirror_account_email.ts:71-75`, `functions/src/auth/identity_index.ts:1118-1121`, `functions/src/auth/delete_user_account.ts:325-346` |
| `identity_index/{provider}:{providerUserId}` (필드 `firebaseUid`, `provider`, `providerUserId`, `linkedAt`, `lastSeenAt`) | 계정 | 로그인 제공자 회원번호와 서버 시각 (Functions가 기록, 클라이언트 접근 차단) | 제공자 계정과 앱 계정을 잇는 색인 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴까지 | 탈퇴 시 `deleteUserAccount`가 `firebaseUid`가 같은 문서를 모두 삭제 | `functions/src/auth/identity_index.ts:1095-1101`, `firestore.rules:317-319`, `functions/src/auth/delete_user_account.ts:325-346` |
| Storage `users/{uid}/` 아래 프로필 사진 (이미지 형식, 5MB 이하, 본인만 읽기) | 프로필 | 사용자가 고른 사진 (정식 사용자만 올림) | 직접 고른 프로필 사진 | Storage 기본 버킷 `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev CLI, 2026-11-15 조회. 결정 목록 「prod 리전」) | 탈퇴 또는 본인 삭제까지. 지운 객체는 소프트 삭제로 7일 보관 (근거: dev CLI, 2026-11-15 조회) | 탈퇴 시 `deleteUserAccount`가 `users/{uid}/` 아래 객체를 모두 삭제. 실패하면 탈퇴를 멈추고 다시 시도할 수 있음 | `storage.rules:12-19`, `functions/src/auth/delete_user_account.ts:223-227`, `functions/src/auth/delete_user_account.ts:138-145` |
| Email/Password 계정의 이메일·비밀번호 (Firebase Authentication이 보관) | 계정 | 사용자 입력 | 이메일 로그인. 가입 화면 노출 여부는 결정 목록 U5 | Firebase Authentication, 미국 (공식 문서) | Google (Firebase·GCP) | 있음. 미국 (Firebase Authentication은 미국 데이터센터에서만 운영, 공식 문서) | 삭제 요청까지. 삭제 뒤 180일 안에 라이브·백업에서 제거 (공식 문서) | 탈퇴 시 `deleteUserAccount`가 Auth 계정을 삭제 | `lib/features/auth/data/auth_repository.dart:305`, `lib/features/auth/data/auth_repository.dart:368`, `functions/src/auth/delete_user_account.ts:291` |
| 익명 계정 (uid) | 계정 | 익명 로그인 (uid만 받음) | 가입 전 둘러보기. 코스·기록·뱃지 쓰기는 막힘 | Firebase Authentication, 미국 (공식 문서) | Google (Firebase·GCP) | Auth 레코드는 있음. 미국 (공식 문서) | 기한 없음. 익명 계정 자동 정리가 dev에서 꺼져 있음 (근거: dev 설정 기록(문서)) | 탈퇴 메뉴에 갈 수 없음(익명 사용자는 「내 계정」에서 설정으로 되돌려짐, `lib/core/router/auth_guard.dart:265-269`). 자동 정리는 dev에서 꺼져 있음. 자동 정리는 Auth 레코드를 지움 (공식 문서). 자동 정리가 Auth 삭제 트리거 `cleanupUserData`를 부르는지는 미확인 (공식 문서에 없음. 트리거 머리 주석은 Admin 일괄 삭제가 이벤트를 내지 않는다고 적음). 확인한 경로 안에서 앱이 익명 계정의 `users/{uid}` 문서를 쓰는 곳은 찾지 못함(앱 코드). 서버 함수 둘(가입 수단 조회 `lookupSignInMethods`, 비밀번호 재설정 메일 `sendPasswordResetMail`)은 익명 호출을 받고, 불리면 그 uid가 든 호출 횟수 제한 기록(`rate_limits`)을 만듦. 익명 사용자는 회원탈퇴에 갈 수 없어 이 기록은 만료 시각과 TTL 정책으로만 지워짐 (구간 F). Analytics·Crashlytics·Cloud Functions 로그에 붙은 uid는 각 행의 기간을 따름. 앱 문서 `docs/kit-fork.md` 「익명 자동 정리」 절은 MVP 동안 자동 정리를 끈 채 둔다고 적음 (앱 쪽 결정). 이 행의 「코스·기록·뱃지 쓰기는 막힘」과 구간 E `fcmTokens` 행의 「익명 사용자는 쓸 수 없음」 (삭제 안내 둘러보기 문장의 근거, Phase 6 D-33 ①) | `docs/kit-fork.md:514`, `functions/src/running_pencil/cleanup_user_data.ts:12-15`, 공식 문서: firebase.google.com/docs/auth/web/anonymous-auth, `firestore.rules:41-45`, `firestore.rules:349`, `firestore.rules:380`, `firestore.rules:497`, `lib/core/router/auth_guard.dart:265-269`, `lib/features/terms/presentation/terms_notifier.dart:19-24`, `firestore.rules:442-446`, `functions/src/auth/lookup_sign_in_methods.ts:62-63`, `functions/src/auth/lookup_sign_in_methods.ts:121-127`, `functions/src/email/send_password_reset_mail.ts:29-31`, `functions/src/email/send_password_reset_mail.ts:130-137` |

- 클라이언트가 쓸 수 있는 `users/{uid}` 키는 `termsAccepted`, `signUpProviderId`, `customPhotoUrl` 세 개뿐입니다. 나머지 필드는 Functions(Admin SDK)만 씁니다 (`firestore.rules:48-50`).
- `termsAccepted.marketing`으로 마케팅 정보 수신 동의를 받습니다 (`lib/l10n/app_ko.arb:192`). 정식 회원은 앱 설정 「설정 → 개인정보 → 마케팅 정보 수신」에서 이 값을 바꿀 수 있습니다 (`lib/features/privacy/data/marketing_consent_repository.dart:64-69`, Phase 7 D-08). 마케팅 푸시를 실제로 보내는 기능은 확인하지 못했습니다 (「미확인」. 배포된 푸시 함수는 시험용 `sendTestPush`뿐입니다, `functions/src/index.ts:82`). 처리방침에 선택 동의 목적으로 적기로 정했습니다 (결정 목록 N4, Phase 7 D-08).
- 익명 계정 행: 익명 사용자의 약관 동의는 기기 안 `SharedPreferences`에만 저장한다(`lib/features/terms/presentation/terms_notifier.dart:19-24`). 확인한 경로(익명 로그인, 약관 미러, 가입 기록, 프로필 사진, `mirrorAccountEmail`) 안에서는 앱이 익명 계정의 `users/{uid}`를 쓰는 곳을 찾지 못했다. 규칙은 익명의 생성을 허용하므로(`firestore.rules:442-446`) 「쓸 수 있다」와 「앱이 쓴다」를 구분한다. `firestore.rules:41-42` 주석의 30일 삭제는 자동 정리를 켠 경우의 설명이다.
- 「내 계정」 화면 (설정 → 내 계정)에 보이는 항목: 프로필 사진, 표시 이름, 이메일, 가입일, 가입 수단, 연결된 계정. 이메일이 없으면 「-」로 보임. 회원탈퇴는 이 화면 맨 아래 「Danger zone」에 있음 (`lib/features/settings/presentation/account_screen.dart:66`, `lib/features/settings/presentation/account_screen.dart:97`, `lib/features/settings/presentation/account_screen.dart:107`, `lib/features/settings/presentation/account_screen.dart:111`, `lib/features/settings/presentation/account_screen.dart:125`, `lib/features/settings/presentation/account_screen.dart:139`, `lib/features/settings/presentation/account_screen.dart:158`, `lib/features/settings/presentation/account_screen.dart:175`, `lib/features/settings/presentation/account_screen.dart:201`, `lib/features/settings/presentation/_widgets/profile_photo_tile.dart:203`, `lib/features/settings/presentation/_widgets/danger_zone_section.dart:79`, `lib/l10n/app_ko.arb:85-87`, `lib/l10n/app_ko.arb:89-91`, `lib/l10n/app_ko.arb:245`, `lib/l10n/app_ko.arb:348`, `lib/l10n/app_ko.arb:350`, 앱 `92e986c3`). 삭제 요청 메일에 적을 내용과 메일 요청의 대체 본인 확인(Phase 6 D-08·D-30)의 근거
- 가입 때 만 14세 이상 확인 (Phase 7, 결정 목록 U7): 온보딩 약관 동의 묶음에 「만 14세 이상입니다」 필수 체크 행이 있고, 필수 두 개와 이 행을 모두 체크해야 「시작하기」로 넘어간다. 약관 동의를 저장하는 곳(`accept`)은 온보딩 화면 하나다. 그 뒤 바꿀 수 있는 것은 정식 회원의 마케팅 수신 스위치가 `marketing` 하나를 바꾸는 것뿐이다(구간 A, Phase 7 D-08). 소셜 여섯·이메일 가입 모두 약관이 없으면 이 화면으로 온다(라우터: 미인증·온보딩 미시청, 익명, 정식 인증 + 이메일 게이트 통과 + 약관 없음. 이메일 게이트는 이메일이 없는 계정도 통과시킴). 같은 기기에서 익명으로 동의한 뒤 정식 계정으로 바꾸면 기기 안 동의 사본을 계정으로 옮기고 온보딩을 다시 보이지 않는다(그 동의 때 같은 화면에서 이 행을 체크함). 체크 결과는 저장하지 않는다(`termsShape` 다섯 키 그대로) (`lib/features/onboarding/presentation/app_terms_confirmations.dart:35-38`, `lib/features/onboarding/presentation/onboarding_screen.dart:92`, `lib/features/onboarding/presentation/onboarding_screen.dart:112-115`, `lib/features/onboarding/presentation/onboarding_screen.dart:129-130`, `lib/l10n/app_ko.arb:610-611`, `lib/core/router/auth_guard.dart:160-161`, `lib/core/router/auth_guard.dart:196-202`, `lib/core/router/auth_guard.dart:272-297`, `lib/core/router/auth_guard.dart:333-352`, `lib/core/router/auth_guard.dart:596-601`, `firestore.rules:54-64`, 앱 `92e986c3`)

## B. 로그인 제공자별 수신 항목

| 제공자 | 앱이 요청하는 범위 | 서버·앱이 읽는 항목 | 필수/선택 | 근거 |
|---|---|---|---|---|
| 카카오 | OIDC (`serviceTerms`에 `openid`) | ID 토큰의 `sub`, `email`, `email_verified`, `nickname`, `picture` | 필수: 회원번호, 이메일(인증 여부 포함), 닉네임. 선택: 프로필 사진 (Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. 이메일·닉네임·프로필 사진은 사용자가 카카오 콘솔 동의항목에서 읽어 보고함(콘솔 확인 2026-11-28). 회원번호는 동의항목 목록에 보이지 않아 사용자가 「필수」로 정함. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `lib/features/auth/data/kakao_sdk_client.dart:103`, `functions/src/auth/kakao_custom_token.ts:130-144` |
| 네이버 | 프로필 API (`/v1/nid/me`) | `id`, `email`, `nickname`, `profile_image` | 필수: 회원번호, 이메일, 닉네임(콘솔 표시 이름 「별명」). 선택: 프로필 사진(네이버 화면의 「추가」) (Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. 이메일·별명·프로필 사진은 사용자가 네이버 제공 정보 화면에서 읽어 보고함(콘솔 확인 2026-11-28). 회원번호는 화면에 보이지 않아 사용자가 「필수」로 정함. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `functions/src/auth/naver_profile_to_custom_token.ts:37`, `functions/src/auth/naver_profile_to_custom_token.ts:260-265` |
| LINE | `openid`, `profile`, `email` | ID 토큰의 `sub`, `name`, `picture`, `email` | 필수: 회원번호, 이름, 프로필 사진. 이메일: 러닝펜슬이 LINE의 이메일 권한 승인을 받은 뒤, 이용자가 LINE에서 이메일 제공에 동의한 경우에만 받음 (LINE 이메일만 as-is 규칙의 예외(2026-12-01, quick 261201-b0w 결정 2). 이유: 권한이 승인되면 앱 코드를 바꾸지 않아도 이메일이 들어올 수 있어, 승인 전에도 후에도 사실인 조건을 적음. 그 밖의 항목은 Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. 2026-11-28 콘솔 기록(그때 적은 이메일 값은 「지금 받지 않음」): LINE Developers 채널(LINE Login, 개발 중)의 OpenID Connect 「Email address permission」이 Unapplied(권한 미신청)이고, LINE 문서는 email 범위를 권한 신청·승인 뒤에만 쓸 수 있다고 적음. 이 콘솔 상태와 문서를 본 뒤 사용자가 정함. 실제 로그인을 관찰한 결과가 아님. 앱은 `email` 범위를 요청하고 서버는 값이 있으면 읽음(왼쪽 칸). 승인 전후에 모두 맞는 조건을 적었으므로 승인만으로는 이 칸을 고치지 않음. 2026-12-01 신청 결과: prod LINE 채널에서 신청했고 같은 날 「Email address permission」이 Applied로 바뀜(앱 세션이 보내고 사용자가 전달함. 앱 `c98f1e7c`의 기록도 같음. 사이트는 이 콘솔을 보지 않음). LINE 문서는 신청서가 받아들여지면(accepted) Applied가 표시된다고 적고, 앱 세션은 이것을 이 칸의 승인 조건이 충족된 것으로 봄. 2026-11-28에 Unapplied로 본 채널과 같은 채널인지는 확인하지 못함(dev와 prod 채널의 이름이 같음, 앱 기록). 실제 로그인에서 이메일을 받는지는 아직 확인하지 않았고 앱 08-20에서 확인함. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `lib/features/auth/data/line_sdk_client.dart:184`, `functions/src/auth/line_custom_token.ts:135-144`, `functions/src/auth/line_custom_token.ts:135-147`, `functions/src/auth/line_custom_token.ts:184-196`, `functions/src/auth/line_custom_token.ts:232-255` (뒤의 세 곳: 앱 `1f10449c`, 2026-12-01 확인) |
| Facebook | `email`, `public_profile` | 회원번호(제공자 고유 ID. Firebase Authentication 사용자 레코드의 연결된 제공자 정보 `providerData`에 저장), Firebase Auth가 받는 이메일·이름·사진 | 필수: 회원번호, 이름, 프로필 사진. 선택: 이메일 (Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. Meta 앱 대시보드의 Facebook 로그인 권한은 email·public_profile이고 항목별 설정이 없으며 public_profile은 모든 앱에 자동 부여. Meta 문서는 public_profile 밖 권한을 이용자가 거절할 수 있다고 적음. 이 콘솔 상태와 문서를 본 뒤 사용자가 정함. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `lib/features/auth/data/auth_repository.dart:3954`, `lib/features/auth/data/auth_repository.dart:853`, `lib/features/auth/data/auth_repository.dart:907-911`, 공식 문서: firebase.google.com/docs/reference/admin/node/firebase-admin.auth.userinfo |
| Apple | `email`, `name` | 회원번호(제공자 고유 ID. Firebase Authentication 사용자 레코드의 연결된 제공자 정보 `providerData`에 저장), Firebase Auth가 받는 이메일(가리기 주소일 수 있음)·이름 | 필수: 회원번호, 이메일, 이름 (Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. 콘솔에 항목별 설정이 없음. Apple 문서는 이용자가 이름을 공유 전에 고치고 이메일을 가리기 주소로 바꿀 수 있다고 적음. 이름을 비울 수 있는지는 확인하지 못함. 콘솔에서 읽은 값이 아니라 사용자가 고른 값. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `lib/features/auth/data/auth_repository.dart:658-660`, `lib/features/auth/data/auth_repository.dart:673`, `lib/features/auth/data/auth_repository.dart:723-731`, 공식 문서: firebase.google.com/docs/reference/admin/node/firebase-admin.auth.userinfo |
| Google | `GoogleSignIn.authenticate()` 호출. 범위 인자 없음. 기본 범위 미확인 | 회원번호(제공자 고유 ID. Firebase Authentication 사용자 레코드의 연결된 제공자 정보 `providerData`에 저장), Firebase Auth가 받는 이메일·이름·사진 | 필수: 회원번호, 이메일, 이름, 프로필 사진 (Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is. dev Firebase 프로젝트의 Google 인증 플랫폼 데이터 액세스에 범위 0개, 항목별 설정 없음. Google 문서는 로그인 범위(openid·email·profile)에 세분화 동의가 적용되지 않는다고 적음. 콘솔에서 읽은 값이 아니라 사용자가 고른 값. 운영 프로젝트가 생기면 다시 확인. 값의 갈래: 07-EVIDENCE `## 07-05 콘솔 답`·`## 07-05 보충`) | `lib/features/auth/data/auth_repository.dart:477`, `lib/features/auth/data/auth_repository.dart:492`, `lib/features/auth/data/auth_repository.dart:545-548`, 공식 문서: firebase.google.com/docs/reference/admin/node/firebase-admin.auth.userinfo |
| 익명 | 요청 없음 | uid만. 코스·기록·뱃지 쓰기는 막힘 | 해당 없음 | `firestore.rules:41-45`, `firestore.rules:349`, `firestore.rules:380`, `firestore.rules:497` |
| Email/Password | 이메일, 비밀번호 (Firebase Authentication이 보관) | 이메일, 비밀번호. 노출 여부는 결정 목록 U5 | 해당 없음 | `lib/features/auth/data/auth_repository.dart:305`, `lib/features/auth/data/auth_repository.dart:368` |

- dev에서 켜진 로그인 제공자는 소셜 여섯 개(Google, Apple, Facebook, 카카오, 네이버, LINE)입니다. 설정 키 `enabledAuthProviders`의 값이 `google,apple,facebook,kakao,naver,line`입니다 (`config/dev.json:18`, 근거: dev). 익명과 Email/Password는 이 키에 없습니다.
- 소셜 제공자의 필수/선택 구분은 앱 코드가 아니라 각 제공자 콘솔의 동의항목 설정이 정합니다. Phase 7·10에서 콘솔 화면으로 확인합니다.
- 이 표는 Phase 7 처리방침의 PRIV-10(로그인 제공자별 수신 항목)의 원본입니다.
- Phase 7 반영 (2026-11-28, D-28 ②): 소셜 여섯 행의 「필수/선택」 칸은 07-05 사용자 답(`PROV_*`)이다. 적는 방법은 as-is(`PROV_STYLE=as-is`): 게시 때의 콘솔 값을 그대로 적고, 콘솔 값을 바꾸면 처리방침을 개정한다(D-16). 행마다 값이 콘솔에서 읽은 것인지 사용자가 고른 것인지를 괄호에 적었다. Google 값은 dev Firebase 프로젝트 기준이라 운영 프로젝트가 생기면 다시 확인한다. LINE 행의 이메일은 왼쪽 칸(앱이 요청·서버가 읽는 항목)에는 남기고 「필수/선택」 칸에 「지금 받지 않음」으로 적었다(07-05가 07-06에 넘긴 어긋남)
- Phase 7 정정 (2026-11-28): 여섯 소셜 제공자 모두 회원번호를 받는다. 카카오·네이버·LINE은 서버 함수가 `identity_index`·`linkedProviders`에, Google·Apple·Facebook은 Firebase Authentication 연결 정보(`providerData`)에 둔다. Google·Apple·Facebook은 앱이 제공자 자격 증명으로 Firebase Authentication에 로그인하거나(`signInWithCredential`·`signInWithProvider`) 익명 계정에 연결한다(`linkWithCredential`·`linkWithProvider`) (`lib/features/auth/data/auth_repository.dart:492`, `lib/features/auth/data/auth_repository.dart:545-548`, `lib/features/auth/data/auth_repository.dart:673`, `lib/features/auth/data/auth_repository.dart:723-731`, `lib/features/auth/data/auth_repository.dart:853`, `lib/features/auth/data/auth_repository.dart:907-911`, 앱 `92e986c3`). Firebase Admin 문서는 연결된 제공자 정보(`UserInfo`)를 「Represents a user's info from a third-party identity provider such as Google or Facebook.」, 그 `uid`를 「The user identifier for the linked provider.」로 적는다 (공식 문서: firebase.google.com/docs/reference/admin/node/firebase-admin.auth.userinfo, 2026-11-28 조회). 저장 위치는 구간 A 첫 행(Firebase Auth 사용자 레코드의 연결된 제공자)이 덮는다. 이 표가 처리방침 PRIV-10 표와 삭제 안내 제공자 섹션의 원본이다 (Phase 7 D-29·D-35)
- 처리방침 첫 개정 (2026-12-01, quick 261201-b0w 결정 2): LINE 이메일만 as-is 규칙(Phase 7 D-28 ②)의 예외다. 콘솔 값 대신, 권한 승인 전에도 후에도 사실인 조건을 적는다. 위 「Phase 7 반영」 불릿의 「지금 받지 않음」은 2026-11-28에 적은 값이다. 앱은 늘 `email` 범위를 요청한다. 서버는 검증된 ID 토큰에 이메일이 있을 때만 그 값을 계정 이메일로 저장하고 검증된 것으로 처리하며, 같은 이메일 계정이 있는지 확인한다. 다른 제공자 행은 as-is 그대로다 (`lib/features/auth/data/line_sdk_client.dart:184`, `functions/src/auth/line_custom_token.ts:135-147`, `functions/src/auth/line_custom_token.ts:184-196`, `functions/src/auth/line_custom_token.ts:232-255`, 앱 `1f10449c`, 2026-12-01 확인)

## C. 위치·기록·코스·뱃지

| 항목 | 범주 | 출처 | 목적 | 저장 위치(리전) | 수탁자 | 국외 이전 | 보유 기간 | 삭제 방식 | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| `runs/{runId}.path` (달린 경로, 인코딩 문자열 100,000자 이하) | 위치 기록 | 기기의 위치 서비스 (기록 중). 판정에 쓴 샘플의 좌표를 보통 5m 오차로 줄이고, 인코딩한 글이 길이 상한을 넘으면 점을 더 줄인 선. 판정기에 넣는 값이 아님 | 달린 기록의 경로 보관과 표시 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴 또는 본인 삭제까지 | 앱에서 본인이 코스 단위로 지울 수 있음 (그 코스의 내 기록 전부와 그 코스 뱃지를 함께 지움. 코스 상세 ⋮ 「뱃지 삭제」(`recordDeleteBadgeMenu`, 그 코스 뱃지가 있을 때)·「기록 삭제」(`recordDeleteRecordsMenu`, 없을 때), 설정 → 「데이터 관리」(`settingsDataSection`) → 「뱃지와 기록 모두 삭제」(`settingsDeleteAllRecords`). 게스트에게는 보이지 않음). 탈퇴와 운영자 도구 두 범위(`account`·`records`)에서 삭제. 기록 문서가 지워지면 그 기록의 확인자료를 지체 없이 파기 (`onRunWritten`) | `firestore.rules:240`, `firestore.rules:376-382`, `functions/src/running_pencil/user_data_cleanup.ts:203-212`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855`, `lib/features/runs/domain/record_deletion_targets.dart:3-6`, `lib/features/runs/application/record_deleter.dart:49`, `lib/features/runs/data/run_repository.dart:153-157`, `lib/features/courses/presentation/_widgets/course_delete_menu_button.dart:101-107`, `lib/features/settings/presentation/app_settings_sections.dart:36-40`, `lib/features/runs/presentation/delete_all_records_setting_row.dart:30`, `lib/l10n/app_ko.arb:614-615`, `lib/l10n/app_ko.arb:625-626`, `functions/src/running_pencil/location_use_records/on_run_written.ts:210-213`, `lib/features/runs/domain/run_record_builder.dart:54-104`, `lib/features/runs/domain/run_record_builder.dart:106-135` (뒤의 두 곳: 앱 `1f10449c`, 2026-12-01 확인) |
| `location_use_records/{runId}` (위치정보 수집·이용·제공사실 확인자료. 필드 `uid`, `runId`, `runStartedAt`, `runEndedAt`, `recordedAt`, `collectionMethod`, `purpose`, `expireAt`. 경로·좌표 없음) | 위치 기록 | 기록이 저장될 때 서버 함수 `onRunWritten`이 만듦 (클라이언트 읽기·쓰기 차단) | 위치정보 수집·이용·제공사실 확인자료 보관 (위치정보법, 결정 목록 U2 초안). 확인자료에 적는 이용 목적(`purpose`)은 `run_completion_and_history`(완주 판정 · 기록 보관) | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 이용 중에는 184일 (`LOCATION_USE_RECORD_RETENTION_DAYS`) 뒤 TTL 정책이 지움 (지연 보통 하루 안). 사이트 문서 표기 「6개월」 (Phase 6 D-41) | 앱 기록 삭제(그 기록의 확인자료), 회원탈퇴와 운영자 도구 계정 전체 삭제, 운영자 도구 「뱃지와 기록 모두 삭제」 때 해당 확인자료를 지체 없이 파기 (Phase 6 D-41) | `functions/src/running_pencil/location_use_records/location_use_record.ts:21`, `functions/src/running_pencil/location_use_records/location_use_record.ts:31`, `functions/src/running_pencil/location_use_records/location_use_record.ts:63-82`, `firestore.rules:416-418`, `functions/src/running_pencil/location_use_records/on_run_written.ts:210-213`, `functions/src/running_pencil/location_use_records/on_run_written.ts:280-281`, `functions/src/running_pencil/user_data_cleanup.ts:236-243`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855`, `docs/location-use-records.md:41-58`, `functions/src/running_pencil/location_use_records/location_use_record.ts:43-44` (마지막 한 곳: 앱 `1f10449c`, 2026-12-01 확인) |
| `runs/{runId}`의 나머지 필드 (`userId`, `courseId`, `courseTitle`, `policyVersion`, `startedAt`, `endedAt`, `durationSeconds`, `distanceMeters`, `startCheckpointIndex`, `direction`, `movingSeconds`, `isCompleted`, `checkpointHitRatio`) | 위치 기록 | 기록 중 기기가 계산한 값 (시각은 기기 시각). `isCompleted`와 `checkpointHitRatio`는 기기의 완주 판정 결과. `startCheckpointIndex`는 판정기가 기록 중에 받은 위치로 찾은 시작 지점의 번호. 찾지 못하면 시작 전 화면에서 받은 위치로 구한 번호 `gateStartIndex`(아래 「출발 지점 번호」) | 달린 기록(시간, 거리, 완주 여부) 보관과 표시 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴 또는 본인 삭제까지 | 앱에서 본인이 코스 단위로 지울 수 있음 (그 코스의 내 기록 전부와 그 코스 뱃지를 함께 지움. 코스 상세 ⋮ 「뱃지 삭제」(`recordDeleteBadgeMenu`, 그 코스 뱃지가 있을 때)·「기록 삭제」(`recordDeleteRecordsMenu`, 없을 때), 설정 → 「데이터 관리」(`settingsDataSection`) → 「뱃지와 기록 모두 삭제」(`settingsDeleteAllRecords`). 게스트에게는 보이지 않음). 탈퇴와 운영자 도구 두 범위(`account`·`records`)에서 삭제 | `firestore.rules:235-262`, `firestore.rules:376-382`, `functions/src/running_pencil/user_data_cleanup.ts:203-212`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855`, `lib/features/runs/domain/record_deletion_targets.dart:3-6`, `lib/features/runs/application/record_deleter.dart:49`, `lib/features/runs/data/run_repository.dart:153-157`, `lib/features/courses/presentation/_widgets/course_delete_menu_button.dart:101-107`, `lib/features/settings/presentation/app_settings_sections.dart:36-40`, `lib/features/runs/presentation/delete_all_records_setting_row.dart:30`, `lib/l10n/app_ko.arb:614-615`, `lib/l10n/app_ko.arb:625-626`, `lib/features/runs/domain/run_record_builder.dart:54-104`, `firestore.rules:257-260` (뒤의 두 곳: 앱 `1f10449c`, 2026-12-01 확인), `lib/features/runs/domain/start_gate.dart:110-140`, `lib/features/runs/presentation/pre_start_screen.dart:264-293` (`gateStartIndex`의 근거인 마지막 두 곳: 앱 `b5374f35`, 2026-12-01 확인) |
| `courses/{courseId}` (`creatorId`, `title`, `polyline`, `waypoints`, `sketchPolyline`, `distanceMeters`, `startPoint`, `bounds`, `badgeTemplateId`, `createdAt`, `updatedAt`, `visibility`, `badgeRotationDegrees`, 공개 전환 때 `publishedAt`) | 코스 | 사용자가 지도에 그린 코스 (찍은 웨이포인트와 맞춘 경로) | 코스 저장. 공개로 바꾸면 다른 사용자에게 보임 (공개 전환은 한 방향). 앱 코스 화면은 만든 사람의 이름·사진을 표시하지 않음 (본인 코스에만 「내 코스」 표시) | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 공개한 코스는 기한 없음 (탈퇴 뒤에도 남고 만든 사람의 식별자 `creatorId`만 연결). 공개하지 않은 코스는 탈퇴 또는 본인 삭제까지. 삭제 안내에 적는 공개한 코스의 남는 기간: 서비스를 운영하는 동안 (Phase 6 D-01·D-39, 사용자 결정) | 탈퇴(운영자 도구 계정 전체 삭제 포함) 때 공개하지 않은 코스(비공개 `private`, 그리고 `public`이 아닌 값: 다음 마일스톤의 검수 요청에 쓸 `pending`과 값 없음. 앱의 공개 범위 값은 `private`·`public` 둘뿐)를 삭제하고 공개한 코스는 남김. 본인은 코스 상세 ⋮(「더보기」) → 「코스 삭제」(`courseDetailDelete`)로 자기 코스를 지울 수 있음 (이미 받은 다른 사람의 뱃지는 남음). 탈퇴한 사람의 공개 코스는 규칙상 아무도 고치거나 지울 수 없음 (Phase 6 D-39). 결정 목록 U6-가·U6-나 | `firestore.rules:192-200`, `firestore.rules:344-345`, `firestore.rules:346-360`, `lib/features/courses/domain/course_visibility.dart:9-17`, `lib/shared/firestore/firestore_limits.dart:130`, `functions/src/running_pencil/user_data_cleanup.ts:221-231`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `lib/features/courses/data/course_repository.dart:327`, `lib/features/courses/presentation/_widgets/course_delete_menu_button.dart:83`, `lib/features/courses/presentation/_widgets/course_delete_menu_button.dart:93-97`, `lib/features/courses/presentation/_widgets/course_status_marks.dart:95`, `lib/features/courses/presentation/course_detail_screen.dart:243`, `lib/l10n/app_ko.arb:288`, `lib/l10n/app_ko.arb:303-304`, `lib/l10n/app_ko.arb:306` |
| `users/{uid}/badges/{courseId}` (`runId`, `earnedAt`, `title`, 코스 모양 사본 `polyline`, `badgeTemplateId`, `badgeRotationDegrees`) | 뱃지 | 코스를 완주했을 때 앱이 기록 | 완주 뱃지 보관과 표시 (코스가 지워져도 뱃지를 그림) | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 탈퇴 또는 본인 삭제까지 | 앱에서 본인이 기록과 함께 코스 단위로 지울 수 있음 (위 `runs` 행의 메뉴). 탈퇴와 운영자 도구 두 범위에서 삭제. 만든 사람의 코스 삭제는 다른 사람이 받은 뱃지를 남김 (Phase 6 D-37) | `firestore.rules:274-286`, `firestore.rules:495-503`, `functions/src/running_pencil/user_data_cleanup.ts:265-273`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855`, `lib/features/runs/domain/record_deletion_targets.dart:3-6`, `lib/features/runs/application/record_deleter.dart:51`, `lib/l10n/app_ko.arb:306` |
| `region` (courses·runs·badges 공통 선택 필드, 법정동 단위 지역: `kind`, `emdCode`, `sido`, `sigungu`, `emd`, `sidoLabel`, `sigunguLabel`, `dataVersion`) | 위치 기록 | 코스 출발점 좌표로 서버가 판정한 법정동 (`resolveRegion`, `onCourseWritten`) | 코스·기록·뱃지를 지역으로 묶어 보여 줌 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 담긴 문서를 따름 (공개한 코스는 기한 없음, 공개하지 않은 코스·기록·뱃지는 탈퇴 또는 본인 삭제까지) | 담긴 문서를 따름 (공개한 코스의 `region`은 탈퇴 뒤에도 남음. 공개하지 않은 코스·기록·뱃지의 `region`은 문서와 함께 삭제) | `firestore.rules:138-152`, `functions/src/running_pencil/region/resolve_region.ts:1-28`, `functions/src/running_pencil/region/on_course_written.ts:1-17` |
| 기기 안 원시 위치 로그 `active_run.jsonl` (앱 전용 폴더의 `runs/` 아래 파일 하나. 첫 줄에 코스 선, 시작 시각, `gateStartIndex`도 씀) | 위치 기록 | 기기의 위치 서비스 (기록 중). 첫 줄의 `gateStartIndex`는 시작 전 화면에서 받은 위치로 구한 번호이고, 이 번호를 `runs/{runId}.startCheckpointIndex`에 쓰는 때는 아래 「출발 지점 번호」에 있음 | 기록 중인 세션의 원시 위치를 기록 저장 전까지 보관. 끝내지 못한 기록을 이어 가거나 저장할 때 같은 판정기에 다시 넣음 | 기기 안에만 저장 (서버로 보내지 않음) | 없음 (기기 안) | 해당 없음 (기기 안) | 정상 종료면 저장 직후 삭제. 비정상 종료 때 남는 기간은 미확인 | 정상 종료면 기록 저장 직후 앱이 지움. 앱에서 기록을 지우면 같은 기록의 기기 안 원시 로그도 지움 | `lib/features/runs/application/run_log_store.dart:20`, `lib/features/runs/application/run_log_store.dart:56-57`, `lib/features/runs/application/record_deleter.dart:55-58`, `lib/features/runs/domain/run_log_replay.dart:15-41` (마지막 한 곳: 앱 `1f10449c`, 2026-12-01 확인), `lib/features/runs/application/run_session_notifier.dart:408-442`, `packages/geo/lib/run_log_meta.dart:114-150` (`gateStartIndex`의 근거인 마지막 두 곳: 앱 `b5374f35`, 2026-12-01 확인) |

### 위치를 읽는 세 시점

| 시점 | 용도 | 저장 여부 | 근거 |
|---|---|---|---|
| 에디터 (editor) | 코스를 그릴 때 지도 카메라와 내 위치 점. 10m 간격. 지도를 현재 위치로 맞추거나 옮기는 때는 셋: 새 코스를 처음 열 때 아는 위치가 있는 경우, 새 코스에서 지도를 만지기 전에 첫 위치가 들어온 경우, [◎]를 누른 경우. 이어 그리기에서는 [◎]를 누른 경우만. 이렇게 맞추거나 옮긴 지도의 중심을 장소 검색에서 보낼 수 있음(구간 D의 `searchPlaces` 행) | 저장하지 않음 | `lib/core/location/location_platform.dart:107-190`, `lib/features/editor/presentation/course_editor_screen.dart:253-255`, `lib/features/editor/presentation/course_editor_screen.dart:336-356`, `lib/features/editor/presentation/course_editor_screen.dart:485-491`, `lib/features/editor/presentation/course_editor_screen.dart:494-496`, `lib/features/editor/presentation/course_editor_screen.dart:660-699`, `lib/features/editor/presentation/course_editor_screen.dart:1049-1065` (뒤의 여섯 곳: 앱 `b5374f35`, 2026-12-01 확인) |
| 시작 전 (preStart) | 기록을 시작하기 전 위치 워밍업. 지도에 코스와 내 위치를 보여 주고, 코스까지의 거리를 기기에서 재서 30m 안일 때만 [시작]을 켬. 시작 판정도 기기에서 계산함. 출발 확인 코드는 좌표를 따로 저장하지 않고, [시작]을 누르면 앱은 좌표 대신 가장 가까운 코스 지점의 번호를 기록에 넘김 | 좌표를 따로 저장하지 않음. [시작]을 누르면 지점 번호를 저장함(아래 「출발 지점 번호」). 시작 전에 측정한 위치가 기록의 첫 위치로 들어갈 수 있음(아래 「기록을 시작할 때의 첫 위치」) | `lib/core/location/location_platform.dart:107-190`, `lib/features/runs/domain/start_gate.dart:87-141`, `lib/features/runs/application/pre_start_gate.dart:93-104` (뒤의 두 곳: 앱 `1f10449c`, 2026-12-01 확인), `lib/features/runs/domain/start_gate.dart:110-140`, `lib/features/runs/presentation/pre_start_screen.dart:264-293` (마지막 두 곳: 앱 `b5374f35`, 2026-12-01 확인) |
| 기록 중 (recording) | 기기에서 코스 완주를 판정하고 경로를 기록함. 받은 위치로 내 위치, 진행률, 코스 이탈 같은 기록 중 안내를 보여 줌(아래 「기록 중 안내」). Android는 포그라운드 서비스 알림을 띄우고 받음. iOS는 화면이 꺼져도 받음 | 이 궤적만 `runs/{runId}.path`로 저장 | `lib/core/location/location_platform.dart:107-190`, `lib/features/runs/domain/run_session_reducer.dart:253-315`, `packages/geo/lib/completion_tracker.dart:236-265` (뒤의 두 곳: 앱 `1f10449c`, 2026-12-01 확인) |

- 위치 권한은 「앱 사용 중」뿐입니다. Android는 정밀·대략 위치와 위치용 포그라운드 서비스 권한만 선언하고 (`android/app/src/main/AndroidManifest.xml:4-8`), iOS는 「앱 사용 중」 위치 문구와 백그라운드 모드 `location`만 둡니다 (`ios/Runner/Info.plist:125-126`, `ios/Runner/Info.plist:158-163`). 「항상 허용」 권한은 요청하지 않습니다.
- 앱에는 위치정보 동의만 따로 끄는 설정이 없음. 약관 동의 기록(`termsAccepted`)의 키는 `version`·`service`·`privacy`·`marketing`·`acceptedAt`뿐이고, `3afb2085`부터 바뀐 약관·설정·온보딩·문구 코드에도 위치정보 동의를 끄거나 철회하는 화면 요소가 없음 (`firestore.rules:56`, 앱 `92e986c3`). 삭제 안내 `#location`(Phase 6 D-11)의 근거
- 서버에 저장되는 위치: 앱이 기록 중에 받은 위치로 만든 경로를 `runs/{runId}.path`에 저장합니다. 기록 중에 받은 위치라도 측정한 때는 시작 전일 수 있습니다(아래 「기록을 시작할 때의 첫 위치」). 달린 기록에는 출발 지점의 번호 `startCheckpointIndex`도 저장합니다(아래 「출발 지점 번호」). 코스를 그리거나 시작 전 화면에서, 그리고 길찾기를 누를 때는 기기가 위치를 읽지만 앱 코드는 그 좌표를 따로 저장하지 않습니다. Phase 5 SUP-04의 FAQ 문장은 이번 개정(quick 261201-i2q)에서 이 사실에 맞춰 고칩니다(사용자 결정, 2026-12-01).
- 위치를 받는 방법: 앱은 geolocator로 기기의 위치 서비스에서 위치를 받는다. 버전은 `geolocator_android` 5.2.1과 `geolocator_apple` 2.4.3이고 기준 커밋과 같다. Android에서는 앱이 `forceLocationManager`를 설정하지 않으므로(기본값 `false`) Google Play 서비스를 쓸 수 있으면 `FusedLocationClient`를, 없으면 `LocationManagerClient`를 쓴다(패키지 원본 `GeolocationManager.java`의 `createLocationClient`). iOS에서는 `CLLocationManager`를 쓴다. 어떤 신호(GPS, Wi-Fi, 기지국 등)로 위치를 계산했는지는 앱이 확인하거나 기록하지 않아 확인하지 못했다 (`lib/core/location/location_platform.dart:136-189`, `lib/core/location/location_platform.dart:208-225`, `pubspec.lock:887-902`, 앱 `b5374f35`, 2026-12-01 확인)
- 출발 지점 번호: 시작 전 화면은 가장 최근에 받은 위치에서 가장 가까운 코스 지점(25m 간격)의 번호를 구한다. [시작]을 누르면 이 번호를 `gateStartIndex`로 기록에 넘기고 좌표는 넘기지 않는다. 기기에서는 새 기록을 시작할 때 `active_run.jsonl`의 첫 줄에 코스 선, 시작 시각과 함께 쓴다(파일을 지우는 때는 위 본표의 행과 같음). 서버에는 `runs/{runId}.startCheckpointIndex`를 저장한다. 판정기가 기록 중에 받은 위치로 시작 지점을 찾으면 그 번호를, 찾지 못하면 `gateStartIndex`를 쓴다. 정확도 기준을 통과한 샘플이 없으면 기록을 저장하지 않는다. 에디터, 시작 전 화면, 길찾기에서 읽은 위치로 정해 저장하는 다른 값은 찾지 못했다(OS가 다시 보내는 위치는 다음 불릿에 있음). 코스까지의 거리와 추가 거리는 화면 표시에만 쓴다. 기준 커밋에도 있던 동작이다 (`lib/features/runs/domain/start_gate.dart:110-140`, `lib/features/runs/presentation/pre_start_screen.dart:264-293`, `lib/features/runs/application/run_session_notifier.dart:408-442`, `packages/geo/lib/run_log_meta.dart:114-150`, `lib/features/runs/domain/run_record_builder.dart:54-104`, 앱 `b5374f35`, 2026-12-01 확인)
- 기록을 시작할 때의 첫 위치: 앱은 시작 전 화면에서 받은 좌표를 기록에 넘기지 않는다. 샘플 버스는 구독한 뒤에 들어온 샘플만 전달하고, 앱은 기록을 시작할 때 시작 전 구독을 끊고 새 구독을 연다. 하지만 OS는 [시작] 전에 측정한 위치를 새 구독의 첫 위치로 보낼 수 있다. 앱은 받은 샘플의 측정 시각을 기록 시작 시각과 비교하지 않는다. 그래서 앱이 기록 중에 받은 위치라도 측정한 때는 시작 전일 수 있다. 이 샘플도 `active_run.jsonl`에 쓰고(파일에 쓸 수 없거나 샘플 상한에 닿으면 쓰지 않음), 정확도 기준을 통과하면 서버에 저장할 경로를 만드는 데 쓴다. 점을 줄이므로 모든 좌표가 남지는 않는다. Android에서는 앱이 `maxUpdateAge`를 정하지 않고 요청 간격을 1초로 둔다. `geolocator_android` 5.2.1은 API 33 이상에서 `LocationRequest.Builder`를 쓰고, 값이 없으면 `setMaxUpdateAgeMillis`를 부르지 않는다(패키지 원본 `FusedLocationClient.java`의 `buildLocationRequest`). 이때 첫 위치는 요청 간격만큼 오래된 위치일 수 있다(공식 문서: developers.google.com/android/reference/com/google/android/gms/location/LocationRequest.Builder, 2026-12-01 확인). API 33 미만과 `LocationManagerClient`의 첫 위치는 확인하지 못했다. iOS의 `geolocator_apple` 2.4.3은 5초 넘은 위치를 단발 요청에서만 거른다(패키지 원본 `GeolocationHandler.m`의 `didUpdateLocations`). Apple 문서는 저장해 둔 위치가 올 수 있으니 시각을 확인하라고 한다(보관 문서 Location and Maps Programming Guide). 실기기는 Android만 확인했다. 앱 세션이 2026-12-01에 Android 17 기기 한 대에서 1초 간격의 가짜 위치(정확도 4m)를 넣고 세 번 시작했다. 첫 위치를 측정한 때는 기록을 시작한 때를 기준으로 30ms 뒤, 400ms 전, 184ms 전이었다. 시작 전에 측정한 두 위치는 `active_run.jsonl`에 저장됐고, 서버에 저장된 `runs/{runId}.path`는 보지 않았다(앱 `049e2f21`의 `docs/location-use-records.md:77`와 quick 261201-dmw SUMMARY 3번에 적힌 결과를 2026-12-01에 읽음). 세 번만 시험했으므로 얼마나 자주 일어나는지와 시간 차이가 얼마까지 나는지는 알 수 없다. 실제 위치와 iPhone에서는 확인하지 않았다 (`lib/core/location/location_sample_bus.dart:19-30`, `lib/features/runs/application/run_session_notifier.dart:536-541`, `lib/features/runs/application/run_session_notifier.dart:549-557`, `lib/core/location/location_service.dart:270-304`, `lib/core/location/location_service.dart:336-342`, `lib/features/runs/domain/run_session_reducer.dart:253-264`, `lib/features/runs/application/run_log_store.dart:122-125`, `lib/features/runs/domain/run_record_builder.dart:64-71`, `lib/core/location/location_platform.dart:116-119`, `lib/core/location/location_platform.dart:152-167`, 앱 `b5374f35`, 2026-12-01 확인)
- 길찾기: [길찾기 ↗]를 누를 때도 위치를 한 번 읽는다(위 표의 세 시점에는 넣지 않음). 위치 권한이 있을 때만 지금 받고 있는 위치를 읽고, 받고 있는 위치가 없으면 OS의 마지막 위치를 읽는다. 권한을 새로 묻지 않는다. 읽은 위치의 용도와 지도 앱에 넘기는 값은 구간 D의 「지도 앱 길찾기」 행에 있다. 길찾기 코드는 좌표를 저장하지 않는다 (`lib/core/location/location_service.dart:186-207`, 앱 `b5374f35`, 2026-12-01 확인)
- 완주 판정: 기록 중 받은 위치 샘플을 기기의 판정기에 순서대로 넣는다. 판정에 쓰는 값은 좌표, 샘플 시각, 수평 정확도이고, 정확도가 45m를 넘는 샘플은 쓰지 않는다. 코스를 25m 간격으로 나눈 지점의 30m 안에 들어왔는지를 순서대로 본다. `functions/src`에는 판정 코드가 없고, 규칙은 `isCompleted`의 타입과 `checkpointHitRatio`의 범위만 본다 (`lib/features/runs/domain/run_session_reducer.dart:253-315`, `packages/geo/lib/completion_tracker.dart:236-265`, `packages/geo/lib/sample_filter.dart:8-9`, `packages/geo/lib/completion_policy.dart:34-49`, `firestore.rules:257-260`, 앱 `1f10449c`, 2026-12-01 확인)
- 기록 중 안내: 기록 중 화면은 기기의 위치 서비스에서 받은 위치로 아래 ①~⑧을 보여 준다. 진행률, 이탈, 반환 구간, 방향, 거리, 시간, 페이스와 어떤 띠를 보여 줄지는 기기에서 계산한다. ① 내 위치: 받은 위치를 네이버 지도 SDK의 내 위치 표시(`setPosition`)에 넣어 지도에 점으로 보여 준다. 따라가기를 켜면 지도 카메라도 그 위치로 옮긴다. ② 진행률: 지나간 코스 지점 수를 전체 지점 수로 나눈 비율을 숫자와 막대로 보여 준다. 지도에는 지나온 코스 구간을 칠한다. ③ 이동한 선: 받은 위치를 이은 선을 지도에 그린다. 정확도 기준(45m 이하)을 통과한 위치를 이은 선, 통과하지 못한 위치까지 모두 이은 옅은 선, 끊긴 구간을 잇는 점선이다. 이 선들과 ②의 칠한 구간을 그리는 코드에는 화면 종류에 따른 조건이 없어 기록 중 화면에도 그린다. ④ 코스 이탈: 정확도 기준을 통과한 위치로 잰다. 방향이 정해진 뒤, 다음 지점에서 60m(지점 반경 30m의 두 배) 넘게 떨어진 상태가 10초 이상 이어지면 「코스를 벗어났어요」와 다음 지점까지의 거리를 띠로 보여 준다. 반환 구간 띠가 걸려 있는 동안에는 다음 지점 대신 첫 구간이 끝나는 코스 끝점까지 거리를 잰다. ⑤ 반환 구간: 열린 코스의 첫 구간 끝에 가까워지면 「반환 구간에 들어왔어요」로 시작하는 띠를 보여 준다. ⑥ 방향과 시작·끝 표시: 지도에 진행 방향 꺾쇠와 시작(S)·끝(E) 표시를 그린다. ⑦ 거리, 움직인 시간, 평균 페이스: 받은 위치로 계산해 숫자로 보여 준다. ⑧ 위치 상태: 마지막으로 받은 위치의 정확도가 낮으면(45m 초과) 「GPS 신호가 약해요」(화면 문구 그대로)를 띠로 보여 준다. 위치가 15초 동안(마지막 위치에서 멈춰 있었다고 보면 60초 동안) 들어오지 않으면 「추적이 끊겼을 수 있어요」를 보여 주고, 위치 스트림 오류를 받으면 이 띠를 바로 보여 준다. 띠는 한 번에 하나만 보인다. 먼저 보여 주는 순서는 끊김, 약한 신호, 이탈, 반환 구간이다. 저장: 코스 이탈 여부와 다음 지점까지의 거리를 저장하는 코드는 찾지 못했다. 저장하는 기록은 `buildRunRecord`가 만들고, 거기에 이 두 값이 없다. 거리, 움직인 시간, 지나간 지점의 비율(`checkpointHitRatio`), 방향은 기록을 저장할 때 `runs/{runId}`에 들어간다(위 본표의 「`runs/{runId}`의 나머지 필드」 행). 네이버 지도 SDK가 무엇을 보내는지는 확인하지 못했다(구간 D의 「네이버 지도 SDK」 행) (① `lib/shared/map/run_location_tracker.dart:72-73`, `lib/shared/map/run_location_tracker.dart:107-126`, `lib/shared/map/run_map_view.dart:280`, `lib/shared/map/run_map_view.dart:359-374`. ② `lib/features/runs/domain/run_session_reducer.dart:253-315`, `lib/features/runs/domain/run_session_reducer.dart:512-521`, `lib/features/runs/presentation/_widgets/run_stats_panel.dart:66-125`, `lib/shared/map/run_map_view.dart:613-623`. ③ `lib/features/runs/domain/run_session_reducer.dart:253-264`, `lib/features/runs/domain/run_session_reducer.dart:372-396`, `lib/features/runs/domain/run_scene_builder.dart:83-86`, `lib/shared/map/run_map_view.dart:547-593`, `lib/shared/map/run_map_view.dart:625-674`. ④ `lib/features/runs/domain/run_session_reducer.dart:265-269`, `lib/features/runs/domain/run_session_reducer.dart:410-430`, `lib/features/runs/domain/run_session_policy.dart:8-13`, `packages/geo/lib/completion_policy.dart:34-49`. ⑤ `lib/features/runs/domain/run_session_reducer.dart:444-471`. ⑥ `lib/features/runs/domain/run_scene_builder.dart:65-181`. ⑦ `lib/features/runs/presentation/_widgets/run_stats_panel.dart:126-165`. ⑧ `lib/features/runs/domain/run_session_reducer.dart:211-227`, `lib/features/runs/domain/run_session_reducer.dart:253-315`, `lib/features/runs/domain/run_session_policy.dart:15-25`, `packages/geo/lib/completion_policy.dart:34-49`. 띠의 순서와 문구 `lib/features/runs/domain/run_session_reducer.dart:489-507`, `lib/features/runs/presentation/_widgets/run_banner_view.dart:73-101`, `lib/l10n/app_ko.arb:564-567`. 저장 `lib/features/runs/domain/run_record_builder.dart:54-104`. 앱 `b5374f35`, 2026-12-01 확인)
- 탈퇴 정리(`deleteRunningPencilUserData`)는 기록, 뱃지, 공개하지 않은 코스, 확인자료를 지우고 공개한 코스는 남긴다. 탈퇴 정리는 Auth 계정 삭제 뒤에 도는 트리거이고 일부가 실패하면 `cleanup_user_data_failed` 로그만 남고 자동으로 다시 돌지 않는다 (결정 목록 U6-가·U6-나). 근거: `functions/src/running_pencil/user_data_cleanup.ts:10-24`, `functions/src/running_pencil/user_data_cleanup.ts:195-290`, `functions/src/running_pencil/cleanup_user_data.ts:58-68`, `functions/src/running_pencil/cleanup_user_data.ts:70-171`
- 위치정보관리책임자 (Phase 7 D-30): 대표자. 성명은 `_data/company.yml`의 `representative`, 연락처는 `support_email`과 `phone`(값이 있을 때만). 새 키를 만들지 않는다. 처리방침 `#location`에 넣는 위치정보법 시행령 제25조의2 3호 항목이다 (사용자 결정, 07-CONTEXT D-30)
- 개인위치정보의 제3자 제공과 통보 (Phase 7 D-30): 제공하지 않는다. 기록 중 달린 경로는 Firestore의 `runs/{runId}.path`에만 저장하고(위 「위치를 읽는 세 시점」), 경로 스냅 요청은 지도에서 찍은 웨이포인트(점 2~50개)만 보낸다(구간 D). 처리방침 `#location`의 위치정보법 제21조의2 4호와 시행령 제25조의2 1호 항목이다. 네이버 지도 SDK가 보내는 항목은 따로 미확인이다(구간 D, 결정 목록 U8) (`lib/core/location/location_platform.dart:107-190`, `functions/src/running_pencil/snap_route.ts:32-41`, 앱 `92e986c3`, 사용자 결정 07-CONTEXT D-30). 길찾기에서는 사용자 위치를 출발지 좌표로 넘기지 않고, 도착지 좌표와 이동 수단을 지도 앱에 넘긴다(구간 D의 「지도 앱 길찾기」 행). 장소를 검색하면 검색어와 지도 중심 좌표를 네이버클라우드로 보내며, 이 좌표는 현재 위치와 같거나 비슷할 수 있다(구간 D의 `searchPlaces` 행). 처리방침은 이번 개정(quick 261201-i2q)에서 전달과 통보를 나눠 적는다(사용자 결정 ③, 2026-12-01) (앱 `b5374f35`, 2026-12-01 확인)

## D. 외부로 나가는 요청

| 항목 | 범주 | 출처 | 목적 | 저장 위치(리전) | 수탁자 | 국외 이전 | 보유 기간 | 삭제 방식 | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| 경로 스냅 `snapRoute` (웨이포인트 좌표, 반경) | 외부 요청 | 지도에서 찍은 웨이포인트 좌표 2~50개 (기기에서 받은 위치가 아님) | 그린 코스를 걷는 길에 맞춤. Functions 로그에는 uid, 점 개수, 반경, 결과 코드, 소요 시간만 남음 (좌표 없음) | 저장하지 않음. 처리 위치 라우터 VM `asia-northeast3-a` (근거: dev CLI, 2026-11-15 조회). 요청은 Cloud Functions `asia-northeast3` (근거: 코드)를 거침 | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 요청 내용은 저장하지 않음. 라우터 접속 기록은 좌표를 가리고 접속 IP는 앞부분만 남김 (접속 IP는 사용자 기기가 아니라 Functions의 것). 접속 기록은 파일 크기 기준으로 돌려 지우며 기간은 미확인 | 해당 없음 (요청 내용을 저장하지 않음) | `functions/src/running_pencil/snap_route.ts:1-22`, `functions/src/running_pencil/snap_route.ts:535-542`, `infra/router/Caddyfile:24-41`, `infra/router/deploy.sh:47`, `functions/src/shared/region.ts:2` |
| 장소 검색 `searchPlaces` (검색어, 지도 중심 좌표) | 외부 요청 | 검색어(50자 이하)와 검색 화면을 열 때의 지도 중심 좌표. 앱은 좌표를 반올림하지 않음. 지도를 현재 위치로 맞추거나 옮기는 때는 구간 C 「위치를 읽는 세 시점」 표의 에디터 행에 있음. 그 뒤 지도를 움직이지 않고 검색하면 현재 위치와 같거나 거의 같은 좌표를 보냄 | 코스 에디터의 장소·주소 검색. 로그인한 요청만 받음(익명 제외). 서버는 좌표를 반올림하지 않고 네이버클라우드 Reverse Geocoding과 Geocoding의 요청 주소에 넣으며, Geocoding에는 검색어도 넣음. NAVER API HUB 지역검색에는 좌표 없이 검색어를 보내며, Reverse Geocoding에서 얻은 구·동 이름이 앞에 붙을 수 있음. 네이버클라우드로 보내는 요청에는 API 키 머리글만 쓰고 uid를 넣지 않음. 결과는 지도 중심에서 가까운 순서로 정렬함. Functions 로그에는 uid, 검색어 길이, 결과 건수와 코드만 남음 (검색어·좌표 없음). 서버 코드는 좌표, 검색어, 결과를 저장하지 않음 | 저장하지 않음. 처리 위치 Cloud Functions `asia-northeast3` (근거: 코드). 네이버클라우드 쪽 저장 여부 미확인 (07-05에서 확인하지 못함 `NCP_LOCATION=unknown`·`NCP_HUB=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 네이버클라우드 (NCP Geocoding·Reverse Geocoding, NAVER API HUB 지역검색). 위수탁 계약 체결 여부는 07-05에서 확인하지 못함 (`NCP_DPA=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 미확인 (Functions는 prod 리전에 따름, 결정 목록 「prod 리전」. 네이버클라우드 처리 위치 미확인. 07-05에서 확인하지 못함 `NCP_LOCATION=unknown`·`NCP_HUB=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | Functions는 저장하지 않음. 네이버클라우드 쪽 보유 기간 미확인 (07-05에서 확인하지 못함 `NCP_RETENTION=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 해당 없음 (Functions는 저장하지 않음). 네이버클라우드 쪽 삭제 방식 미확인 | `functions/src/running_pencil/search_places.ts:1-33`, `functions/src/running_pencil/search_places.ts:831-838`, `functions/src/shared/ncp_maps_params.ts`, `functions/src/shared/naver_api_hub_params.ts`, `functions/src/shared/region.ts:2`, NCP 콘솔 대시보드(이용 서비스 Maps·NAVER API HUB, 2026-11-28), 07-EVIDENCE `## 07-05 네이버클라우드 답`(`NCP_ANSWERS=user-directed`, Phase 7 D-28 ③⑦), `lib/features/editor/presentation/course_editor_screen.dart:919-930`, `lib/features/editor/presentation/place_search_screen.dart:34-42`, `lib/features/editor/presentation/place_search_screen.dart:150`, `lib/core/places/functions_place_searcher.dart:53-73`, `functions/src/running_pencil/search_places.ts:363-365`, `functions/src/running_pencil/search_places.ts:411-413`, `functions/src/running_pencil/search_places.ts:545-555`, `functions/src/running_pencil/search_places.ts:587-597`, `functions/src/running_pencil/search_places.ts:619-639`, `functions/src/running_pencil/search_places.ts:678-704`, `functions/src/running_pencil/search_places.ts:767-774`, `functions/src/running_pencil/search_places.ts:780-793`, `functions/src/running_pencil/search_places.ts:831-840` (뒤의 열세 곳: 앱 `b5374f35`, 2026-12-01 확인) |
| 지역 판정 `resolveRegion` (좌표 1개) | 외부 요청 | 코스 출발점 좌표 1개 | 코스의 지역(법정동) 판정. 외부 호출 없음 (Functions 안의 경계 데이터로 판정). 로그에는 uid, 판정 성공 여부, 소요 시간만 남음 (좌표 없음) | 저장하지 않음. 처리 위치 Cloud Functions `asia-northeast3` (근거: 코드) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 저장하지 않음. 판정 결과는 코스의 `region`으로 저장 (구간 C) | 해당 없음 (저장하지 않음) | `functions/src/running_pencil/region/resolve_region.ts:1-28`, `functions/src/shared/region.ts:2` |
| 네이버 지도 SDK (`flutter_naver_map`) | 외부 요청 | 지도 타일 요청과 클라이언트 ID. 그 밖에 SDK가 보내는 항목은 미확인 (07-05에서 확인하지 못함 `NCP_SDK_ITEMS=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 지도 표시. 앱 임시 문구가 「네이버 지도 SDK 이용 정보가 네이버클라우드에 제공」된다고 적음 (기준 앱 커밋에서는 약관 「상세 보기」가 사이트 문서를 열어, 이 임시 문구는 문서 주소가 없을 때만 보임. `lib/features/terms/presentation/app_terms_documents.dart:22`, D-33). 고지 의무는 결정 목록 U8. 두 약관에 쓰는 문장은 구간 J의 D-52·D-53 행. Maps 약관 §7④⑤가 말하는 네이버㈜가 받는 정보와 저장 위치는 07-05에서 확인하지 못함 (`NAVER_CORP=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ⑦. 처리방침의 네이버㈜ 구분은 07-06 ⑤) | 미확인 (네이버클라우드 쪽 처리·저장 위치) (07-05에서 확인하지 못함 `NCP_LOCATION=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 네이버클라우드. 위수탁 계약 체결 여부는 07-05에서 확인하지 못함 (`NCP_DPA=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 미확인 (07-05에서 확인하지 못함 `NCP_LOCATION=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 미확인 (07-05에서 확인하지 못함 `NCP_RETENTION=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음, Phase 7 D-28 ③) | 미확인 | `pubspec.yaml:78-79`, `lib/l10n/app_ko.arb:198`, NCP 콘솔 대시보드(이용 서비스 Maps·NAVER API HUB, 2026-11-28), 07-EVIDENCE `## 07-05 네이버클라우드 답`(`NCP_ANSWERS=user-directed`, Phase 7 D-28 ③⑦) |
| 소셜 연결 끊기 (여섯 제공자) | 외부 요청 | 제공자별 토큰·회원번호 | 탈퇴하기 전에 제공자마다 앱 연결(권한) 해제를 시도. 모든 단계는 건너뛸 수 있음. 방식: 카카오·Facebook은 서버 함수(`disconnectKakaoProvider`·`disconnectFacebookProvider`)가 사용자 로그인 없이 해제. 네이버·LINE은 앱에서 그 제공자로 다시 로그인한 뒤 서버 함수(`disconnectNaverProvider`·`disconnectLineProvider`)가 해제. Google은 다시 로그인한 뒤 앱이 Google 로그인 SDK로 이 앱의 승인을 취소(`GoogleSignIn.disconnect()`). Apple은 재인증 뒤 앱이 Firebase Auth의 폐기 API로 Apple 토큰을 폐기(iOS `revokeTokenWithAuthorizationCode`, Android `revokeAccessToken`). Apple Android 경로가 실제로 연결을 해제하는지는 앱 코드가 실측 전(`[ASSUMED]`)으로 표시해 미확인 | 저장하지 않음. 처리 위치: 카카오·Facebook·네이버·LINE은 Cloud Functions `asia-northeast3` (근거: 코드). Google·Apple은 앱(기기)에서 제공자 API 호출 (Apple은 Firebase Auth 폐기 API를 거침. 그 뒤 처리 위치는 미확인) | 해당 없음. 여섯 제공자(카카오·네이버·Google·Apple·Facebook·LINE) API로 보내는 요청 | 미확인 (각 제공자 API 서버 위치 미확인) | 저장하지 않음. 제공자 쪽 처리는 각 제공자 정책에 따름 (미확인) | 해당 없음 (저장하지 않음) | `lib/features/settings/data/disconnect/disconnect_steps.dart:35-48`, `lib/features/settings/data/disconnect/server_disconnect_step.dart:45-60`, `lib/features/settings/data/disconnect/naver_disconnect_step.dart:79-99`, `lib/features/settings/data/disconnect/line_disconnect_step.dart:75-98`, `lib/features/settings/data/disconnect/google_disconnect_step.dart:48-71`, `lib/features/settings/data/disconnect/apple_disconnect_step.dart:13-19`, `lib/features/settings/data/disconnect/apple_disconnect_step.dart:57-77`, `lib/features/settings/presentation/withdrawal_disconnect_notifier.dart:14`, `functions/src/index.ts:67-76`, `lib/l10n/app_ko.arb:365`, `lib/l10n/app_ko.arb:373`, `lib/l10n/app_ko.arb:378`, `functions/src/shared/region.ts:2` |
| Cloud Functions 로그의 uid (Cloud Logging) | 외부 요청 | Functions가 호출마다 남기는 로그 | 오류 추적과 운영 확인. 로그에 uid, 결과 코드, 소요 시간이 남음. 이 목록이 확인한 함수(`snapRoute`, `searchPlaces`, `resolveRegion`, `deleteUserAccount`)의 로그에는 좌표·검색어가 없음. 그 밖의 함수 로그 항목은 미확인. 이 로그에는 탈퇴 정리 실패(`cleanup_user_data_failed`, uid·단계·건수), 확인자료 기록(`location_use_record_written`, uid·동작), 운영자 삭제 도구의 실행 기록(운영자 uid, 지운 사용자의 uid, 범위, 건수. Firestore 문서는 만들지 않음, Phase 6 D-44)도 남음 | Cloud Logging 기본 로그 버킷, 위치 `global` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (기본 로그 버킷의 위치가 특정 리전이 아닌 `global`. 실제 저장 국가 미확인) | 30일 (기본 로그 버킷 보존 기간, 근거: dev CLI, 2026-11-15 조회). 삭제 안내 상한: 최대 30일. prod 설정이 이 값 이하여야 함 (Phase 6 D-33 ②, 사용자 결정) | 앱이 지우지 않음. 기본 로그 버킷 보존 기간(30일)이 지나면 지워짐 | `functions/src/running_pencil/snap_route.ts:535-542`, `functions/src/running_pencil/search_places.ts:831-838`, `functions/src/running_pencil/region/resolve_region.ts:190`, `functions/src/auth/delete_user_account.ts:384-391`, `functions/src/running_pencil/cleanup_user_data.ts:70-171`, `functions/src/running_pencil/location_use_records/on_run_written.ts:198-205`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:51-53`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:949-956`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:975-985`, `docs/operator-delete-tool.md:62-71` |
| 지도 앱 길찾기 (도착지 좌표, 이동 수단) | 외부 요청 | [길찾기 ↗]를 누를 때 정한 코스 지점의 좌표와 이동 수단. 기기에서 읽은 위치로 정하며, 위치를 모르면 코스 출발점과 대중교통을 씀. 위치 권한이 있을 때만 지금 받고 있는 위치를 읽고, 받고 있는 위치가 없으면 OS의 마지막 위치를 읽음. 권한을 새로 묻지 않음. 버튼은 코스 상세 화면에 늘 있고(로그인하지 않아도 쓸 수 있음), 시작 전 화면에는 화면에 보이는 거리가 200m를 넘을 때만 있음 | 열린 코스의 도착지는 두 끝 가운데 가까운 쪽, 고리 코스의 도착지는 25m 간격 지점 가운데 가장 가까운 곳. 도착지까지 직선으로 1,000m 안이면 도보, 넘으면 대중교통. 고리 코스 위나 바로 옆에 있으면 도착지가 현재 위치와 비슷할 수 있음. 기기에 깔린 지도 앱을 URL scheme으로 열고, 사용자 위치를 출발지 좌표로 넘기지 않음(주소를 만드는 함수에 사용자 위치를 받는 자리가 없음). 네이버 지도에는 도착지 좌표, 이동 수단, 코스 제목, 앱 패키지 이름을 넘기고, 카카오맵에는 도착지 좌표와 이동 수단을 넘김. `kKakaoRouteWithoutStart`를 `false`로 바꾸면 카카오맵에는 도착지 좌표만 넘기며, 어느 값이든 출발지 좌표는 넘기지 않음. 앱 `d5b76466`에서 카카오맵 출발지 `sp`를 뺐고, 그 전에는 좌표가 있으면 `sp`에 넣었음. `sp`를 뺀 뒤의 동작은 실기기 가운데 Android만 확인함(앱 세션, 2026-12-01, Android 17 기기 한 대, 카카오맵 6.32.0). 두 앱 모두 위치 권한이 있으면 카카오맵이 출발지를 현재 위치로 채웠고, 카카오맵에만 권한이 없거나 위치 서비스가 꺼져 있으면(두 경우 모두 먼 코스로만 확인) 출발지가 비어 있었음. iPhone은 확인하지 않음(앱이 08-20 전에 확인하기로 함) | 길찾기 코드는 좌표를 저장하지 않음 (저장하는 것은 고른 지도 앱뿐). 지도 앱이 받은 뒤의 처리·저장 위치는 미확인 (서버로 보내는지도 미확인) | 해당 여부를 정하지 않음 | 미확인 (지도 앱이 받은 뒤의 처리) | 길찾기 코드는 좌표를 저장하지 않음. 지도 앱이 받은 뒤의 보유 기간은 미확인 | 길찾기 코드가 저장한 좌표가 없음. 지도 앱이 받은 뒤의 삭제 방식은 미확인 | `lib/features/courses/presentation/_widgets/course_detail_panel.dart:171-175`, `lib/features/runs/presentation/_widgets/pre_start_panel.dart:16-31`, `lib/features/runs/presentation/_widgets/pre_start_panel.dart:197-205`, `lib/core/location/location_service.dart:186-207`, `lib/features/courses/presentation/_widgets/course_directions_button.dart:80-96`, `packages/geo/lib/directions_target.dart:32-75`, `lib/features/courses/domain/directions_uri.dart:50-163`, `lib/features/courses/application/directions_launcher.dart:34-37`, `lib/features/courses/application/directions_app_preference.dart:22-44` (앱 `b5374f35`, 2026-12-01 확인). 실기기 결과는 앱 `049e2f21`의 quick 261201-dmw SUMMARY 3번에서 읽음(2026-12-01) |

- 라우터 접속 기록의 가림 처리: 요청 경로의 좌표 구간을 가리고, 라우터 열쇠 헤더를 지우고, 접속 IP는 앞부분만 남깁니다 (`infra/router/Caddyfile:24-41`). 라우터의 호스트 이름과 고정 IP는 이 목록에 적지 않습니다.
- 소셜 연결 끊기의 요청은 Firebase에 저장하지 않고 각 제공자 API로 갑니다 (Google 행도 Firebase·GCP의 처리가 아니라 Google 계정에서 이 앱의 승인을 취소하는 요청입니다). 이 요청이 제3자 제공인지 같은 법적 구분은 Phase 7에서 합니다.
- Phase 7 반영 (2026-11-28, D-28 ③⑦): 네이버클라우드 여섯 칸(위수탁 계약 `NCP_DPA`, 처리 위치 `NCP_LOCATION`, 지도 SDK 전송 항목 `NCP_SDK_ITEMS`, 보유 기간 `NCP_RETENTION`, API HUB 처리 위치 `NCP_HUB`, 네이버㈜ `NAVER_CORP`)을 07-05에서 모두 확인하지 못했다(`unknown`). 사용자 지시는 「확인된 것만 쓰자」이고, 그 범위는 「여섯 칸 모두 빼고 확인된 것만」이다: 여섯 칸은 처리방침에 쓰지 않고, 네이버클라우드는 확인된 사실(Maps·NAVER API HUB 이용, 앱 용도: 지도 표시·주소↔좌표 변환·지역 검색)만 쓴다. 출처: NCP 콘솔 대시보드(이용 서비스 Maps·NAVER API HUB, 2026-11-28), 07-EVIDENCE `## 07-05 네이버클라우드 답`(`NCP_ANSWERS=user-directed`, Phase 7 D-28 ③⑦)

## E. 기기·알림·분석·크래시

| 항목 | 범주 | 출처 | 목적 | 저장 위치(리전) | 수탁자 | 국외 이전 | 보유 기간 | 삭제 방식 | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| `users/{uid}/fcmTokens/{token}` (`token`, `platform`, `locale`, `updatedAt`, `expireAt`. `platform`은 android 또는 ios, `locale`은 ko·en·ja) | 알림 | 기기의 FCM 등록 토큰 (앱이 기록. 익명 사용자는 쓸 수 없음) | 푸시 알림을 보낼 기기 주소 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회). 알림 발송을 맡는 FCM은 Google 시설 (위치 선택 불가, 공식 문서) | Google (Firebase·GCP) | 토큰 문서는 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」). FCM 발송은 있을 수 있음. Google이 시설을 둔 곳 어디서나 처리 (공식 문서) | 앱이 `expireAt`을 30일 뒤로 씀 (규칙 상한 60일). TTL 정책 없음 (근거: dev CLI, 2026-11-26 조회). FCM의 installation ID는 삭제 API 호출까지. 이후 180일 안에 제거 (공식 문서) | 탈퇴 시 삭제. 실패하면 TTL에 맡김 (dev에는 TTL 정책 없음, 근거: dev CLI, 2026-11-15 조회). 알림 끄기·로그아웃 때 앱이 이 기기의 토큰 문서를 지움. 삭제 안내에는 「지워짐」으로 씀. prod에서 `fcmTokens.expireAt` TTL 정책을 켬을 전제로 함 (Phase 6 D-33 ②, 사용자 결정) | `firestore.rules:470-481`, `lib/features/notifications/domain/fcm_token.dart:17`, `functions/src/auth/delete_user_account.ts:381-392`, `lib/features/notifications/application/notification_settings_notifier.dart:29-33`, 공식 문서: firebase.google.com/support/privacy |
| Firebase Analytics (사용자 ID로 붙이는 uid, 사용자 속성 `guest_mode`(익명 여부), 앱이 직접 보내는 이벤트 `onboarding_completed`와 화면 조회, 개발용 화면의 시험 이벤트 `dev_tools_test_event`. SDK가 코드 없이 모으는 항목 (공식 문서, 2026-11-28 조회): ① 자동 수집 이벤트 — 문서가 앱(Android·iOS)에 적용된다고 표시한 것: `first_open`, `session_start`, `user_engagement`, `screen_view`, `app_update`, `app_remove`, `app_clear_data`, `app_exception`, `os_update`, `error`, `firebase_campaign`, `notification_receive`(Android만), `notification_foreground`, `notification_open`, `notification_dismiss`, `first_visit`(Android 인스턴트 앱). 문서의 발생 조건이 광고·인앱 결제·Dynamic Links·In-App Messaging인 `ad_click`, `ad_exposure`, `ad_impression`, `ad_query`, `ad_reward`, `adunit_exposure`, `in_app_purchase`, `app_store_refund`, `app_store_subscription_cancel`, `app_store_subscription_convert`, `app_store_subscription_renew`, `dynamic_link_app_open`, `dynamic_link_app_update`, `dynamic_link_first_open`, `firebase_in_app_message_action`, `firebase_in_app_message_dismiss`, `firebase_in_app_message_impression`(iOS)은 그 기능의 SDK가 기준 커밋 `pubspec.yaml` 직접 의존성에 없음. 모든 이벤트에 붙는 기본 매개변수 `app_version`, `firebase_screen_id`, `firebase_screen_class`와 세션마다 자동으로 만드는 세션 ID·세션 번호. ② 사용자 차원 — 앱 스토어, 앱 버전, 도시·대륙·국가·지역·하위 대륙(트래픽의 IP 주소로 추정), 기기 브랜드, 기기 카테고리, 기기 모델, 언어(기기 OS의 언어 설정), 신규/기존(첫 실행 뒤 7일 기준), 운영체제, OS 버전, 플랫폼. ③ 앱 인스턴스 ID (SDK가 앱 설치마다 자동으로 만들어 붙임). ④ 나이·성별·관심분야: 문서는 iOS 앱은 IDFA를 모아야 이 세 차원을 만든다고 적고, Google 신호를 켜면 더 많은 인구통계·관심분야 데이터를 준다고 적음. 수집하지 않음(Android 광고 ID 끔·iOS 광고 식별자 값 없음·Google 신호 꺼짐, D-32·D-37). 처리방침에 적지 않음. ⑤ 광고 식별자: 광고 ID 수집 끔(Android 매니페스트 `google_analytics_adid_collection_enabled` false, D-32). iOS는 광고 식별자 지원 모듈은 연결되지만 ATT 권한 요청이 없어 값을 받지 못함(최소 iOS 15.6, `NSUserTracking` 키 없음, ATT 요청 코드·패키지 없음, Phase 7 D-37)) | 분석·크래시 | 앱 사용 중 SDK가 기록 | 앱 사용 분석. 앱 설정 스위치로 끌 수 있음: 「설정 → 개인정보 → 분석 · 오류 정보 보내기」 (Phase 7 D-09, 결정 목록 N5). 둘러보기·정식 회원 모두에게 보이고 기본값은 켜짐. 끈 값은 SDK가 다음 실행에도 유지함 (공식 문서. 앱은 실행할 때 다시 부르지 않음, 사용자 결정 accept-sdk 2026-11-30) | Google 시설 (위치 선택 불가, 공식 문서) | Google (Firebase·GCP). 데이터 공유(Google 제품 및 서비스) 꺼짐, 데이터 처리 약관 수락, Google 신호 꺼짐 (콘솔 확인 2026-11-28, Phase 7 D-28 ⑨. dev Firebase 프로젝트에 연결한 SlimPumpkin Analytics 계정·속성을 오케스트레이터가 사용자 브라우저에서 읽음. 데이터 처리 약관은 처음 수락되지 않았고 사용자가 2026-11-28에 수락한 뒤 다시 확인함. 운영 프로젝트가 생기면 다시 확인하고, Google 신호는 속성 설정이라 새 속성마다 다시 봄. 출처: 07-EVIDENCE `## 07-05 콘솔 답`) | 있을 수 있음. Google이 시설을 둔 곳 어디서나 처리 (공식 문서) | 최대 14개월 (설정 미확인. 표준 속성의 선택지는 2개월과 14개월, 공식 문서) | 앱이 삭제 API를 부르지 않음. 서비스의 보존 기간에 따름 | `lib/core/router/auth_guard.dart:592-593`, `lib/core/analytics/analytics_service.dart:53-56`, `lib/features/onboarding/presentation/onboarding_screen.dart:198`, `lib/features/demo/presentation/demo_screen.dart:998`, `lib/core/analytics/analytics_observer.dart:56-60`, `pubspec.yaml`, `android/app/src/main/AndroidManifest.xml:83-84`, `ios/Runner.xcodeproj/project.pbxproj:472`, `lib/features/privacy/application/analytics_collection_notifier.dart:42-50`, `lib/features/privacy/application/analytics_collection_notifier.dart:74`, `lib/features/settings/presentation/app_settings_sections.dart:42-47`, `lib/l10n/app_ko.arb:630-631`, 공식 문서: firebase.google.com/docs/reference/android/com/google/firebase/analytics/FirebaseAnalytics (2026-11-30 조회), 공식 문서: support.google.com/analytics/answer/7667196, 공식 문서: support.google.com/analytics/answer/9234069 (2026-11-28 조회), 공식 문서: support.google.com/analytics/answer/9268042 (2026-11-28 조회), 공식 문서: firebase.google.com/support/privacy |
| Firebase Crashlytics (사용자 식별자로 붙이는 uid, 사용자 정의 키 `flavor`, 오류와 스택) | 분석·크래시 | 앱에서 오류가 날 때 SDK가 기록 | 오류 추적. 앱 설정 스위치로 끌 수 있음: 「설정 → 개인정보 → 분석 · 오류 정보 보내기」 (Phase 7 D-09, 결정 목록 N5). 끈 값은 SDK가 다음 실행에도 유지함. 끄면 다음 실행부터 수집이 멈추고, 끈 그 실행 동안은 켜진 채임 (공식 문서). 끌 때 앱이 기기에 남은 미전송 오류 보고를 지움 | Google 시설 (위치 선택 불가, 공식 문서) | Google (Firebase·GCP) | 있을 수 있음. Google이 시설을 둔 곳 어디서나 처리 (공식 문서) | 90일 (공식 문서). 90일이 지나면 지우기 시작 (완료 시점은 공식 문서에 없음, Phase 6 D-33 ② 표기) | 앱이 삭제 API를 부르지 않음. 서비스의 보존 기간에 따름 | `lib/core/router/auth_guard.dart:594`, `lib/core/bootstrap.dart:170-191`, `lib/features/privacy/application/analytics_collection_notifier.dart:74-77`, 공식 문서: firebase.google.com/docs/reference/swift/firebasecrashlytics/api/reference/Classes/Crashlytics (2026-11-30 조회), 공식 문서: firebase.google.com/docs/reference/android/com/google/firebase/crashlytics/FirebaseCrashlytics (2026-11-30 조회), 공식 문서: firebase.google.com/support/privacy |
| App Check 기기 증명 토큰 (출시 빌드는 Android Play Integrity, iOS DeviceCheck) | 기기 | 기기의 증명 서비스가 발급하고 SDK가 붙여 보냄 | Cloud Functions 호출이 정식 앱에서 왔는지 확인 (남용 방지) | Google 시설 (위치 선택 불가, 공식 문서) | Google (Firebase·GCP) | 있을 수 있음. Google이 시설을 둔 곳 어디서나 처리 (공식 문서) | 토큰 최대 7일, 재전송 방지 토큰 최대 30일 (공식 문서) | 해당 없음 (앱이 저장하지 않음). 토큰은 유효 기간에 따름 (공식 문서). 앱이 저장하지 않아 삭제 안내 남는 데이터 표에서 뺌 (Phase 6 D-33 ②, 사용자 결정) | `lib/core/bootstrap.dart:145-156`, `functions/src/index.ts:36`, `functions/src/auth/delete_user_account.ts:171`, 공식 문서: firebase.google.com/support/privacy |
| Remote Config 가져오기 (로그인 수단을 켜고 끄는 키 `auth_provider_{id}_enabled`, SDK가 쓰는 Firebase installation ID) | 기기 | 앱이 Remote Config 서버에서 값을 받음 | 로그인 수단을 켜고 끄기 (긴급 차단 스위치) | Google 시설 (위치 선택 불가, 공식 문서) | Google (Firebase·GCP) | 있을 수 있음. Google이 시설을 둔 곳 어디서나 처리 (공식 문서) | 삭제 API 호출까지. 이후 180일 안에 제거 (공식 문서) | 앱이 삭제 API를 부르지 않음. 서비스의 보존 기간에 따름 | `lib/core/auth/provider_id.dart:64-65`, `lib/core/auth/auth_strategies_registry.dart:138-141`, 공식 문서: firebase.google.com/support/privacy |
| 기기 안 설정 (`SharedPreferences`의 언어, 테마, 온보딩 본 버전, 알림 수신 설정, 이 기기에 등록한 FCM 토큰 키, 약관 동의 기록 사본, 권한을 물었는지 여부, 따라가기 모드, 길찾기 앱 선택, 닫은 공지 문구, 「분석 · 오류 정보 보내기」 스위치 값) | 기기 | 사용자 선택과 앱 상태 | 다음 실행 때 설정을 되살림. 약관 동의 사본은 익명 사용자의 동의 추적과 오프라인 대비 | 기기 안에만 저장 (서버로 보내지 않음) | 없음 (기기 안) | 해당 없음 (기기 안) | 기기 안에 남음. 등록 토큰 키는 로그아웃 때 앱이 지움. 그 밖의 키가 지워지는 시점은 미확인 | 탈퇴 때 서버에서 지우는 대상이 아님 (기기 안). 등록 토큰 키는 로그아웃 때 앱이 지움 | `lib/core/providers/locale_provider.dart:33`, `lib/core/providers/theme_provider.dart:22`, `lib/features/onboarding/presentation/onboarding_notifier.dart:45`, `lib/features/notifications/application/notification_settings_notifier.dart:27`, `lib/features/notifications/application/notification_settings_notifier.dart:29-37`, `lib/features/terms/presentation/terms_notifier.dart:19-27`, `lib/features/terms/presentation/terms_notifier.dart:39`, `lib/core/location/location_service.dart:21`, `lib/features/runs/application/run_notification_permission.dart:11`, `lib/features/runs/application/tracking_mode_preference.dart:13`, `lib/features/courses/application/directions_app_preference.dart:22`, `lib/features/home/application/dismissed_announcement.dart:19`, `lib/features/privacy/application/analytics_collection_notifier.dart:39` |
| Facebook SDK 자동 이벤트 (자동 이벤트 기록·광고 ID 수집 끔(Android 매니페스트·iOS Info.plist 키 false, Meta 대시보드 토글 끔, Phase 7 D-06). 끈 뒤 Events Manager로 전송이 없음을 확인하지는 않음) | 분석·크래시 | Facebook 로그인용 SDK. Meta 문서상 자동 이벤트 기록은 SDK를 넣으면 기본으로 켜짐 (공식 문서). 앱이 끔 | 앱이 쓰는 곳 없음. Facebook 로그인 SDK의 기본 동작이라 앱에서 끔. 결정 목록 N1 | 미확인 (Meta 쪽 처리·저장 위치). 자동 이벤트 기록을 껐고, 끈 뒤 실제 전송 여부는 확인하지 않음 | Meta (Facebook SDK). 자동 이벤트를 끄므로 처리방침에 Meta로의 전송을 적지 않음 (Phase 7 D-06) | 미확인 (자동 이벤트 기록을 끔) | 미확인 (자동 이벤트 기록을 끔) | 미확인 (자동 이벤트 기록을 끔) | `android/app/src/main/AndroidManifest.xml:61-68`, `android/app/src/main/AndroidManifest.xml:75-79`, `ios/Runner/Info.plist:79-84`, `ios/Runner/Info.plist:91-94`, Meta 대시보드 토글: 사용자 보고 (07-EVIDENCE `## 07-07 앱 작업 보고`), 공식 문서: developers.facebook.com/docs/app-events/getting-started-app-events-android |

- Analytics와 Crashlytics에는 로그인할 때마다 uid를 붙입니다 (`lib/core/router/auth_guard.dart:592-594`). 수집을 끄는 호출(`setAnalyticsCollectionEnabled`, `setCrashlyticsCollectionEnabled`)은 앱 설정 스위치 「설정 → 개인정보 → 분석 · 오류 정보 보내기」가 부르는 `change()` 안에만 있습니다 (`lib/features/privacy/application/analytics_collection_notifier.dart:57-100`). 끄면 두 SDK의 수집을 끄고 기기에 남은 미전송 오류 보고를 지웁니다(74·75·77행). 기본값은 켜짐입니다(45행). 앱은 실행할 때 이 값으로 SDK를 다시 부르지 않고, 두 SDK가 설정을 스스로 유지합니다 (공식 문서. 사용자 결정 accept-sdk, 07-EVIDENCE `## 07-08 앱 사실`). Crashlytics는 끈 그 실행이 끝날 때까지 켜진 채이고 다음 실행부터 꺼집니다 (공식 문서). 동의를 받는 호출 `setConsent`는 `lib`, `android/app/src`, `ios/Runner` 어디에도 없습니다. 처리방침의 거부 방법은 이 메뉴 경로입니다 (Phase 7 D-09, 결정 목록 N5).
- 탈퇴 함수는 Analytics·Crashlytics의 데이터를 지우는 API를 부르지 않습니다. 탈퇴 뒤에도 이 두 서비스에 붙은 uid는 각 서비스의 보존 기간(Analytics는 최대 14개월(설정 미확인), Crashlytics는 90일)에 따라 남습니다.
- Facebook 관련 매니페스트 설정은 앱 ID·클라이언트 토큰(`android/app/src/main/AndroidManifest.xml:61-68`)과 자동 이벤트 기록·광고 ID 수집을 끄는 두 키(`android/app/src/main/AndroidManifest.xml:75-79`, 값 false)입니다. iOS `Info.plist`의 두 키도 `<false/>`입니다 (`ios/Runner/Info.plist:91-94`). Meta 앱 대시보드의 자동 이벤트 로깅 설정도 껐습니다 (사용자 보고 2026-11-28, 07-EVIDENCE `## 07-07 앱 작업 보고`). Meta 문서는 Android SDK가 통합되면 자동 이벤트 기록이 기본으로 켜진다고 적습니다 (공식 문서: developers.facebook.com/docs/app-events/getting-started-app-events-android). 병합된 매니페스트와 끈 뒤의 실제 전송 여부는 확인하지 않았습니다.
- 개발용 화면의 시험 이벤트 `dev_tools_test_event`가 출시 빌드에서 보이는지는 확인하지 못했습니다 (「미확인」).

## F. 서버 보조 컬렉션

| 항목 | 범주 | 출처 | 목적 | 저장 위치(리전) | 수탁자 | 국외 이전 | 보유 기간 | 삭제 방식 | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| `rate_limits/{docId}` (`count`, `windowStart`, `expireAt`. 문서 ID에 uid 또는 해시가 들어가고 IP와 이메일은 원문이 아니라 SHA-256 앞 32자) | 서버 보조 | Functions가 요청 횟수를 셈 (규칙에 허용 항목이 없어 클라이언트는 접근할 수 없음) | 요청 횟수 제한 (가입 수단 조회, 시험 푸시 같은 호출의 남용 방지) | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」) | 모든 기록에 만료 시각(`expireAt`, 제한 창 60초나 600초가 끝나는 시각)을 쓰고 Firestore TTL 정책이 지움. 공식 문서상 보통 만료 뒤 24시간 안이고 상한은 보장되지 않음. 해시 문서의 삭제 안내 표기는 「7일 안」 (Phase 6 D-40, 사용자 결정). TTL 정책을 켠 프로젝트에서만 참 (dev는 켜짐, 근거: dev CLI, 2026-11-26 조회) | uid가 든 문서는 탈퇴와 운영자 도구 계정 전체 삭제 때 지움(`deleteUidRateLimitDocs`). 그 단계가 실패하면 같은 만료 시각과 TTL 정책으로 지워짐. IP·이메일 해시로 된 문서는 탈퇴로 찾을 수 없어 TTL 정책이 지움 | `functions/src/shared/rate_limit.ts:4-6`, `functions/src/shared/rate_limit.ts:25-30`, `functions/src/shared/rate_limit.ts:66-75`, `functions/src/shared/rate_limit.ts:103-105`, `functions/src/shared/rate_limit.ts:185`, `functions/src/shared/rate_limit.ts:265`, `functions/src/shared/client_ip_hash.ts:11-28`, `functions/src/email/email_hash.ts:22-27`, `functions/src/auth/lookup_sign_in_methods.ts:121-139`, `functions/src/auth/delete_user_account.ts:403-404`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:672-676`, `docs/guide.md:4298-4303`, `docs/guide.md:4333-4335`, 공식 문서: firebase.google.com/docs/firestore/ttl |
| `mail/{id}` (`to` 수신 주소, `message` 인증·비밀번호 재설정 링크가 든 메일 본문) | 서버 보조 | Functions가 인증 메일·비밀번호 재설정 메일을 보낼 때 기록 (클라이언트 접근 차단) | 메일 발송 대기열 (Trigger Email 확장이 읽어 보냄). 현재 미사용 (dev 기준). prod 설정에 따름 | Firestore `asia-northeast3` (근거: dev CLI, 2026-11-15 조회) | Google (Firebase·GCP). 메일 발송 모드가 `kit`이면 SMTP 발송 서비스가 더해짐 (결정 목록 N6, P1) | 미확인 (prod 리전에 따름. dev는 서울 리전, 근거: dev. 결정 목록 「prod 리전」). SMTP 발송 서비스 쪽은 미확인 | 확장 TTL 설정 1일 (근거: 설정 파일). dev에는 TTL 정책 없음, Trigger Email 확장 설치 안 됨 (근거: dev CLI, 2026-11-15 조회) | 탈퇴 단계에 없음. 확장 TTL에 맡김 (dev에는 확장 설치 안 됨·TTL 정책 없음, 근거: dev CLI, 2026-11-15 조회). `mail` 대기열 발송은 prod에서 켜지 않음을 전제로 삭제 안내 표에서 뺌. 켜려면 삭제 안내 표에 행을 먼저 더함 (Phase 6 D-33 ②, 사용자 결정) | `functions/src/email/send_verification_mail.ts:195`, `functions/src/email/send_password_reset_mail.ts:315`, `firestore.rules:326-328`, `extensions/firestore-send-email.env:6-8`, `lib/core/config/app_config.dart:232-239` |

- dev의 `emailDelivery`는 빈 값이고, 빈 값이면 Firebase Authentication 기본 메일로 동작합니다. 그래서 dev에서는 `mail` 컬렉션과 SMTP 발송 서비스를 쓰지 않습니다 (`config/dev.json:19`, `lib/core/config/app_config.dart:232-239`, 근거: dev). prod에서 `kit`을 쓰면 SMTP 발송 서비스가 수탁자로 더해집니다 (결정 목록 N6, P1).

## G. 탈퇴 때 지워지는 것과 남는 것

| 데이터 | 탈퇴 시 처리 | 근거 |
|---|---|---|
| Storage `users/{uid}/` 아래 객체 전부 | 삭제. 실패하면 탈퇴를 멈추고 다시 시도할 수 있음. 지운 객체는 소프트 삭제로 7일 보관 (근거: dev CLI, 2026-11-15 조회). 삭제 안내 상한: 삭제 뒤 최대 7일. prod 설정이 이 값 이하여야 함 (Phase 6 D-33 ②, 사용자 결정) | `functions/src/auth/delete_user_account.ts:223-227`, `functions/src/auth/delete_user_account.ts:138-145` |
| Firebase Auth 계정 | 삭제. 삭제 요청 뒤 180일 안에 라이브·백업 시스템에서 제거 (공식 문서) | `functions/src/auth/delete_user_account.ts:291`, 공식 문서: firebase.google.com/support/privacy |
| `identity_index` 중 `firebaseUid == uid` | 삭제 | `functions/src/auth/delete_user_account.ts:325-346` |
| `users/{uid}` 문서 (`termsAccepted`, 연결된 제공자, 이메일 사본 등) | 삭제 | `functions/src/auth/delete_user_account.ts:325-346` |
| `users/{uid}/fcmTokens/*` | 삭제. 실패하면 TTL에 맡김 (dev에는 TTL 정책 없음, 근거: dev CLI, 2026-11-15 조회). 삭제 안내에는 「지워짐」으로 씀. prod에서 `fcmTokens.expireAt` TTL 정책을 켬을 전제로 함 (Phase 6 D-33 ②, 사용자 결정) | `functions/src/auth/delete_user_account.ts:381-392`, `lib/features/notifications/domain/fcm_token.dart:17` |
| `runs` 중 `userId == uid` | 삭제 (탈퇴 정리 트리거 `cleanupUserData`와 운영자 도구 두 범위 `account`·`records`, `deleteRunningPencilUserData`) | `functions/src/running_pencil/user_data_cleanup.ts:203-212`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855` |
| `location_use_records` 중 `uid == uid` (위치정보 확인자료) | 삭제. 기록 문서 삭제 트리거(`onRunWritten`)와 정리 helper가 지체 없이 파기 (Phase 6 D-41) | `functions/src/running_pencil/location_use_records/on_run_written.ts:210-213`, `functions/src/running_pencil/user_data_cleanup.ts:236-243`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855` |
| `users/{uid}/badges/*` | 삭제 (탈퇴 정리 트리거 `cleanupUserData`와 운영자 도구 두 범위 `account`·`records`, `deleteRunningPencilUserData`) | `functions/src/running_pencil/user_data_cleanup.ts:265-273`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:850-855` |
| `courses` 중 `creatorId == uid`이고 공개하지 않은 코스 (비공개 `private`, 그리고 `public`이 아닌 값: 다음 마일스톤의 검수 요청에 쓸 `pending`과 값 없음. 앱의 공개 범위 값은 `private`·`public` 둘뿐) | 삭제 (탈퇴 정리 트리거와 운영자 도구 계정 전체 삭제, `deleteRunningPencilUserData`) | `lib/features/courses/domain/course_visibility.dart:9-17`, `firestore.rules:344-345`, `functions/src/running_pencil/user_data_cleanup.ts:221-231`, `functions/src/running_pencil/cleanup_user_data.ts:63-68`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:678-683` |
| `courses` 중 `creatorId == uid`이고 공개한 코스 | 남음. 만든 사람의 식별자(`creatorId`)만 연결 (결정 목록 U6-가). 삭제 안내에 적는 남는 기간: 서비스를 운영하는 동안 (Phase 6 D-01·D-39, 사용자 결정) | `functions/src/running_pencil/user_data_cleanup.ts:10-24`, `functions/src/running_pencil/user_data_cleanup.ts:221-231` |
| `rate_limits` 중 uid가 들어간 문서 | 삭제 (`deleteUidRateLimitDocs`). 실패하면 만료 시각과 TTL 정책 | `functions/src/shared/rate_limit.ts:66-75`, `functions/src/auth/delete_user_account.ts:403-404`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:672-676` |
| `rate_limits` 중 IP·이메일 해시로 된 문서 | 탈퇴로 찾을 수 없음. 만료 시각과 TTL 정책이 지움. 삭제 안내 표기 「7일 안」 (Phase 6 D-40) | `functions/src/shared/rate_limit.ts:57-58`, `functions/src/shared/rate_limit.ts:103-105`, `docs/guide.md:4333-4335`, dev CLI: gcloud firestore fields ttls list (2026-11-26, 06-EVIDENCE 중간 보고 ②) |
| `mail` 중 그 사용자 주소가 든 문서 (dev에서는 쓰지 않음) | 삭제하지 않음. 확장 TTL 설정 1일에 맡김 (dev에는 확장 설치 안 됨·TTL 정책 없음, 근거: dev CLI, 2026-11-15 조회). `mail` 대기열 발송은 prod에서 켜지 않음을 전제로 삭제 안내 표에서 뺌. 켜려면 삭제 안내 표에 행을 먼저 더함 (Phase 6 D-33 ②, 사용자 결정) | `functions/src/auth/delete_user_account.ts`, `extensions/firestore-send-email.env:6-8` (탈퇴 함수에 해당 단계 없음) |
| Analytics·Crashlytics에 붙은 uid | 앱이 삭제 API를 부르지 않음. 서비스의 보존 기간에 따름 (Analytics 최대 14개월 (설정 미확인. 표준 속성의 선택지는 2개월과 14개월, 공식 문서), Crashlytics 90일) | `functions/src/auth/delete_user_account.ts`, `functions/src/running_pencil/cleanup_user_data.ts` (해당 호출 없음) |
| Cloud Functions 로그의 uid | 앱이 지우지 않음. 로그 보존 기간에 따름 (dev 기본 로그 버킷 30일, 근거: dev CLI, 2026-11-15 조회). 운영자 삭제 도구의 실행 기록도 같은 보존 기간. 삭제 안내 상한: 최대 30일. prod 설정이 이 값 이하여야 함 (Phase 6 D-33 ②, 사용자 결정) | `functions/src/auth/delete_user_account.ts:384-391`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:975-985` |
| 제공자 쪽 앱 연결 (여섯 제공자) | 탈퇴 전에 여섯 제공자 모두 연결 해제 단계가 있음. 건너뛸 수 있음. 건너뛰면 사용자가 제공자 설정에서 직접 해제(앱 안내 문구). Apple Android 경로의 해제 여부는 미확인 (구간 D) | `lib/features/settings/data/disconnect/disconnect_steps.dart:35-48`, `lib/l10n/app_ko.arb:365`, `lib/l10n/app_ko.arb:373`, `lib/l10n/app_ko.arb:378` |
| 운영자 삭제 도구 (메일 요청) | 범위 `account`: 탈퇴와 같은 단계(Storage `users/{uid}/`, Auth 단건 삭제, `identity_index`, `users/{uid}`, `fcmTokens`, uid `rate_limits`, 기록, 뱃지, 공개하지 않은 코스, 확인자료)를 지우고 공개한 코스는 남김. 범위 `records`: 기록 전부, 뱃지 전부, 확인자료를 지우고 계정·`users/{uid}`·코스·Storage는 남김. `records`의 삭제 안내 이름은 「뱃지와 기록 모두 삭제」 (Phase 6 D-38). 기본은 지울 개수만 보이는 dry-run이고 `--apply` 때 uid를 다시 입력. 제공자 연결은 끊지 않음. 실행 기록은 Cloud Logging에만 (Phase 6 D-07·D-43) | `functions/src/running_pencil/operator/operator_delete_user_data.ts:631-691`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:838-862`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:909-910`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:321`, `functions/src/running_pencil/operator/account_deletion_steps.ts:85-92`, `functions/src/running_pencil/operator/account_deletion_steps.ts:115-125`, `infra/operator/delete_user_data.mjs:6-7`, `infra/operator/delete_user_data.mjs:534-546`, `docs/operator-delete-tool.md:9-12`, `docs/operator-delete-tool.md:62-71`, `docs/operator-delete-tool.md:166` |

- 앱 안 메뉴 이름은 「회원탈퇴」입니다 (`lib/l10n/app_ko.arb:350`).
- 탈퇴는 5분 안에 다시 로그인한 토큰을 요구합니다 (`functions/src/auth/delete_user_account.ts:183-203`).
- 탈퇴는 호출 즉시 실행됩니다. 다만 Firebase Authentication 데이터는 삭제 요청 뒤 180일 안에 라이브·백업 시스템에서 제거되므로 (공식 문서: firebase.google.com/support/privacy), 삭제 안내의 상한 표현은 「서비스에서의 삭제」와 「백업에서의 제거」를 나눠 써야 합니다 (Phase 6 연구에서 확정). dev 프로젝트는 Firestore PITR이 꺼져 있고(버전 보존 기간 1시간) 백업 일정이 없으며, Storage 기본 버킷의 소프트 삭제 기간은 7일입니다 (근거: dev CLI, 2026-11-15 조회, 구간 H). prod 값은 아닙니다.
- 지원 이메일로 받은 계정 삭제 요청은 요청을 받은 날부터 10일 안에 운영자 삭제 도구로 처리하고 결과를 답장으로 알림 (Phase 6 D-29, 개인정보 보호법 시행령 제43조③, 운영 절차 `USER-TASKS.md` 작업 13). 「뱃지와 기록 모두 삭제」 요청은 본인 확인 뒤 지체 없이 처리 (Phase 6 D-12·D-38)
- 공개한 코스는 탈퇴 뒤에도 남고 공개하지 않은 코스는 탈퇴 때 지운다 (결정 목록 U6-가·U6-나). 사용자는 탈퇴 전에 자기 코스를 하나씩 지울 수도 있다 (`lib/features/courses/data/course_repository.dart:327`).
- 앱의 기록 삭제와 「뱃지와 기록 모두 삭제」는 계정을 남기므로 기기에 남은 원시 로그·오프라인 캐시가 기록을 다시 올릴 수 있다. 운영자 도구는 1시간 뒤 같은 명령으로 다시 확인한다 (`docs/operator-delete-tool.md` 「1시간 뒤 다시 확인」).

## H. 리전·보존 기간

| 대상 | 값 | 근거 종류 | 근거 |
|---|---|---|---|
| Cloud Functions 리전 (코드 상수) | `asia-northeast3` | 코드 | `functions/src/shared/region.ts:2`, dev CLI: gcloud functions list (2026-11-15) |
| 배포된 함수의 실제 리전 | `asia-northeast3` (배포된 함수 모두) | dev CLI | dev CLI: gcloud functions list (2026-11-15) |
| Firestore 위치 | `asia-northeast3` (기본 데이터베이스, Native 모드) | dev CLI | dev CLI: gcloud firestore databases list (2026-11-15), `docs/kit-fork.md:543`, `functions/src/running_pencil/region/on_course_written.ts:23` |
| Firestore TTL 정책 (`fcmTokens.expireAt`, `mail`, `rate_limits`, `location_use_records`) | `rate_limits.expireAt`·`location_use_records.expireAt` 켜짐(ACTIVE), `fcmTokens.expireAt`·`mail` 없음 (근거: dev CLI, 2026-11-26 조회, 06-EVIDENCE 중간 보고 ②·⑥). 삭제 안내에는 `fcmTokens`를 「지워짐」으로 씀. prod에서 `fcmTokens.expireAt` TTL 정책을 켬을 전제로 함 (Phase 6 D-33 ②, 사용자 결정). `mail` 대기열 발송은 prod에서 켜지 않음을 전제로 삭제 안내 표에서 뺌. 켜려면 삭제 안내 표에 행을 먼저 더함 (Phase 6 D-33 ②, 사용자 결정) | dev CLI | dev CLI: gcloud firestore fields ttls list (2026-11-26) |
| Storage 기본 버킷 위치 | `asia-northeast3` (단일 리전) | dev CLI | dev CLI: gcloud storage buckets list (2026-11-15) |
| 라우터 VM zone | `asia-northeast3-a`. 조회 때 상태는 중지됨(TERMINATED) | dev CLI | dev CLI: gcloud compute instances list (2026-11-15), `infra/router/deploy.sh:47`, `infra/router/RUNBOOK.md:68` |
| Trigger Email 확장 설치 여부 | 설치 안 됨 (dev 프로젝트에 설치된 확장 없음). 킷 안내 문서는 확장의 처리 함수 리전을 `us-central1`로 적음 | dev CLI | dev CLI: firebase ext:list (2026-11-15), `docs/guide.md:2630` |
| Firebase Authentication 처리 위치 | 미국 데이터센터에서만 운영 | 공식 문서 | 공식 문서: firebase.google.com/support/privacy |
| Firebase Authentication 처리 항목과 보존 | 처리 항목: 공식 문서의 Firebase Authentication 표에 사용자 에이전트(User agents)와 IP 주소가 있음. 사용자 에이전트 문자열과 IP 주소는 가입·인증 때 보안을 더하고 남용을 막는 데 씀 (Phase 7 정정, 2026-11-28). 보존: 로그의 IP는 몇 주, 그 밖은 삭제 요청까지. 삭제 뒤 180일 안에 라이브·백업에서 제거. 원문: 「Firebase Authentication keeps logged IP addresses for a few weeks. It retains other authentication information until the Firebase customer initiates deletion of the associated user, after which data is removed from live and backup systems within 180 days.」 사용자 에이전트의 보존 기간은 미확인 (이 문장은 「logged IP addresses」와 「other authentication information」만 이름을 대고 사용자 에이전트가 어느 쪽인지 적지 않음. Phase 7 07-05 요청서가 다룸). 로그의 IP 행은 삭제 안내 표에서 빼고 Phase 7 처리방침에서 다룸 (Phase 6 D-33 ②, 사용자 결정) | 공식 문서 | 공식 문서: firebase.google.com/support/privacy (2026-11-28 조회) |
| Analytics·Crashlytics·FCM·Remote Config·App Check 처리 위치 | Google 시설 (위치 선택 불가). Google이 시설을 둔 곳 어디서나 처리될 수 있음 | 공식 문서 | 공식 문서: firebase.google.com/support/privacy |
| Crashlytics 보존 기간 | 크래시 트레이스와 식별자 90일. 90일이 지나면 지우기 시작 (완료 시점은 공식 문서에 없음, Phase 6 D-33 ② 표기) | 공식 문서 | 공식 문서: firebase.google.com/support/privacy |
| FCM·Remote Config의 installation ID | 삭제 API 호출까지. 이후 180일 안에 제거 | 공식 문서 | 공식 문서: firebase.google.com/support/privacy |
| App Check 토큰 | 토큰 최대 7일, 재전송 방지 토큰 최대 30일. 앱이 저장하지 않아 삭제 안내 남는 데이터 표에서 뺌 (Phase 6 D-33 ②, 사용자 결정) | 공식 문서 | 공식 문서: firebase.google.com/support/privacy |
| Google Analytics 보존 기간 | 최대 14개월 (설정 미확인. 표준 속성의 선택지는 2개월과 14개월, 공식 문서) | 공식 문서 | 공식 문서: support.google.com/analytics/answer/7667196 |
| Firestore PITR | 꺼짐. 버전 보존 기간 1시간. prod에서 켜지 않음을 전제로 삭제 안내 표에서 뺌. 켜려면 삭제 안내 표에 행을 먼저 더함 (Phase 6 D-33 ②, 사용자 결정) | dev CLI | dev CLI: gcloud firestore databases list (2026-11-15) |
| Firestore 백업 일정 | 없음. prod에서 켜지 않음을 전제로 삭제 안내 표에서 뺌. 켜려면 삭제 안내 표에 행을 먼저 더함 (Phase 6 D-33 ②, 사용자 결정) | dev CLI | dev CLI: gcloud firestore backups schedules list (2026-11-15) |
| Storage 소프트 삭제 기간 | 7일 (기본 버킷). 삭제 안내 상한: 삭제 뒤 최대 7일. prod 설정이 이 값 이하여야 함 (Phase 6 D-33 ②, 사용자 결정) | dev CLI | dev CLI: gcloud storage buckets list (2026-11-15) |
| Cloud Logging 보존 기간 | 기본 로그 버킷 30일, 위치 `global`. 삭제 안내 상한: 최대 30일. prod 설정이 이 값 이하여야 함 (Phase 6 D-33 ②, 사용자 결정) | dev CLI | dev CLI: gcloud logging buckets list (2026-11-15) |
| 익명 계정 자동 정리 | dev에서 꺼져 있음 (MVP 내내 끔). prod에서는 켠다 (결정 목록 N3, Phase 6 D-26). prod에서 실제로 켰는지는 미확인 (prod 없음, prod 생성 때 또는 Phase 10에서 확인). 켜면 만든 지 30일이 지난 익명 계정을 그 뒤 언제든 지울 수 있음. 상한 없음. Identity Platform으로 업그레이드한 프로젝트만, 로그인 수단을 연결해 승격한 계정은 지우지 않음 (공식 문서: firebase.google.com/docs/auth/web/anonymous-auth) | dev 설정 기록(문서), 결정, 공식 문서 | `docs/kit-fork.md:514`, `docs/kit-fork.md:619`, 공식 문서: firebase.google.com/docs/auth/web/anonymous-auth |

- prod와 stg 프로젝트는 아직 없고 두 설정 파일은 placeholder이므로, 이 표의 값은 모두 dev 기준입니다 (`lib/core/firebase/firebase_options_prod.dart:2`, `lib/core/firebase/firebase_options_stg.dart:2`, 결정 목록 P1).
- 익명 계정 자동 정리가 dev에서 꺼져 있어 익명 계정(Auth 레코드)은 기한 없이 남습니다. 확인한 경로 안에서 앱은 익명 계정의 약관 동의를 서버에 쓰지 않습니다(구간 A). prod에서는 켜기로 결정 (N3, D-26). 앱 문서는 MVP 동안 끈다고 적음. (`docs/kit-fork.md:514`, 결정 목록 N3)
- Google Analytics 보존 기간은 콘솔 설정값을 확인하지 못해 표준 속성 선택지의 큰 쪽(최대 14개월)으로 적었습니다 (Phase 6 D-24). Cloud Logging 보존 기간은 dev 프로젝트를 CLI로 조회한 값입니다 (2026-11-15).
- Firebase Authentication이 미국에서만 운영된다는 사실은 prod 리전과 상관없이 처리방침의 국외 이전 항목에 들어갑니다 (결정 목록 N2).
- 국외 이전받는 자 (Phase 7 D-28 ⑧): Google LLC, 연락 경로 Firebase 지원 문의 페이지 https://firebase.google.com/support/troubleshooter/contact (2026-11-28). 법인 이름은 콘솔에서 읽은 값이 아니라 사용자가 고른 값이다: Firebase 데이터 처리 약관 당사자는 Google LLC·Google Ireland Limited·Google Asia Pacific Pte. Ltd.(as applicable)이고, dev 프로젝트가 연결된 Cloud 결제 계정의 2026-10 청구서 판매자는 Google Cloud Korea LLC였다. 연락 경로는 약관 12.1이 가리키는 Firebase 개인정보 도움말 페이지에서 유일한 연락 수단임을 확인한 뒤 사용자가 골랐다. 출처: 07-EVIDENCE `## 07-05 콘솔 답`

### prod 전제 (Phase 6 D-42)

삭제 안내의 문장은 prod 프로젝트에 아래 다섯 가지가 된 것을 전제로 참이다. prod는 아직 없다 (결정 목록 P1). 이 목록이 다섯 가지의 유일한 목록이고, 다른 문서는 이 절을 가리킨다.

1. 익명 계정 자동 정리 켜기 (Phase 6 D-26. 앱 `docs/kit-fork.md` 「익명 자동 정리」 절은 MVP 동안 끈다고 적음. 삭제 안내에 쓸지는 Phase 6 D-33 ①)
2. `rate_limits`의 `expireAt` TTL 정책 켜기 (Phase 6 D-40. 앱 `docs/kit-fork.md` 사람 작업 12, `docs/guide.md` 「호출 횟수 제한 기록 정리」)
3. 탈퇴 정리 함수의 실행 계정에 Firestore 권한 주기 (앱 `docs/kit-fork.md` 「처음 설정」 6. 없으면 탈퇴 때 기록·뱃지·코스·확인자료 정리가 통째로 실패)
4. `location_use_records`의 `expireAt` TTL 정책 켜기 (Phase 6 D-41. 앱 `docs/kit-fork.md` 사람 작업 13)
5. 운영자 전용 계정, 관리자 claim, App Check 디버그 토큰 준비 (앱 `docs/operator-delete-tool.md` 「1회 준비」, `docs/kit-fork.md` 사람 작업 14. 없으면 메일 삭제 요청을 처리할 수 없음)

D-33 ② 결정에 따른 추가 전제 (Phase 6 D-33 ②):

- Storage 기본 버킷의 소프트 삭제 기간을 기본값 7일로 두기 (7일을 넘기지 않음. 삭제 안내 상한 「삭제 뒤 최대 7일」)
- 기본 로그 버킷의 보존 기간을 30일 이하로 두기 (삭제 안내 상한 「최대 30일」)
- `fcmTokens`의 `expireAt` TTL 정책 켜기 (삭제 안내는 알림 토큰을 「지워짐」으로 씀. 탈퇴 때 삭제가 실패하면 TTL에 맡김)
- Firestore PITR을 켜지 않고 예약 백업을 두지 않기. 켜거나 두려면 삭제 안내 남는 데이터 표에 행을 먼저 더하고, 삭제 안내 `#location`의 「지체 없이 파기」 문장도 함께 다시 정함 (06-EVIDENCE 「06-06 결정」)
- 인증 메일·비밀번호 재설정 메일을 `mail` 대기열로 보내지 않기 (`emailDelivery` 빈 값). 보내려면 삭제 안내 남는 데이터 표에 행을 먼저 더함. prod에서 그렇게 보낼지는 정해지지 않음 (06-EVIDENCE 「06-06 결정」)

위 항목은 06-06 사용자 결정(연구의 상한 약속 방식 그대로)에서 왔고, prod 프로젝트를 만들 때 번호 다섯과 함께 확인한다. 삭제 안내 남는 데이터 표의 상한과 「켜지 않음」 전제는 이 항목이 지켜져야 참이다.

Phase 7 D-11에 따른 추가 전제:

- prod(그리고 stg) Firebase 프로젝트를 dev와 같은 서울 리전(`asia-northeast3`)으로 만들기. 처리방침의 저장·처리 위치 「대한민국(서울)」(Firestore·Storage·Cloud Functions·라우터 VM)과 국외 이전 표가 이 전제로 참이다. 다른 리전에 만들려면 처리방침을 먼저 개정한다 (결정 목록 P1). Cloud Functions 리전은 코드 상수다(`functions/src/shared/region.ts:2`, 앱 `92e986c3`). 라우터 VM zone은 배포 스크립트가 dev 프로젝트 값으로 적는다(`infra/router/deploy.sh:47`, 앱 `92e986c3`). Firestore·Storage 위치의 dev 값은 CLI로 확인했다 (구간 H, 근거: dev CLI)

## I. 안전성 확보 조치

처리방침 「안전성 확보 조치」 조항의 유일한 사실 근거다 (Phase 7 D-26·D-27). 기술적 조치는 기준 앱 커밋의 코드로, 관리적·물리적 조치는 사용자 답(2026-11-28)으로 적는다. 관리적 조치는 사용자가 「한다」고 답한 것만 적는다.

| 조치 | 구분 | 사실 | 근거 | 처리방침에 쓰는 표현 |
|---|---|---|---|---|
| (가) 본인만 읽고 쓰는 접근 제한 | 기술적 | Firestore 보안 규칙: `users/{uid}` 문서는 본인만 읽고 쓰며 그 아래 `fcmTokens`·`badges`도 본인만 다룸. `runs`는 `userId`가 본인인 문서만 읽고 지움. 코스는 공개한 것 말고는 만든 사람만 읽음. Storage 보안 규칙: `users/{userId}/` 아래는 본인만 읽고, 정식 사용자 본인만 이미지 형식·5MB 이하로 씀. 그 밖의 Storage 경로는 모두 막음 | `firestore.rules:37-39`, `firestore.rules:439-450`, `firestore.rules:470-473`, `firestore.rules:495-498`, `firestore.rules:376-380`, `firestore.rules:347-348`, `storage.rules:12-20` | 저장한 개인정보는 본인만 읽을 수 있도록 접근을 제한 |
| (나) 서버만 다루는 컬렉션 차단 | 기술적 | `identity_index`·`mail`·`location_use_records`는 보안 규칙이 앱(클라이언트)의 읽기·쓰기를 모두 막고 서버 함수(Admin SDK)만 다룸. `rate_limits`는 규칙에 허용 항목이 없어 앱이 접근할 수 없음 (구간 F) | `firestore.rules:317-318`, `firestore.rules:326-327`, `firestore.rules:416-417` | 서버만 다루는 정보는 앱에서 읽거나 쓸 수 없게 차단 |
| (다) App Check | 기술적 | 기준 커밋 `functions/src`의 서버 함수(callable) 정의 22곳 모두(시험 푸시 `sendTestPush` 포함)가 `enforceAppCheck: true`로 App Check 토큰이 없는 호출을 거부. Firestore·Storage에 App Check를 강제하는지는 미확인 (콘솔 설정) | `functions/src/index.ts:36`, `functions/src/auth/delete_user_account.ts:171`, `functions/src/running_pencil/snap_route.ts:500`, `functions/src/running_pencil/search_places.ts:759`, `functions/src/running_pencil/region/resolve_region.ts:146`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:910` | 정식 앱에서 온 요청인지 확인 |
| (라) 운영자 권한 | 기술적 | 운영자 삭제 도구 함수는 로그인 + App Check + ID 토큰의 관리자 claim(`admin: true`)이 있어야 돌고, claim은 프로젝트 소유자만 붙임. 운영자 자기 uid는 거부하고, 세기 전에 운영자 Auth 레코드를 다시 읽어 비활성·claim 회수·토큰 폐기를 반영. 기본은 개수만 세는 dry-run이고 실제 삭제는 uid를 한 번 더 받을 때만. 실행 기록은 Cloud Logging에 운영자 uid·대상 uid·범위·건수만 남김 (구간 G) | `functions/src/running_pencil/operator/operator_delete_user_data.ts:30-43`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:51-53`, `functions/src/running_pencil/operator/operator_delete_user_data.ts:910` | 관리 권한을 지정된 운영자 계정으로 제한 |
| (마) IP·이메일 해시 | 기술적 | 호출 횟수 제한 기록(`rate_limits`)의 문서 ID에 IP와 이메일 원문 대신 SHA-256 값의 앞 32자를 씀. 솔트는 쓰지 않음. IP처럼 값의 범위가 좁으면 되돌려 볼 수 있어 처리방침 표현은 「변환한 값」까지만 씀 (07-RESEARCH 항목 17) | `functions/src/shared/client_ip_hash.ts:13-28`, `functions/src/email/email_hash.ts:11-27` | 원문을 저장하지 않고 변환한 값만 호출 횟수 제한에 씀 |
| (바) 라우터 접속 기록 가림 | 기술적 | 경로 계산 서버(라우터 VM)의 접속 기록에서 요청 경로의 좌표 구간을 `[coords]`로 바꾸고, 열쇠 헤더를 지우고, 접속 IP는 앞부분만 남김(IPv4 /16, IPv6 /32). 이 접속 IP는 사용자 기기가 아니라 Cloud Functions의 것 (구간 D) | `infra/router/Caddyfile:24-41` | 경로 계산 서버의 접속 기록에서 좌표를 가림 |
| (사) 비밀번호 | 기술적 | 이메일 가입·로그인의 비밀번호는 앱이 Firebase Authentication에 넘기고(`signInWithEmailAndPassword`·`createUserWithEmailAndPassword`), 회사가 쓰는 Firestore·Storage에는 비밀번호 항목이 없음(앱이 쓸 수 있는 `users/{uid}` 키는 셋뿐, 구간 A). Firebase 공식 문서의 Firebase Authentication 처리 항목에 비밀번호(Passwords)가 있음. 보관 방식(해시 등)은 미확인 | `lib/features/auth/data/auth_repository.dart:305`, `lib/features/auth/data/auth_repository.dart:368`, `firestore.rules:48-50`, 공식 문서: firebase.google.com/support/privacy (2026-11-28 조회) | 비밀번호는 회사가 직접 보관하지 않고 Firebase Authentication이 보관 |
| (아) 전송 구간 보호 | 기술적 | Firebase 서비스는 전송 중 데이터를 HTTPS로 보호함. 원문: 「Firebase services encrypt data in transit using HTTPS and logically isolate customer data.」 서버 함수가 부르는 바깥 주소도 HTTPS: 네이버클라우드 지도·검색 API 주소가 코드에 `https://`로 있고, 경로 스냅 함수 머리 주석이 라우터 호출을 HTTPS로 적음(라우터 주소는 배포 설정 값이라 코드에 없음). 앱이 Firebase 밖(네이버 지도 SDK, 로그인 제공자 SDK)과 주고받는 구간은 이 행에 넣지 않음 | 공식 문서: firebase.google.com/support/privacy (2026-11-28 조회), `functions/src/running_pencil/search_places.ts:94-101`, `functions/src/running_pencil/snap_route.ts:3-4` | 앱과 서버(Firebase) 사이, 서버와 외부 API 사이의 송수신은 HTTPS로 암호화 |
| (자) 개인정보를 다루는 사람은 대표자 1명 | 관리적 | 사용자 답(2026-11-28): 소상공인·개인에 해당한다, 1인 사업장이 맞다. 개인정보를 다루는 사람은 대표자 1명이다(사용자 답 「다 혼자 해」) | 사용자 답 2026-11-28, 07-06 ④ 물음 1, 고시 제2026-9호 제4조 | 개인정보는 대표자 1명만 다룸 |
| (차) 관리 계정을 공유하지 않음 | 관리적 | 사용자 답(2026-11-28): 사람마다 계정을 따로 쓰고 공유하지 않는다. 콘솔 접근자는 대표자 1명이고 그 계정을 다른 사람과 나눠 쓰지 않는다 | 사용자 답 2026-11-28, 07-06 ④ 물음 3, 고시 제2026-9호 제5조 | 개인정보처리시스템(관리 콘솔) 계정을 다른 사람과 공유하지 않음 |
| (카) 업무용 기기 잠금과 보안 업데이트 | 관리적 | 사용자 답(2026-11-28): 업무용 컴퓨터·휴대폰에 잠금을 두고 보안 업데이트를 한다(둘 다 할 때만 「한다」로 물음) | 사용자 답 2026-11-28, 07-06 ④ 물음 6, 고시 제2026-9호 제6조·제9조 | 업무용 컴퓨터와 휴대폰에 잠금을 설정하고 보안 업데이트를 적용 |
| (타) 별도 전산실·서버실 없음 | 물리적 | 사용자 답(2026-11-28): 별도 전산실·서버실이 없다. 개인정보를 저장하는 곳은 구간 A~H 「수탁자」 칸의 Google (Firebase·GCP)다. 네이버클라우드는 개인정보를 저장하는지 확인하지 못해(구간 D, `NCP_LOCATION=unknown`) 넣지 않는다. Google 시설의 보호 조치는 이 목록에 사실이 없어 적지 않는다 | 사용자 답 2026-11-28, 07-06 ④ `PHYS_ROOM`, 고시 제2026-9호 제10조 | 별도 전산실·서버실을 두지 않음: 개인정보는 Google (Firebase·Google Cloud)의 클라우드 시설에 저장됨 |
| (파) 종이·외장 저장장치 없음 | 물리적 | 사용자 답(2026-11-28): 개인정보가 든 종이·외장 저장장치를 따로 두지 않는다 | 사용자 답 2026-11-28, 07-06 ④ 물음 8과 `PHYS_MEDIA`, 고시 제2026-9호 제10조 | 개인정보가 든 종이 문서나 외장 저장장치를 두지 않음 |

- 관리적·물리적 조치 행 (자)~(파)는 07-06 ④ 사용자 답(2026-11-28, 07-EVIDENCE `## 07-06 관리적 조치`)이다. 관리적 조치는 「한다」고 답한 세 물음(1·3·6)만 행으로 만들었고, 「하지 않는다」고 답한 조치는 행으로 만들지 않는다 (D-27). 물리적 두 행은 두 물음의 답(둘 다 「없다/두지 않는다」)을 그대로 적은 것이다.
- 이 구간의 행 번호도 다른 구간처럼 기준 앱 커밋 `1bfa4795` 기준이다(Phase 08.1 재기준). 근거 경로는 모두 「## 근거로 삼은 경로」에 이미 있다.

## J. 약관과 위치약관이 쓰는 사실 (Phase 8)

**확인한 앱 커밋:** `285cee495f9e2c92b4e5d5233cff235d78cb17f2` (2026-12-01)

이용약관과 위치기반서비스 이용약관이 새로 쓰는 서비스·운영 사실이다. 두 약관의 본문보다 먼저 적었다.

- 앱 근거는 행 번호 없이 파일 경로로 적고, 위 커밋에서 읽기만 해서 확인했다. 앱을 실행하거나 실제 기기와 콘솔에서 해 보지는 않았다. 확인한 내용과 찾은 범위는 08-EVIDENCE 「08-01 앱 사실」에 있다.
- 이 구간은 행 번호를 적지 않는다. 다른 구간의 행 번호는 Phase 08.1에서 문서 머리의 기준 앱 커밋 `1bfa4795`로 옮겼고, 이 구간의 사실은 위 커밋에서 확인한 그대로다.
- 「구분」에서 운영은 회사가 하기로 정한 일이고, 실제로 처리해 봤다는 뜻이 아니다. 「작업 14」와 「작업 13」은 운영 절차(`.planning/baseline/USER-TASKS.md`)의 작업이다.

| 사실 | 구분 | 근거 | 쓰는 문서 | 확인 상태 |
|---|---|---|---|---|
| 서비스는 무료이고 앱에 구매 기능이 없다 (D-57) | 앱 | `pubspec.yaml`에 인앱 결제 패키지 없음, 2026-11-25 사용자 결정(`.planning/PROJECT.md` Key Decisions) | 위치약관 `#fees`, 이용약관 `#service` | 앱 커밋에서 확인. `pubspec.lock`의 구매·결제 패키지 이름과 `lib`·`packages`·`android`·`ios`·`functions/src`의 결제 SDK 이름도 찾지 못함 |
| 일시 중지: 기기의 위치 권한을 끄거나 기록을 시작하지 않으면 경로 수집이 멈춘다. 지원 이메일로 요구하면 멈추는 방법을 안내한다. 운영자가 직접 멈추지는 않는다 (D-54) | 앱·운영 | `lib/core/location/location_platform.dart`(기록 중일 때만 포그라운드 서비스 알림과 백그라운드 수신을 켜고, 권한을 거두면 나는 위치 스트림 오류를 앱 예외로 바꿈), 구간 C 「위치를 읽는 세 시점」의 기록 중 행, 삭제 안내(`data-deletion/index.html`) `#location`, 작업 14 | 위치약관 `#rights` | 코드는 앱 커밋에서 확인. 실제 기기에서 권한을 꺼 보지 않음. 이메일 안내는 사용자 결정(2026-12-01)이고, 이 방법으로 충분한지는 법률 판단이 남음 |
| 확인자료의 열람·고지·정정 요구는 지원 이메일로 받고, 본인 확인 뒤 지체 없이, 늦어도 요구를 받은 날부터 10일 안에 처리한다 (D-02, D-55) | 운영 | 사용자 결정(D-02 2026-11-30, D-55 2026-12-01), 작업 14. 본인 확인은 작업 13과 같음 | 위치약관 `#rights` | 사용자 결정. 실제로 처리해 보지 않음. 콘솔 절차와 열람·고지한 사실을 기록할 방법은 「확인할 것」 |
| 코스 경로는 © OpenStreetMap contributors(ODbL) 데이터로 만든다 | 앱·외부 문서 | `lib/l10n/app_ko.arb`의 `settingsOsmAttribution`·`settingsOsmAttributionSubtitle`, openstreetmap.org/copyright | 이용약관 `#map-data` | 앱 커밋의 문구와 외부 문서(2026-12-01)를 확인 |
| 지도는 네이버 지도로 표시하고, 보고 있는 지역의 지도를 요청한다. SDK가 기기 위치를 보내는지는 확인하지 못했다 (D-52) | 앱 | 구간 D 네이버 지도 행 | 위치약관 `#service`, 이용약관 `#map-data`(네이버 지도로 표시한다는 사실) | 구간 D를 따름. SDK가 기기 위치를 보내는지와 지도 타일 요청·클라이언트 ID 말고 무엇을 보내는지는 확인하지 못함 |
| 지도 서비스 이용 정보가 네이버클라우드와 네이버㈜에 제공·보관되어 지도 서비스의 운영과 품질 향상에 쓰일 수 있다고 이용약관에 고지한다 (D-53) | 외부 문서 | NCP Maps 이용약관 v0.4 §7④⑤(2025-03-20 적용, 2026-11-30 원문 확인, 08-RESEARCH R-2) | 이용약관 `#map-data` | 외부 약관의 내용을 고지하는 것이며, 앱이 실제로 보낸 항목을 확인했다는 뜻은 아님. 이용 정보에 위치가 있는지도 확인하지 못함. 2026-12-01에는 원문을 다시 받지 않음 |
| 「공개하기」로 공개한 코스는 비공개로 되돌릴 수 없고, 만든 사람도 고칠 수 없다(경로·제목·각도) (TERM-01) | 앱 | `firestore.rules`의 courses update 규칙과 주석, `lib/l10n/app_ko.arb`의 `coursePublish`·`coursePublishConfirmBody` | 이용약관 `#courses` | 앱 커밋에서 확인. 앱이 따르는 보안 규칙이고, 서버 라이브러리(Admin SDK)의 쓰기는 이 규칙을 거치지 않음 |
| 공개 코스 신고는 지원 이메일로 받는다. 앱 안 신고 기능은 없다 (N7) | 앱·운영 | 결정 목록 N7, `support/index.html` `#report` | 이용약관 `#reports` | 앱 커밋에서 확인. `lib/l10n/app_ko.arb`의 「신고」·「차단」, 문구 파일을 뺀 `lib`과 `functions/src`의 「신고」와 신고·차단 기능의 영어 이름을 찾지 못함 |
| 법령·약관을 어긴 공개 코스는 운영자가 Firebase 콘솔에서 지울 수 있다. 전용 도구와 절차는 없고, 지워도 다른 사람의 뱃지와 기록은 남으며 확인자료는 바뀌지 않는다. **실제로 시험하지 않음** (D-06, D-60) | 앱·외부 문서 | 08-RESEARCH 「D-06 전제」의 Firebase 공식 문서 둘(firebase.google.com/docs/firestore/security/get-started, firebase.google.com/docs/firestore/using-console), `functions/src/running_pencil/region/on_course_written.ts`, `firestore.rules` | 이용약관 `#reports`·`#courses` | 공식 문서(2026-12-01)와 앱 커밋의 코드만 확인했고 실제로 시험하지 않음. 앱의 `functions/src`·`infra`·`tools`에서 이용자의 공개 코스를 골라 지우는 도구를, `docs`·`infra`·`tools`에서 그 절차를 적은 문서를 찾지 못함. 운영 순서는 작업 14, 콘솔에서 지우는 실제 절차와 남는 기록은 「확인할 것」. 구간 C의 「규칙상 아무도 고치거나 지울 수 없음」은 앱이 따르는 보안 규칙을 말하고, 콘솔에서 지우는 일을 말하지 않음 |
| 공개 코스를 삭제할 때는 미리 알리는 것이 원칙이고 급한 경우에는 지운 뒤 알린다. 계정 이메일로 알리며 이메일이 없는 계정에는 알릴 수 없다 (D-06) | 운영 | 사용자 결정(D-06, 2026-11-30), 작업 14 | 이용약관 `#reports` | 사용자 결정. 실제로 처리해 보지 않음 |
| 약관 변경은 시행 7일 전(불리한 변경은 30일 전)부터 사이트에 공지한다. 앱에 홈 공지 배너가 있지만(기본 꺼짐) 약관 변경 공지 수단으로 약속하지 않는다. 개별 이메일 통지도 약속하지 않는다 (D-10, D-59) | 앱·운영 | 사용자 결정(D-10, D-59), `lib/features/home/presentation/home_screen.dart`의 `AnnouncementBar`, `lib/core/remote_config/feature_flag.dart` | 위치약관 `#changes`, 이용약관 `#changes` | 배너와 기본값은 앱 커밋에서 확인. 콘솔의 키와 값, 실제 기기 화면은 확인하지 못함. 배너를 약속하지 않는 것은 2026-12-01에 다시 물은 사용자 결정(D-10에 바로잡음) |

## 확인할 것

이 표는 이 문서의 「미확인」과 「CLI 미확인」 칸을 누가 어떻게 채우는지 짝지은 것입니다. CLI 행은 사용자가 `.planning/baseline/USER-TASKS.md`의 작업 11(CLI 재로그인)을 마치면 01-08 계획이 읽기 전용 명령으로 채웁니다. 작업 11을 하지 않으면 그 칸은 「CLI 미확인」으로 남습니다. 사용자 행은 같은 절차서의 작업 12(콘솔에서만 보이는 값 확인)에서 확인합니다.

| 미확인 칸 | 확인하는 사람 | 확인 방법 | 막는 단계 |
|---|---|---|---|
| Firestore 위치, PITR, 백업 일정 | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud firestore databases list`, `gcloud firestore backups schedules list` | Phase 6, Phase 7 |
| Firestore TTL 정책 (`fcmTokens.expireAt`, `mail`, `rate_limits`) | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud firestore fields ttls list` | Phase 7 |
| Storage 버킷 위치, 소프트 삭제 기간 | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud storage buckets list` | Phase 6, Phase 7 |
| 라우터 VM zone | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud compute instances list` | Phase 7 |
| 배포된 함수 리전, Trigger Email 확장 설치 여부 | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud functions list`, `firebase ext:list` | Phase 7 |
| Cloud Logging 보존 기간 | Claude (사용자 재로그인 뒤, 01-08 계획) | 확인함 (2026-11-15). `gcloud logging buckets list` | Phase 7 |
| Analytics 데이터 보관 설정 | 사용자 (절차서 작업 12) | 확인함 (2026-11-30, Phase 7 UAT 3, dev 속성. 사용자가 Google Analytics > 관리 > 데이터 수집 및 수정 > 데이터 보관 화면을 캡처로 전함): 이벤트 데이터 2개월, 사용자 데이터 14개월, 새 사용자 활동 발생 시 재설정 켜짐. prod 속성은 새로 만들므로 다시 확인 | prod 속성 생성 때, Phase 10 |
| 제공자별 동의항목 필수/선택 | 사용자 (절차서 작업 12) | 확인함 (2026-11-28, 07-05). 값마다 콘솔에서 읽은 것인지 사용자가 고른 것인지는 구간 B 「필수/선택」 칸 괄호에 적음. 운영 프로젝트·출시 때 다시 확인 | Phase 7, Phase 10 |
| 네이버 지도 SDK가 보내는 항목 | 사용자·약관 확인 (결정 목록 U8) | 확인하지 못함 (2026-11-28, 07-05, `NCP_SDK_ITEMS=unknown`). 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음 (구간 D) | 없음 (D-52, D-53) |
| Facebook SDK 실제 전송 | 사용자 (절차서 작업 12, 결정 목록 N1) | 앱에서 끔 (2026-11-30, 07-08): 앱 커밋 `f2c86631`의 Android 매니페스트·iOS `Info.plist` 키 false, Meta 앱 대시보드 자동 이벤트 로깅 끔(사용자 보고 2026-11-28). 끈 뒤 Events Manager로 전송이 없음을 본 것은 아님. 처리방침은 Meta로의 전송을 적지 않음 (Phase 7 D-06) | 없음 |
| 마케팅 푸시 발송 여부 | 사용자 (절차서 작업 12, 결정 목록 N4) | 정함 (Phase 7 D-08): 처리방침에 선택 동의 목적으로 적음. 앱 커밋 `f2c86631`에 수신 스위치가 있음(구간 A). 그 커밋의 `functions/src`에 마케팅 발송 코드는 없음 (`marketing` 검색에 걸린 것은 약관 동의 기록 처리뿐, 2026-11-30) | 없음 |
| 익명 사용자의 탈퇴 경로 | 사용자 (절차서 작업 12, 결정 목록 N3) | 확인함 (Phase 6 연구, 기준 커밋 코드): 익명 사용자는 회원탈퇴에 갈 수 없음 (`auth_guard.dart:265-269`) | Phase 6, Phase 7 |
| 「### prod 전제 (Phase 6 D-42)」 절의 항목 전부 (번호 다섯과 D-33 ② 추가 전제. 해시 `rate_limits`·확인자료 TTL, 탈퇴 정리 권한, 운영자 도구 준비, 익명 자동 정리 포함. 항목은 그 절에만 있고 이 표에 옮겨 적지 않음) | 사용자 | 그 절의 항목마다 prod 설정을 확인 | prod 생성 때, Phase 10 |
| Analytics 속성이 360이 아니고 BigQuery 내보내기가 꺼져 있음 (삭제 안내 「최대 14개월」의 전제, Phase 6 D-24) | 사용자 (절차서 작업 12) | 확인함 (2026-11-30, Phase 7 UAT 3, dev 속성. 사용자가 콘솔에서 읽어 전함): 이벤트 데이터 보관 선택지가 2개월·14개월뿐(표준 속성, 360 아님), 관리 > 제품 링크 > BigQuery 링크 없음. prod 속성은 새로 만들므로 다시 확인 | prod 속성 생성 때, Phase 10 |
| Firebase Authentication 사용자 에이전트의 보존 기간 (구간 H) | Claude·사용자 (07-05 요청서) | Firebase 공식 문서 갱신 확인 또는 Firebase 지원 문의 | Phase 7 (처리방침 보유 기간 문장) |
| Firestore·Storage에 App Check 강제 여부 (구간 I (다)) | 사용자 | Firebase 콘솔 App Check 화면의 제품별 적용 상태 | 없음 (처리방침 표현은 서버 함수 호출 범위로만 씀) |
| Firebase Authentication 비밀번호 보관 방식 (구간 I (사)) | Claude | Firebase 공식 문서 | 없음 (처리방침 표현은 「Firebase Authentication이 보관」까지만 씀) |
| Firebase 콘솔에서 공개 코스를 지우는 실제 절차와, 누가 언제 지웠는지 남는 기록 (구간 J, D-60) | 사용자(운영자) | 처음 지울 때(절차서 작업 14) 실제 절차, 지운 사람과 시각이 남는 곳, 남는 데이터를 확인해 이 행과 구간 J, 작업 14를 고침 | 없음 (사이트 커밋을 막지 않음) |
| Firebase 콘솔에서 확인자료를 찾고 고치는 실제 절차 (구간 J, D-02) | 사용자(운영자) | 처음 열람·고지·정정 요구를 처리할 때(절차서 작업 14) 확인해 이 행과 작업 14를 고침 | 없음 (사이트 커밋을 막지 않음) |
| 「열람·고지한 사실」을 기록할 곳, 항목, 기간 (고시 제6조① 2호, D-02) | 사용자(앱) | 앱 todo `2026-11-26-location-records-view-and-notice` 2번에서 정함 | 없음 (사이트 커밋을 막지 않음) |

## CLI 조회 기록

조회일은 2026-11-15이고 대상은 dev 프로젝트입니다. 사용자가 `.planning/baseline/USER-TASKS.md`의 작업 11(CLI 재로그인)을 마친 뒤, 01-08 계획이 읽기 전용 명령(list)만 썼습니다. 설정을 바꾸거나 리소스를 만들고 지우거나 배포하는 명령은 쓰지 않았고, Firestore 문서와 Storage 객체의 내용은 읽지 않았습니다. 출력에서는 위치·상태·기간 값만 옮겼고 버킷·VM·함수 이름, 프로젝트 번호, 계정은 옮기지 않았습니다. 조회한 값은 모두 dev 값이며 prod 값이 아닙니다 (결정 목록 「prod 리전」).

| 조회 | 결과 | 반영한 칸 |
|---|---|---|
| `gcloud firestore databases list` (Firestore 위치, PITR) | 조회함 | 구간 A·C·E·F 본표의 Firestore 저장 위치 칸 전부, 구간 H 「Firestore 위치」·「Firestore PITR」 행, 구간 G 맺음 문장 |
| `gcloud firestore fields ttls list` (TTL 정책) | 조회함 | 구간 E `fcmTokens` 행의 보유 기간·삭제 방식, 구간 F `rate_limits`·`mail` 행의 보유 기간·삭제 방식, 구간 G `fcmTokens`·`rate_limits`·`mail` 행, 구간 H 「Firestore TTL 정책」 행 |
| `gcloud firestore backups schedules list` (백업 일정) | 조회함 | 구간 H 「Firestore 백업 일정」 행, 구간 G 맺음 문장 |
| `gcloud storage buckets list` (버킷 위치, 소프트 삭제) | 조회함 | 구간 A Storage 행의 저장 위치·국외 이전·보유 기간, 구간 G Storage 행, 구간 H 「Storage 기본 버킷 위치」·「Storage 소프트 삭제 기간」 행 |
| `gcloud compute instances list` (라우터 VM zone) | 조회함 | 구간 D `snapRoute` 행의 저장 위치, 구간 H 「라우터 VM zone」 행 |
| `gcloud functions list` (함수 리전) | 조회함 | 구간 H 「Cloud Functions 리전 (코드 상수)」·「배포된 함수의 실제 리전」 행 |
| `gcloud logging buckets list` (로그 보존) | 조회함 | 구간 D Cloud Logging 행의 저장 위치·국외 이전·보유 기간·삭제 방식, 구간 G Cloud Functions 로그 행, 구간 H 「Cloud Logging 보존 기간」 행 |
| `firebase ext:list` (Trigger Email 확장) | 조회함 | 구간 F `mail` 행의 보유 기간·삭제 방식, 구간 G `mail` 행, 구간 H 「Trigger Email 확장 설치 여부」 행 |

- `gcloud firestore fields ttls list`는 계획의 출력 형식으로 돌렸을 때 아무 줄도 나오지 않았습니다. 출력 형식의 필드 이름을 고쳐 한 번, 기본 출력으로 한 번 더 돌렸고, 기본 출력이 「0건」이라 TTL 정책이 없다는 결과로 적었습니다.
- `firebase ext:list`는 실행할 때 확장 API가 켜져 있는지 확인하는 단계를 거칩니다. 출력에 API를 새로 켰다는 줄은 없었습니다.
- 「확인할 것」 표의 CLI 행 여섯 개는 모두 확인했습니다.

---
*Data inventory baseline for: 러닝펜슬 웹사이트 심사 대응 (BASE-03)*
*Written: 2026-11-15*
