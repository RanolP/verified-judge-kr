import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2017-12-22 선고 2017다213197 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2017-12-22_2017다213197.md` (sha256 `f7df4cb541c71378…`).
문장 대장: `docs/corpnull429/ledger/2017다213197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2017Da213197

namespace I1

/-!
## 쟁점 2017다213197-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s22] 원문: "반도이엔씨의 전기공사업을 분할하여 합병한 피고는 구 상법 제530조의9 제1항에 의하여 분할합병 전의 반도이엔씨의 원고에 대한 채무를 연대하여 변제할 책임이 있다"

**미증명** (no_facts): 분할합병계약서에 책임 제한이 없다거나 채권자보호절차를 빠뜨렸다는 등, 연대책임이 배제되지 않았음을 보일 인정사실이 판결문에 없다. 판결문의 침묵은 전제로 쓸 수 없다. 분할 전 채무라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "반도이엔씨의 전기공사업을 분할하여 합병한 피고" -/
  f1 : w.respondent = some .recipient
  /-- [s22] 원문: "분할합병 전의 반도이엔씨의 원고에 대한 채무" -/
  f2 : w.debtBefore = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다213197-2 — 보정용

법원의 결론: 소멸시효가 완성되지 않았다
[s24] 원문: "이 사건 소 제기일에는 아직 소멸시효가 완성되지 않았음이 역수상 분명하다"

이 판결이 스스로 세운 법리로 증명함: same_prescription
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 판결은 2005. 8. 17. 확정되었다" -/
  f1 : w.finalJudgmentOn = some 20050817
  /-- [s18] 원문: "피고는 2006. 10. 10. ‘반도이엔씨의 일부(전기공사업)를 분할합병하였다’는 등기를" -/
  f2 : w.splitOn = some 20061010
  /-- [s19] 원문: "원고는 2015. 6. 18. 피고가 반도이엔씨와 연대하여 이 사건 확정판결에 기한 채무를 변제할 책임이 있다고 주장하면서, 피고에 대하여 그중 일부 금원의 지급을 구하는 이 사건 소를 제기하였다." -/
  f3 : w.suitOn = some 20150618

theorem holding (w : World) (hf : Findings w) : NotPrescribed w := by
  exact ⟨_, 10, _, Or.inl ⟨hf.f1, rfl, _, hf.f2, by decide⟩, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    finalJudgmentOn := some 20050817
    splitOn := some 20061010
    suitOn := some 20150618 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2017Da213197
