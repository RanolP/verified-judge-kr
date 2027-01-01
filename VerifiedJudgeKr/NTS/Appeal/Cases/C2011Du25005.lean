import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2013-02-14 선고 2011두25005 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-14_2011두25005.md` (sha256 `b7024beda7f0df0a…`).
문장 대장: `docs/nts55/ledger/2011두25005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2011Du25005

namespace I1

/-!
## 쟁점 2011두25005-1 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s29] 원문: "이 사건 소는 당초부터 최종 2002년 귀속 종합소득세의 취소를 구하는 의사로 제기된 것으로서 그 제소기간을 준수하였다고 할 것이다"

**미증명** (vocab_gap): 제소기간의 기산일(SuitStartL.decision)에는 다투는 처분(제2차 증액경정처분)에 대한 심사청구가 있었다는 사실((w.claim .review).made)과 그 결정의 통지일이 필요하다. 판결문이 인정한 사실은 제1차 증액경정처분에 대한 심사청구(s20)뿐이고, 그것이 제2차 증액경정처분의 취소를 구하는 의사를 묵시적으로 포함한다는 것은 법원의 해석(s26)이라 값 필드 made로 옮길 어휘가 없다. 심사결정의 통지를 받은 날짜도 판결문에 없다(s28은 '통지를 받은 날부터 90일 이내'라고만 한다). 전심 요건(증액경정처분의 정당한 사유), 필요적 전치, 제소일이 당초의 소 제기일이라는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고의 종합소득세 26,480,805원을 증액경정함으로써" -/
  f1 : w.tax = .national
  /-- [s21] 원문: "심리가 진행 중이던 2007. 5. 1. 원고가 대표자로 있던 대경건설의 2002 사업연도 손금불산입액을 원고에 대한 상여로 소득처분하는 한편 그 금액을 원고의 종합소득금액에 합산하여 원고의 종합소득세 26,480,805원을 증액경정함으로써" -/
  f2 : w.dispDate = some 20070501
  /-- [s25] 원문: "제1차 증액경정처분에 대한 심사청구절차의 진행 중에 제2차 증액경정처분이 이루어졌고" -/
  f3 : w.supersedes = true
  /-- [s22] 원문: "국세청장은 제1차 증액경정처분에 대한 원고의 주장을 일부 받아들여 2007. 12. 18. ‘2002년도 지급이자 51,033,422원을 필요경비로 추가 인정하여 과세표준과 세액을 경정하라’는 취지의 결정(이하 ‘이 사건 심사결정’이라 한다)을 하였고" -/
  f4 : w.priorMerits = true
  /-- [s23] 원문: "원고는 2008. 3. 18. 이 사건 소를 제기하면서" -/
  f5 : w.suitFiled = some 20080318
  /-- [s28] 원문: "2009. 11. 16. 제2차 증액경정처분에 의하여 증액된 한편 2008. 1. 11. 감액경정처분에 의하여 감액된 최종 2002년 귀속 종합소득세 32,022,179원의 취소를 구하는 것으로 청구취지를 변경한 것" -/
  f6 : w.suitAmended = some 20091116
  /-- [s25] 원문: "제1차 증액경정처분에 대한 심사청구절차의 진행 중에 제2차 증액경정처분이 이루어졌고" -/
  f7 : w.priorPair = some .raised

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "그 위법사유도 공통된다" -/
  a1 : w.commonGround

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ExhaustOk w ∧ Mandatory w ∧ SuitDateL w 20080318 := by
  exact ⟨exhaustOk_of_excused w (.superseding hf.f3 hf.f4 (Or.inl ha.a1) (by simp [IndependentPair, hf.f7]) (by simp [hf.f7])), Or.inl hf.f1, .corrected _ hf.f3 ha.a1 hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20070501
    supersedes := true
    priorMerits := true
    suitFiled := some 20080318
    suitAmended := some 20091116
    commonGround := True
    priorPair := some .raised }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2011Du25005
