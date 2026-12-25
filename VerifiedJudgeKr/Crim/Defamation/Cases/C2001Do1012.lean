import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2001-06-12 선고 2001도1012 (출판물에의한명예훼손·공직선거및선거부정방지법위반·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2001-06-12_2001도1012.md` (sha256 `bb1537c0f3a30fea…`).
문장 대장: `docs/defamation/ledger/2001도1012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2001Do1012

namespace I1

/-!
## 쟁점 2001도1012-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s8] 원문: "정당행위에 해당하지 아니한다고 판단한 것은 옳고"

**미증명** (no_facts): 연설·유인물 내용이 사실 적시인지, 특정·사회적 평가 저하·고의를 말하는 구절이 없어 어느 죄의 요건도 다 갖추지 못한다. 쟁점은 노동조합 활동의 정당행위 여부다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "유인물을 시민들에게 나누어주는" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "정당행위에 해당하지 아니한다" -/
  a1 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001도1012-2 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s12] 원문: "원심이 같은 취지에서 피고인들의 판시 행위가 공공의 이익을 위하여 사실을 적시한 것으로 볼 수 없다고 판단한 것은 옳고, 거기에 상고이유의 주장과 같은 형법 제310조의 위법성조각사유에 관한 법리오해 등의 잘못이 없다."

**미증명** (no_facts): 제310조 조각은 부정했으나(공익성 부정) 유죄의 다른 요건(사실 적시, 특정, 저하 내용, 고의)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "중앙당사 앞에서 그가 노동조합을 탄압하는 악덕 기업주라고 비방하는 집회를 개최" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공공의 이익을 위한 것이라고 볼 수 없다" -/
  a1 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2001Do1012
