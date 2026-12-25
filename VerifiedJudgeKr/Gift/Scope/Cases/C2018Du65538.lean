import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2020-11-12 선고 2018두65538 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-11-12_2018두65538.md` (sha256 `0db85d395fb6ed5d…`).
문장 대장: `docs/gift2/ledger/2018두65538.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2018Du65538

namespace I1

/-!
## 쟁점 2018두65538-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s25] 원문: "원고의 주장을 배척한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: art42_independent, relatedness_at_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 상증세법 제42조 제1항 제3호에 근거하여" -/
  f1 : w.grounds = [.capitalTxn]
  /-- [s21] 원문: "이 사건 전환사채를 코센 주식 5,648,267주(이하 ‘이 사건 주식’이라 한다)로 전환하였는데" -/
  f2 : w.capitalChange
  /-- [s22] 원문: "2,321,437,737원" -/
  f3 : w.gain = some 2321437737
  /-- [s21] 원문: "원고는 2013. 2. 13. 1주당 779원을 전환가액으로 하여" -/
  f4 : w.taxDate = 20130213

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "코센의 특수관계인이 된 이후인 2013. 2. 13." -/
  a1 : w.relatedToCounterparty

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w := by
  refine ⟨.capitalTxn, by simp [hf.f1], ?_⟩
  exact ⟨by rw [hf.f4]; decide, hf.f2, ⟨_, hf.f3, by decide⟩, fun h => h.1 ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.capitalTxn], capitalChange := True, gain := some 2321437737, relatedToCounterparty := True, taxDate := 20130213 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두65538-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s33] 원문: "제42조 제3항의 해석·적용에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: relatedness_at_conversion
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "코센과 특수관계에 있었다고 인정" -/
  a1 : w.relatedToCounterparty

theorem holding (w : World) (ha : Assessments w) : ¬ PracticeException w := by
  exact fun h => h.1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    relatedToCounterparty := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2018Du65538
