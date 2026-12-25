import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2009-05-28 선고 2007다354 (저작권침해금지등)

원문: precedent-kr `민사/대법원/대법원_2009-05-28_2007다354.md` (sha256 `29101d14e46b565b…`).
문장 대장: `docs/copyright/ledger/2007다354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2007Da354

namespace I1

/-!
## 쟁점 2007다354-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s11] 원문: "저작권법에 의하여 보호되는 저작물이라고 할 수 없다"

**미증명** (no_facts): 다툼은 기사들이 "사실의 전달에 불과한 시사보도"(구법 제7조 제5호)인지다. "있는 그대로 전달하는 정도에 그치는 것"은 그 조문 요건의 결론 판단이고, 개별 기사의 내용에 관한 원자 사실이 없다. 빠진 사실: 개별 기사의 내용과 표현(사실 전달 외의 부분이 있는지).
-/

end I1

namespace I2

/-!
## 쟁점 2007다354-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s15] 원문: "양 기사 사이에 실질적인 유사성이 있다 할 것이다"

**미증명** (no_facts): 핵심 표현의 전재(복제)라는 법원의 평가를 판단 전제로 받아 이용(복제)을 부분 증명한다. 이 판결문의 이 쟁점 부분에는 허락 없이 실었다는 사실 구절과 저작물성·권리 귀속의 전제가 없다. 빠진 사실: 허락 없이 실었다는 사실, 대상 기사의 저작물성·권리 귀속을 말하는 구절.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고의 기사 중 핵심적인 표현부분을 그대로 전재" -/
  a1 : w.copiedCoreVerbatim

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : Uses w .reproduction := by
  exact .verbatim ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedCoreVerbatim := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2007Da354
