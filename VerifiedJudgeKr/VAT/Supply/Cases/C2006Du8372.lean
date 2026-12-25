import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-12-24 선고 2006두8372 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두8372.md` (sha256 `14c7864858b9b6ff…`).
문장 대장: `docs/vat6/ledger/2006두8372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du8372

namespace I3

/-!
## 쟁점 2006두8372-3 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s22] 원문: "원고의 폐업시의 잔존재화라는 결론에 있어서는 정당하고"

**미증명** (rule_gap): 다툼은 신축 중 건물이 원고의 폐업 시 잔존재화인지다. 법원은 분양형 토지신탁이 신축 도중 종료되고 귀속 약정이 없으면 신탁법 제60조에 따라 위탁자에게 귀속된다고 했는데(s20), 그 귀속 규칙이 규칙에 없다. '원고의 잔존재화'(heldAtClosure)를 전제로 받으면 순환이다. 원고의 과세사업(business)을 말하는 인정 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 건물의 공사가 중단된 상태로 방치" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "피고가 2001. 6. 30.자로 원고에 대하여 한 직권폐업 조치" -/
  f2 : w.closedOn = some 20010630

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    closedOn := some 20010630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C2006Du8372
