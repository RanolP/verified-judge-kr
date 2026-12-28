import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2004-07-09 선고 2004다17191 (임대료등)

원문: precedent-kr `민사/대법원/대법원_2004-07-09_2004다17191.md` (sha256 `55a4bbe980761e4c…`).
문장 대장: `docs/corpnull429/ledger/2004다17191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2004Da17191

namespace I1

/-!
## 쟁점 2004다17191-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s24] 원문: "신설회사인 피고가 대우중공업의 원고에 대한 이 사건 임료 채무를 회사분할에 의하여 승계하였다고 보아야 할 것이다"

**미증명** (no_facts): 순환: 연체 임료 채무가 "출자한 재산에 관한 채무"여서 신설회사가 맡은 채무인지(assignedTo)가 바로 다툰 점이고, 이를 전제로 받으면 결론을 되풀이하게 된다. 연대책임이 배제되지 않았다고 볼 채권자보호절차의 사실도 판결문에 없다. 분할 전 채무라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대우중공업은 존속한 채 그 기계부문 영업을 분리하여 피고를" -/
  f1 : w.respondent = some .recipient
  /-- [s26] 원문: "회사분할 이전에 발생한 이 사건 연체 임료" -/
  f2 : w.debtBefore = some true
  /-- [s9] 원문: "상법 제530조의9 제2항에 의한 주주총회의 특별결의로 분할에 의하여 피고와 대우조선공업을 설립하되" -/
  f3 : w.route = some .resolution
  /-- [s21] 원문: "신설회사들은 본 분할계획서에 별도로 정하지 않은 한 분할회사의 채무 중에서 출자한 재산에 관한 채무만을 부담한다." -/
  f4 : w.clause = some .contributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true
    route := some .resolution
    clause := some .contributed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2004Da17191
