import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2018-10-25 선고 2013두13655 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-10-25_2013두13655.md` (sha256 `d989938c1728555f…`).
문장 대장: `docs/gift45/ledger/2013두13655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2013Du13655

namespace I2

/-!
## 쟁점 2013두13655-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s48] 원문: "이러한 원심의 판단에는 명의신탁 관계 및 조세회피 목적 등에 관한 법리를 오해한 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s28] 원문: "열림기술 주식 300만 주" -/
  f2 : w.asset = .share
  /-- [s28] 원문: "열림기술 주식 300만 주에 관하여 원고 1 명의로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister
  /-- [s38] 원문: "C.C.C.를 대표하여 원고 1과 명의신탁약정에 관한 합의를 하였으며" -/
  f4 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "열림기술이 코스닥 시장 상장심사를 통과할 수 있도록 하기 위한 뚜렷한 이유에서 이루어졌다고 인정할 수 있고" -/
  a1 : w.reason = .other
  /-- [s40] 원문: "그 명의신탁에 부수하여 사소한 조세경감이 생긴 것에 불과하다고 봄이 타당하다" -/
  a2 : w.saving = .minor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) (by simp [ha.a1, ha.a2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    consent := some true
    reason := .other
    saving := .minor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2013Du13655
