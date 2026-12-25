import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2014-10-15 선고 2012두22706 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-10-15_2012두22706.md` (sha256 `aba942bb35c8741c…`).
문장 대장: `docs/gift48/ledger/2012두22706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2012Du22706

namespace I1

/-!
## 쟁점 2012두22706-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 원심의 판단은 정당"

**미증명** (rule_gap): 공익신탁이 아니라는 인정 사실이 없다. s12는 "허가를 얻어 공익신탁을 인수하였다고 볼 만한 자료가 없"다는 판단이다. 법원의 다른 근거는 s15(절차 이행만 위임한 법률관계는 공익신탁이 아니다)와 s11의 위임 사실인데, 규칙의 TrustRoute는 주무관청 허가만 요건으로 하고 위임만 한 관계를 담지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2009. 4. 22. 사망" -/
  f1 : w.inheritanceDate = some 20090422
  /-- [s11] 원문: "2010. 2. 27. 위 요청에 기하여" -/
  f2 : w.performDate = some 20100227
  /-- [s12] 원문: "원고들이 이 사건 주식의 존재를 몰랐다는 사정" -/
  f3 : w.excuse = some .unawareOfAsset

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ TimelyRoute w := by
  intro h
  rcases h with ⟨i, p, hi, hp, hd⟩
  rw [hf.f1] at hi; cases hi
  rw [hf.f2] at hp; cases hp
  rcases hd with hd | hd
  · exact absurd hd (by decide)
  · rw [hf.f3] at hd; cases hd

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inheritanceDate := some 20090422
    performDate := some 20100227
    excuse := some .unawareOfAsset }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2012Du22706
