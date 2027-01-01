import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2012-11-29 선고 2012도10269 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2012-11-29_2012도10269.md` (sha256 `ab36442da669d232…`).
원심: 서울고등법원 2012-08-09 선고 2012노1259, precedent-kr `형사/하급심/서울고등법원_2012-08-09_2012노1259.md` (sha256 `4f9b2d47173428da…`).
문장 대장: `docs/dui44/ledger/2012도10269.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2012Do10269

namespace I1

/-!
## 쟁점 2012도10269-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s13] 원문: "이와 다른 주장을 내세우는 나머지 상고이유 주장은 모두 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: prior_before_law, prior_expired
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2012-08-09 선고 2012노1259 · a26] 원문: "피고인은 2012. 2. 23. 00:16경"
  상급심에서 파기·배척되지 않음: 대법원에서 다툰 것은 위반 전력에 개정 전 전과와 실효된 전과가 들어가는지와 양형뿐이고(s8, s10~s13), 원심이 인정한 전과·운전 사실은 다투어지지 않은 채 상고가 기각됐다(s6). -/
  f1 : w.actDate = some 20120223
  /-- [m1] 원문: "도로교통법 제44조 제1항, 제148조의2 제1항 제1호" -/
  f2 : w.penalty = some .art148_2
  /-- [원심 서울고등법원 2012-08-09 선고 2012노1259 · a20] 원문: "도로교통법위반(음주운전)죄로 2004. 12. 27. 인천지방법원에서 벌금 100만 원, 2007. 6. 27. 대구지방법원에서 벌금 150만 원, 2008. 4. 15. 인천지방법원에서 벌금 200만 원의 각 약식명령을 고지 받았고"
  상급심에서 파기·배척되지 않음: 대법원에서 다툰 것은 위반 전력에 개정 전 전과와 실효된 전과가 들어가는지와 양형뿐이고(s8, s10~s13), 원심이 인정한 전과·운전 사실은 다투어지지 않은 채 상고가 기각됐다(s6). -/
  f3 : ∃ n, w.priorDrunk = some n ∧ 2 ≤ n
  /-- [원심 서울고등법원 2012-08-09 선고 2012노1259 · a26] 원문: "혈중알콜농도 0.122%의 술에 취한 상태로 자동차를 운전하였다"
  상급심에서 파기·배척되지 않음: 대법원에서 다툰 것은 위반 전력에 개정 전 전과와 실효된 전과가 들어가는지와 양형뿐이고(s8, s10~s13), 원심이 인정한 전과·운전 사실은 다투어지지 않은 채 상고가 기각됐다(s6). -/
  f4 : w.bac = some (.found 122)
  /-- [원심 서울고등법원 2012-08-09 선고 2012노1259 · a26] 원문: "자동차를 운전하였다"
  상급심에서 파기·배척되지 않음: 대법원에서 다툰 것은 위반 전력에 개정 전 전과와 실효된 전과가 들어가는지와 양형뿐이고(s8, s10~s13), 원심이 인정한 전과·운전 사실은 다투어지지 않은 채 상고가 기각됐다(s6). -/
  f5 : w.vehicle = some .automobile
  /-- [원심 서울고등법원 2012-08-09 선고 2012노1259 · a26] 원문: "자동차를 운전하였다"
  상급심에서 파기·배척되지 않음: 대법원에서 다툰 것은 위반 전력에 개정 전 전과와 실효된 전과가 들어가는지와 양형뿐이고(s8, s10~s13), 원심이 인정한 전과·운전 사실은 다투어지지 않은 채 상고가 기각됐다(s6). -/
  f6 : w.operation = some .drove

theorem holding (w : World) (hf : Findings w) : Repeat w := by
  have hr : RepeatSubject w := Or.inl ⟨by simp [Era2011, byVersion, hf.f1], hf.f3⟩
  have hp : PlaceOk w := Or.inl (by simp [OffRoadIncluded, byVersion, hf.f1])
  have ho : OverLimit w := overLimit_of_std05 w 122 (by simp [Std05, byVersion, hf.f1]) hf.f4 (by decide)
  exact ⟨hr, by simp [hf.f5], Or.inl ⟨⟨Or.inl hf.f5, Or.inl hf.f6, hp⟩, ho⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20120223
    penalty := some .art148_2
    priorDrunk := some 3
    vehicle := some .automobile
    operation := some .drove
    bac := some (.found 122) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2012Do10269
