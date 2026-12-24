import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2010-02-25 선고 2007두18284 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-25_2007두18284.md` (sha256 `b30070fa8c6ed3b0…`).
원심: 서울고등법원 2007-08-10 선고 2006누31640, precedent-kr `세무/하급심/서울고등법원_2007-08-10_2006누31640.md` (sha256 `edcd593dcc4d2ca9…`).
제1심: 서울행정법원 2006-10-31 선고 2006구합12630, precedent-kr `세무/하급심/서울행정법원_2006-10-31_2006구합12630.md` (sha256 `e8f403fea4e56f1f…`).
문장 대장: `docs/nts45/ledger/2007두18284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2007Du18284

namespace I1

/-!
## 쟁점 2007두18284-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s9] 원문: "피고가 조리상의 경정청구권에 기초한 원고의 이 사건 경정청구를 받아들이지 아니하였다 하더라도 그것이 항고소송의 대상이 되는 거부처분에 해당하지 않는다고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 제1심(원심 인용)에서 청구인이 원천징수의무자이고 청구 대상이 2000~2002년 귀속분이라는 사실을 가져와, 제45조의2가 정한 청구권자가 아니라는 것(¬ Standing1 w ∧ ¬ Standing2 w)까지 부분 증명했다. 여기서 ¬ Lawful w도 형식상 따라 나오지만 증명됨으로 적지 않는다. 이 사건의 다툼은 법에 근거가 없어도 조리상 경정청구권이 있는지와 그 거부가 항고소송 대상인 처분인지인데(제1심 b27에서 원고는 법률상 근거가 없음을 인정했다), 규칙은 '조리상 청구권 없음'을 Standing1·Standing2의 열거 안에 정의로 넣고 있어 ¬ Lawful w는 다툼에 관한 판단 없이 성립한다. 거부의 처분성을 말하는 명제도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2006-10-31 선고 2006구합12630 · b18] 원문: "원고는 2002. 12. 31. 피고에게 이 사건 부가금에 대하여 원천징수한 이자소득세 중"
  상급심이 수긍함: [s9] "항고소송의 대상이 되는 거부처분에 해당하지 않는다고 본 원심의 판단은 정당하고" -/
  f1 : w.claimant = .withholdingAgent
  /-- [제1심 서울행정법원 2006-10-31 선고 2006구합12630 · b18] 원문: "2000년 귀속 이자소득세 합계 금 79,405,456,720원, 2001년 귀속 이자소득세 합계 금 48,024,026,500원 및 2002년 1월 귀속 이자소득세"
  상급심이 수긍함: [s9] "항고소송의 대상이 되는 거부처분에 해당하지 않는다고 본 원심의 판단은 정당하고" -/
  f2 : ∀ y, w.taxYear = some y → y ≤ 2002

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Standing1 w ∧ ¬ Standing2 w := by
  refine ⟨?_, ?_⟩ <;> intro h
  rcases h with h | h | h
  · exact absurd (hf.f1.symm.trans h.1) (by decide)
  · obtain ⟨_, _, _, _, ⟨y, hy, h3⟩, _⟩ := h
    exact absurd (Nat.le_trans h3 (hf.f2 y hy)) (by decide)
  · exact absurd (hf.f1.symm.trans h.1) (by decide)
  rcases h with h | h | h
  · exact absurd (hf.f1.symm.trans h.1) (by decide)
  · obtain ⟨_, _, _, _, ⟨y, hy, h3⟩, _⟩ := h
    exact absurd (Nat.le_trans h3 (hf.f2 y hy)) (by decide)
  · exact absurd (hf.f1.symm.trans h.1.1) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimant := .withholdingAgent
    taxYear := some 2000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2007Du18284
