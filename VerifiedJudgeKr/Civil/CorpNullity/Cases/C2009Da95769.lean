import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2010-08-26 선고 2009다95769 (구상금등)

원문: precedent-kr `민사/대법원/대법원_2010-08-26_2009다95769.md` (sha256 `4c7a8269545f4985…`).
문장 대장: `docs/corpnull429/ledger/2009다95769.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2009Da95769

namespace I1

/-!
## 쟁점 2009다95769-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s21] 원문: "신화테크원이 상법 제530조의9 제1항에 의하여 신화이앤아이와 연대하여 신화이앤아이의 원고에 대한 채무를 변제할 책임이 있다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: clause_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "신화이앤아이로부터 전기공사업 부문을 분할하여 휴면회사인 신화테크원에 합병시키기로 하고" -/
  f1 : w.respondent = some .recipient
  /-- [s9] 원문: "분할합병 전에 신화이앤아이가 원고에 대하여 부담하는 채무" -/
  f2 : w.debtBefore = some true
  /-- [s19] 원문: "이 사건 분할합병계약서에는 신화이앤아이가 출자한 재산에 관한 채무만을 신화테크원이 부담한다는 취지가 기재되어 있지 아니하고" -/
  f3 : w.clause = some .absent

theorem holding (w : World) (hf : Findings w) : SplitLiable w := by
  exact liable_of_not_limited w _ hf.f1 (Or.inl hf.f2) (not_limited_of_absent w hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true
    clause := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2009Da95769
