import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2001-07-27 선고 99두9919 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-27_99두9919.md` (sha256 `b510b9219500d4f1…`).
문장 대장: `docs/lux13/ledger/99두9919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C99Du9919

namespace I2

/-!
## 쟁점 99두9919-2 — 보정용

법원의 결론: 중과하지 않는다
[s18] 원문: "취득세 중과대상에 해당하지 아니한다고 판단한 것은 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1994. 12. 22. 법률 제4794호로 개정되기 전의 것) 제105조 제5항, 제111조 제3항, 제112조 제2항" -/
  f1 : w.lawBefore = some 4794
  /-- [m1] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제84조의3 제1항 제1호의2" -/
  f2 : w.decreeBefore = some 14481
  /-- [s18] 원문: "취득세 중과대상에 해당하지 아니한다고 판단한 것" -/
  f3 : w.tax = .acquisition
  /-- [s18] 원문: "이는 골프장의 운영 및 유지·관리에 활용되고 있지 아니하므로, 취득세 중과대상에 해당하지 아니한다고 판단한 것" -/
  f4 : w.ground = .golf
  /-- [s18] 원문: "자연상태 그대로인 이 사건 잔여면적 중의 토지 283,396㎡" -/
  f5 : w.object = .land
  /-- [s18] 원문: "자연상태 그대로인 이 사건 잔여면적 중의 토지 283,396㎡" -/
  f6 : w.naturalLandscape = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "이는 골프장의 운영 및 유지·관리에 활용되고 있지 아니하므로" -/
  a1 : ¬ w.landscapeInUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  intro hh
  simp only [Heavy, hf.f4] at hh
  have h1 := hf.f1
  have h2 := hf.f2
  have h3 := hf.f3
  have h4 := ha.a1
  have h5 := hf.f6
  cases hh <;> simp_all [GolfOpenDef, GolfMemberDef, GolfScope, DecreeV, LawV, inForce]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4794
    decreeBefore := some 14481
    ground := .golf
    object := .land
    naturalLandscape := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C99Du9919
