import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2024-01-04 선고 2023다252162 (약정금)

원문: precedent-kr `민사/대법원/대법원_2024-01-04_2023다252162.md` (sha256 `6cff45019e6c7fb3…`).
문장 대장: `docs/broker33/ledger/2023다252162.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2023Da252162

namespace I1

/-!
## 쟁점 2023다252162-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "피고들의 중개수수료 지급의무를 인정한 원심의 판단은 다음과 같은 이유에서 수긍할 수 없다"

**미증명** (rule_gap): 중개를 의뢰하지 않은 거래당사자에게서는 별도의 지급 약정이 없는 한 보수를 받을 수 없고, 확인·설명서의 기명·날인만으로 지급 약정을 인정할 수 없다는 법리다. 규칙은 보수 약정의 무효와 감액만 담고 약정의 성립과 의뢰하지 않은 당사자의 지급의무를 담지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "공인중개사인 원고" -/
  f1 : w.isBrokerEtc = some true
  /-- [s23] 원문: "이 사건 건물에 관한 임대차계약의 체결에 관한 알선 행위인데" -/
  f2 : w.object = some .building
  /-- [s23] 원문: "임대차계약의 체결에 관한 알선 행위인데" -/
  f3 : w.dealRole = some .intermediary
  /-- [s23] 원문: "임대차계약의 체결에 관한 알선 행위인데" -/
  f4 : w.stage = some .forming
  /-- [s23] 원문: "임차인으로부터 중개의뢰를 받은 사실에 관하여는 다툼이 없다" -/
  f5 : w.requested = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isBrokerEtc := some true
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    requested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2023Da252162
