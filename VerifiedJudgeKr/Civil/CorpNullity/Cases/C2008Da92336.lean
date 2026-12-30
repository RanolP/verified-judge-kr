import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-08-19 선고 2008다92336 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-08-19_2008다92336.md` (sha256 `a77745df15463e80…`).
문장 대장: `docs/corpnull429/ledger/2008다92336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2008Da92336

namespace I1

/-!
## 쟁점 2008다92336-1 — 검증용(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 없다
[s44] 원문: "대우중공업의 이 사건 손해배상채무를 연대하여 이행할 책임이 있다는 원고들의 주장을 배척한 결론은 정당하고"

**미증명** (no_facts): 순환: 신설회사가 책임지지 않는다는 결론에는 (1) 손해배상채무가 출자한 재산에 관한 채무가 아니어서 신설회사가 맡지 않았다는 것(s34, s35)과 (2) 원고들이 회사가 알고 있는 채권자가 아니라는 것(s37, s38)이 필요한데, 둘 다 원고들이 상고이유로 다툰 점에 대한 결론이다. 분할공고를 했다는 구절과 분할계획서를 주주총회가 승인했다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "조선해양 사업부문을 승계하는 피고 대우조선해양 주식회사" -/
  f1 : w.respondent = some .recipient
  /-- [s34] 원문: "이 사건 분할계획서 제3조 제3항, 제9조가 규정하는 ‘출자한 재산에 관한 채무’" -/
  f2 : w.clause = some .contributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ClauseValid w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    clause := some .contributed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2008Da92336
