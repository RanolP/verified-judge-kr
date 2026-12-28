import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2026-04-30 선고 2025다220178 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2026-04-30_2025다220178.md` (sha256 `a201c30c20454300…`).
문장 대장: `docs/rent21/ledger/2025다220178.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2025Da220178

namespace I1

/-!
## 쟁점 2025다220178-1 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s30] 원문: "원고 678의 우선 분양전환 대상자의 자격이 회복된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: vacated_from_contract
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고에게 명도된 임대주택" -/
  f1 : w.route = some .vacated
  /-- [s28] 원문: "이 사건 다른 주택에 관하여 매매를 원인으로 한 이 사건 소유권이전등기를 경료한 상태에서 2007. 2. 22. 이 사건 임대차계약을 체결하였다" -/
  f2 : w.ownedAtStart = some true
  /-- [s14] 원문: "원고 678은 2024. 1. 15. 피고와 이 사건 임대주택에 관하여 분양전환계약을 체결하였다" -/
  f3 : w.convDate = some 20240115

theorem holding (w : World) (hf : Findings w) : ¬ HomelessTrack w := by
  exact not_track_of_startOwned w hf.f1 (by decide) hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .vacated
    ownedAtStart := some true
    convDate := some 20240115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다220178-2 — 보정용

법원의 결론: 우선 분양전환 대상자다
[s39] 원문: "위와 같은 원심판단에 상고이유 주장과 같이"

**미증명** (other): 순환. 계속거주 요건과 선착순 임차인의 무주택 시점이 다툰 점인데, 판결문에는 '계속거주 요건을 갖추었다'는 원심의 결론(s38)만 있고 원고별 거주·소유·입주 경로 사실이 없다. resided를 그 구절에서 받으면 다툰 결론을 전제로 쓰는 것이다.
-/

end I2

namespace I3

/-!
## 쟁점 2025다220178-3 — 보정용

법원의 결론: 건축비 산정이 기준에 맞는다
[s39] 원문: "실제 건축비 산정"

**미증명** (no_facts): CostOk에는 산정에 쓴 건축비·표준건축비·실제 투입 건축비의 금액이 필요한데 판결문에 금액이 하나도 없다. 다툰 점은 취득세 과세표준에 미술장식품 설치비 등이 빠졌는지(실제 투입 건축비의 증명)이고, 그 산정 방법은 규칙이 다루지 않는다.
-/

end I3

end VJK.Civil.RentalConversion.Cases.C2025Da220178
