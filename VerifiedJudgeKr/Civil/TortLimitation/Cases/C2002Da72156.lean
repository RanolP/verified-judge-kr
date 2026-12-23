import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2003-11-28 선고 2002다72156 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2003-11-28_2002다72156.md` (sha256 `d658c972b64cc5a7…`).
문장 대장: `docs/tort766/ledger/2002다72156.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2002Da72156

namespace I1

/-!
## 쟁점 2002다72156-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s12] 원문: "원고의 신뢰상실로 인한 손해배상청구권은 시효로 인하여 소멸되었다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "불법행위로 인한 손해배상청구권의 소멸시효기간" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "소외 1 대통령의 피해보상에 관한 담화와 이에 이은 국방부장관의 담화 및 피해신고 공고에 따라 피해신고를 마침으로써 소멸시효 완성 등 법률적 장애사유에도 불구하고 피고가 삼청교육 관련 피해를 보상해 줄 것이라는 강한 신뢰를 가지게 되었는데" -/
  f2 : w.debtor = .state
  /-- [s12] 원문: "2001. 9. 15.에 이르러 소가 제기된 이 사건" -/
  f3 : w.claimDate = some 20010915

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "1993. 2. 24. 퇴임한 이상, 그 때 삼청교육 피해자들의 신뢰는 상실되어 손해배상청구권이 발생하였다고 할 것이고" -/
  a1 : w.tortOn 19930224

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  refine lapsed_of_long w (long_lapsed_intro w 19930224 20010915 hf.f1 ha.a1 hf.f3 ?_)
  rw [longYears_of_public_debtor w (by simp [hf.f2])]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20010915
    tortOn := fun d => d = 19930224 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2002Da72156
