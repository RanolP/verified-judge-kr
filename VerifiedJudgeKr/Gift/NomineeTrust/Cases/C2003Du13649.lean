import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2004-12-23 선고 2003두13649 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-23_2003두13649.md` (sha256 `733d2b0c9baa079a…`).
문장 대장: `docs/gift45/ledger/2003두13649.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2003Du13649

namespace I1

/-!
## 쟁점 2003두13649-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "소외 1이 원고에게 이 사건 주식을 명의신탁함에 있어 누진세인 종합소득세 등 조세의 부담을 경감시키려는 등의 조세회피 목적이 없었다고 단정할 수는 없다"

**미증명** (rule_gap): 법원은 조세회피 목적이 '없었다고 단정할 수는 없다'고 했다(증명책임이 명의자에게 있다는 법리에 따른 결론). 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 옮기면 ¬ NoAvoidance w는 규칙에서 나온다. Deemed w는 나오지 않는다: 이 사건 주식이 주주명부에 원고 이름으로 명의개서되었다고 법원이 인정한 구절이 없다(s8은 '원고 명의로 취득'이라고만 했고, s12 괄호의 '주주명부상 명의개서 없이 거래한 것으로 보아'는 다른 주식에 대한 과세관청의 평가다). 명의개서일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s8] 원문: "소외 5 회사가 유상증자하면서 발행한 주식 28,000주(이하 ‘이 사건 주식’이라 한다)를 원고 명의로 취득하였다가" -/
  f2 : w.asset = .share
  /-- [s8] 원문: "소외 5 회사가 유상증자하면서 발행한 주식 28,000주(이하 ‘이 사건 주식’이라 한다)를 원고 명의로 취득하였다가" -/
  f3 : w.origin = .paidInIncrease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소외 1이 원고에게 이 사건 주식을 명의신탁함에 있어" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 ∧ Target w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    origin := .paidInIncrease
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2003Du13649
