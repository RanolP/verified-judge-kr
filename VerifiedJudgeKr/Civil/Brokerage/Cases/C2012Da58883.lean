import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-12-26 선고 2012다58883 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2013-12-26_2012다58883.md` (sha256 `aa4fcbea356086bb…`).
문장 대장: `docs/broker33/ledger/2012다58883.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da58883

namespace I1

/-!
## 쟁점 2012다58883-1 — 보정용

법원의 결론: 보수 약정이 무효가 아니다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 매수인들을 위해 지주들을 설득해 토지를 사들이려고 한 행위가 중개행위가 아니고 중개수수료를 받았다고 인정되지도 않는다고 보았다. 보수 약정 무효의 규칙에는 중개행위라는 요건이 없고, 이런 행위가 중개가 아니라는 법리도 없다. 중개행위가 아니라는 판단을 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "지주들을 설득하여 싼 값에 토지를 매입하기 위하여 한 행위" -/
  f1 : w.object = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2012Da58883
