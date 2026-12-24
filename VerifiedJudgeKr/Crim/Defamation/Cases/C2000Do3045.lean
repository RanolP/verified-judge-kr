import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2002-06-28 선고 2000도3045 (출판물에의한명예훼손·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2002-06-28_2000도3045.md` (sha256 `9e34a2312b9e9c00…`).
문장 대장: `docs/defamation/ledger/2000도3045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2000Do3045

namespace I1

/-!
## 쟁점 2000도3045-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s14] 원문: "피고인에게 출판물에 의한 명예훼손죄의 책임이 있다고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: press_indirect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "서울시 ○○○○장이었던 공소외 1에게 그 동안의 분쟁 경위와 검찰의 사건처리를 설명하고" -/
  f1 : w.toldTo = some .nonJournalist

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "기사화 되도록 특별히 부탁하였다거나 공소외 2가 이를 언론에 공개하여 기사화 할 것이 고도로 예상되는 특별한 사정이 있다고 보기 어렵다" -/
  a1 : ¬ w.reportExpected

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G309False w := by
  simp [G309False, PressMedium, PressLink, Aim, Core, Eligible, False_, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toldTo := some .nonJournalist
    reportExpected := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000도3045-2 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s21] 원문: "원심의 위와 같은 사실인정과 판단은 수긍이 되고, 거기에 상고이유로 지적하는 바와 같은 출판물에 의한 명예훼손죄에 있어서 허위 사실에 관한 법리를 오해하거나 채증법칙을 위배하여 사실을 오인한 위법 혹은 허위의 인식 여부에 관한 사실오인의 위법이 있다고 할 수 없다."

**미증명** (no_facts): 유죄의 다른 요건(출판물 이용 수단, 사실 적시, 사회적 평가 저하, 고의)을 말하는 구절이 판결문에 없다. 비방 목적·허위·허위 인식 판단만 있다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "비방할 목적이 있다고 인정한 것은 정당" -/
  a1 : w.slanderPurpose
  /-- [s20] 원문: "제보내용이 모두 허위 사실" -/
  a2 : w.falsityProven
  /-- [s20] 원문: "허위의 인식이 있었다" -/
  a3 : w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    slanderPurpose := True
    falsityProven := True
    knewFalse := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2000Do3045
