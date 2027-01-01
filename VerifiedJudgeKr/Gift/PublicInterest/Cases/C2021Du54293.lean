import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2024-09-13 선고 2021두54293 (증여세부과처분취소[학교법인이 매매 또는 신축행위를 통해 취득한 부동산의 매각대금이 구 「상속세 및 증여세법」(2007. 12. 31. 법률 제8828호로 개정되기 전의 것, 이하 ‘구 상증세법’) 제48조 제2항 제4호의 ‘출연받은 재산의 매각대금’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-09-13_2021두54293.md` (sha256 `70f9f20196562928…`).
문장 대장: `docs/gift48/ledger/2021두54293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2021Du54293

namespace I1

/-!
## 쟁점 2021두54293-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s46] 원문: "법리를 오해하고 필요한 심리를 다하지 아니하여"

이 판결이 스스로 세운 법리로 증명함: donated_property_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "매매(이 사건 1토지 및 2토지)를 원인으로 취득하거나 신축(건물)을 원인으로 원시취득한 것" -/
  f1 : w.soldAcquiredBy = some [.purchase, .construction]

theorem holding (w : World) (hf : Findings w) : ¬ SaleDutyApplies w := by
  rintro ⟨l, hl, hd⟩
  rw [hf.f1] at hl
  cases hl
  simp at hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soldAcquiredBy := some [.purchase, .construction] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2021Du54293
