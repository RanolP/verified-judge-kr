import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2014-08-26 선고 2012도10777 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2014-08-26_2012도10777.md` (sha256 `b63e15aa1d564303…`).
문장 대장: `docs/copyright/ledger/2012도10777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2012Do10777

namespace I1

/-!
## 쟁점 2012도10777-1 — 보정용

법원의 결론: 촬영물과 원저작물의 실질적 유사성 인정
[s17] 원문: "위 사진들과 이 사건 저작물 사이에 실질적 유사성이 있다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: photographed_similarity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 저작물의 원래 모습이 온전히 또는 대부분 인식이 가능한 크기와 형태로 사진의 중심부에 위치하여" -/
  f1 : w.workProminentInPhoto

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "주된 표현력을 발휘하는 중심적인 촬영의 대상 중 하나로 보인다" -/
  a1 : ¬ w.onlyIncidentalInclusion
  /-- [s14] 원문: "그 창조적 개성이 그대로 옮겨져 있다" -/
  a2 : w.creativityCarriedOver

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SimilarByPhotographing w := by
  exact .prominent hf.f1 ha.a2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workProminentInPhoto := True
    onlyIncidentalInclusion := False
    creativityCarriedOver := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012도10777-2 — 보정용

법원의 결론: 인용 면책 대상이 아님
[s25] 원문: "정당한 범위 안에서 공정한 관행에 합치되게 인용된 것이라고 보기 어렵다"

**미증명** (rule_gap): 정당한 인용인지는 [s19]의 여러 요소 종합 판단이다. 영리 목적·중심적 비중·수요 대체를 충분조건으로 하는 일반 법리가 없다(한 판결에 맞춘 규칙이 된다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "포토라이브러리 업체에 대한 위탁을 위하여 이 사건 침해사진들을 배포한 것이므로" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2012Do10777
