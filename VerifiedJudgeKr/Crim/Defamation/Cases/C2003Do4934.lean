import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-06-25 선고 2003도4934 (명예훼손(일부 인정된 죄명 : 모욕)·폭행)

원문: precedent-kr `형사/대법원/대법원_2004-06-25_2003도4934.md` (sha256 `5c64ea4e1944e518…`).
문장 대장: `docs/defamation/ledger/2003도4934.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do4934

namespace I1

/-!
## 쟁점 2003도4934-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s23] 원문: "위의 법리에 비추어 기록을 살펴보면, 이와 같은 원심의 판단은 옳은 것으로 수긍이 가고, 거기에 정당행위 또는 정당방위에 관한 법리를 오해한 위법이 있다고 할 수 없다."

**미증명** (no_facts): 정당행위·정당방위를 부정한 판단만 있고 유죄의 적극 요건(사실 적시, 특정, 저하 내용, 고의)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "비방하는 말을 들은 사람들이 기자, 방송국 PD, 신문사 편집국장" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "정당행위에 해당하지 않고" -/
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

namespace I3

/-!
## 쟁점 2003도4934-3 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s54] 원문: "이와 같은 원심의 판단은 옳은 것으로 수긍이 가고, 거기에 모욕죄에 있어서의 위법성 조각사유에 관한 법리를 오해한 위법이 있다고 할 수 없다."

**미증명** (no_facts): 모욕의 적극 요건(경멸적 표현, 특정, 고의)을 말하는 구절이 판결문에 없다. 쟁점은 제310조 적용 배제와 정당행위다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "피고인이 글을 게시한 인터넷 게시판" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "정당행위에 해당하지도 않는다" -/
  a1 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003도4934-4 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s75] 원문: "이와 같은 원심의 사실인정과 판단은 옳은 것으로 수긍이 가고, 거기에 채증법칙을 위배하여 사실을 오인하거나 전문진술을 기재한 조서의 증거능력 또는 명예훼손죄에서의 공연성에 관한 법리를 오해한 위법이 있다고 할 수 없다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s75] 원문: "공소외 7가 피고인으로부터 들은 말" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s75] 원문: "타인에게 전파할 개연성이 있다고 보기에 부족" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G307Fact w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.DefamationLedger.Cases.C2003Do4934
