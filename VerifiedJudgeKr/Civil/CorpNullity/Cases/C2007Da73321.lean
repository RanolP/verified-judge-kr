import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2008-02-14 선고 2007다73321 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2008-02-14_2007다73321.md` (sha256 `fa8351a454c76c19…`).
문장 대장: `docs/corpnull429/ledger/2007다73321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2007Da73321

namespace I1

/-!
## 쟁점 2007다73321-1 — 검증용(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s9] 원문: "피고 회사로서는 위 회사 분할 이후에도 원고 회사가 취득한 물품대금채권에 대하여 신이레토건과 연대하여 변제할 책임이 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: contract_before_split
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "분할 전 채무는 피고 회사와 신설회사가 연대하여 책임을 지는 방식으로 회사를 분할하기로 하고, 그에 따른 분할계획서를 작성한 다음 주주총회 특별결의를 거쳐 2005. 6. 22. 분할등기를 마친 사실" -/
  f1 : w.clause = some .absent
  /-- [s9] 원문: "분할 전 채무는 피고 회사와 신설회사가 연대하여 책임을 지는 방식으로 회사를 분할하기로 하고" -/
  f2 : w.respondent = some .divided
  /-- [s9] 원문: "2005. 6. 22. 분할등기를 마친 사실" -/
  f3 : w.splitOn = some 20050622
  /-- [s9] 원문: "피고 회사는 2005. 3.경 원고 회사와 사이에" -/
  f4 : w.basisBefore = some true

theorem holding (w : World) (hf : Findings w) : SplitLiable w := by
  have _ := hf.f3
  exact liable_of_not_limited w _ hf.f2 (Or.inr (Or.inl hf.f4)) (not_limited_of_absent w hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .absent
    respondent := some .divided
    splitOn := some 20050622
    basisBefore := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2007Da73321
