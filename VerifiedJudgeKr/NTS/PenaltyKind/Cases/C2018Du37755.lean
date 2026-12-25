import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2022-09-15 선고 2018두37755 (증여세연대납세의무자지정통지처분등취소[기존 주식에 대한 명의신탁 증여의제와 별도로, 기존 주식의 담보대출금으로 취득한 신 주식에 대하여 증여의제 규정을 중복 적용하여 증여세를 부과하고, 명의신탁자를 기준으로 부정행위 유무를 판단하여 부당무신고가산세를 부과한 사안])

원문: precedent-kr `세무/대법원/대법원_2022-09-15_2018두37755.md` (sha256 `009bed675301e4be…`).
문장 대장: `docs/nts47/ledger/2018두37755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2018Du37755

namespace I2

/-!
## 쟁점 2018두37755-2 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s30] 원문: "심리하여 이 사건 처분 중 부당무신고가산세 부분의 적법 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 신고의무자인 명의수탁자가 부정행위를 했는지 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "부당무신고가산세 부분" -/
  f1 : w.kind = some .noReturn
  /-- [s12] 원문: "계열사의 임직원과 친인척 등의 명의로" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2018두37755-4 — 검증용(사후 검증)

법원의 결론: 적법
[s52] 원문: "부정행위 인정 여부에 관한 법리 등을 오해한 잘못이 없다"

**미증명** (other): 수긍된 원심 평가(s48·s51)는 "원고의 무신고에 관한 부정행위를 인정할 수 있다"로 결론 자체다. 조세포탈 목적과 적극적 행위를 따로 판단한 구절이 없고, "4,000만 원 초과에도 세부담이 적어진다"는 사정에서 부정행위를 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s51] 원문: "종합소득세 과세표준 무신고" -/
  f1 : w.kind = some .noReturn
  /-- [s12] 원문: "계열사의 임직원과 친인척 등의 명의로" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2018두37755-5 — 검증용(사후 검증)

법원의 결론: 적법
[s55] 원문: "부정행위 인정 여부에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 부정행위 요건 가운데 "조세포탈 목적에서 비롯되었다"는 판단 구절이 없다(s13의 조세회피 목적은 과세관청이 본 것이고 증여의제 요건이다). "계획적 은닉"만 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "양도소득세 과세표준 무신고" -/
  f1 : w.kind = some .noReturn
  /-- [s12] 원문: "계열사의 임직원과 친인척 등의 명의로" -/
  f2 : w.nomineeUse = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s54] 원문: "원고가 계획적으로 명의신탁 사실을 은닉하였다" -/
  a1 : w.unjustActShown

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true
    unjustActShown := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2018두37755-6 — 검증용(사후 검증)

법원의 결론: 위법
[s71] 원문: "부정행위에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 수긍된 원심 평가(s69·s70)는 "실명전환 없이 양도한 사정만으로는 부정행위를 인정하기 어렵다"로 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s69] 원문: "양도소득세 과세표준 무신고" -/
  f1 : w.kind = some .noReturn
  /-- [s69] 원문: "차명으로 취득한 주식에 대해서는 이를 실명으로 전환하지 아니한 채 양도하였다" -/
  f2 : w.nomineeUse = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I6

end VJK.NTS.PenaltyKind.Cases.C2018Du37755
