import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1995-02-03 선고 94누11750 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-02-03_94누11750.md` (sha256 `c21e6f0719d55dff…`).
문장 대장: `docs/vat26/ledger/94누11750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C94Nu11750

namespace I1

/-!
## 쟁점 94누11750-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s16] 원문: "위 음반의 공급에 포함되는 것이라고 판단한 원심의 조치는 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 테이프·음반과 해설도서 가운데 어느 것이 주된 재화인지는 거래당사자의 목적·의도로 판단한다는 법리뿐이고, 이 거래에서 도서가 부수라는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 해설도서 1권과 악보집 2,3권을 첨부한 음반전집 1질을 하나의 공급단위로 하여 판매한 사실" -/
  f1 : w.activity = .recordingBookSet

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .recordingBookSet }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C94Nu11750
