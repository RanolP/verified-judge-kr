import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2002-09-04 선고 2001두7268 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-04_2001두7268.md` (sha256 `5236a3d79cb18f75…`).
문장 대장: `docs/rehab152/ledger/2001두7268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2001Du7268

namespace I1

/-!
## 쟁점 2001두7268-1 — 검증용(사후 검증)

법원의 결론: 인가결정으로 실권(면책)되었다
[s22] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (no_facts): 정리절차 개시일이나 과세기간이 개시 전에 끝났다는 구절이 없고, 정리계획인가의 결정이 있었다는 구절도 없다. 원심이 "판시와 같은 사실"을 인정했다고만 한다(s21). 효력 있는 신고가 없었다는 것까지만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "정리채권으로 신고를 하지 아니하였으므로" -/
  f1 : w.act = .cra
  /-- [s21] 원문: "1995년분 법인세 및 농어촌특별세" -/
  f2 : w.tax = true
  /-- [s21] 원문: "1995년분 법인세 및 농어촌특별세" -/
  f3 : w.cause = some .taxPeriod
  /-- [s21] 원문: "제2차 관계인 집회일까지 정리채권으로 신고를 하지 아니하였으므로" -/
  f4 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.filedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Absent w := by
  refine ⟨Or.inl hf.f1, Or.inl ?_⟩
  simp only [NotFiled, hf.f5, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    tax := true
    cause := some .taxPeriod
    filed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2001Du7268
