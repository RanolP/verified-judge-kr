import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2025-05-15 선고 2025두30806 (증여세부과처분취소[구 「상속세 및 증여세법」(2017. 12. 19. 법률 제15224호로 개정되기 전의 것, 이하 ‘구 상증세법’) 제48조 제1항에서 정한 ‘공익법인 등’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-05-15_2025두30806.md` (sha256 `b7bdcfa216b271d1…`).
문장 대장: `docs/gift48/ledger/2025두30806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2025Du30806

namespace I1

/-!
## 쟁점 2025두30806-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s26] 원문: "공익법인 등에 관한 법리를 오해하거나"

**미증명** (rule_gap): 외국 교회가 공익법인등인지가 쟁점이다. ‘종교의 보급 기타 교화에 현저히 기여하는 사업’ 해당을 판단 전제로 받으면 결론의 정의를 반복하는 것이고, 원자 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "예배 등 종교적 활동을 하고 있는 이 사건 교회들" -/
  f1 : w.recipient = some .religious

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .religious }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2025Du30806
