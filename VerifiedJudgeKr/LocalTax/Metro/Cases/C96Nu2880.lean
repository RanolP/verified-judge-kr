import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1996-08-23 선고 96누2880 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-08-23_96누2880.md` (sha256 `77cf8a6c3acf4825…`).
문장 대장: `docs/metro13/ledger/96누2880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C96Nu2880

namespace I1

/-!
## 쟁점 96누2880-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "취득세 중과대상에서 제외되는 공장 이전에 해당하지 아니한다고 한 원심의 판단은 당원의 위 견해와 그 취지를 같이 하는 것으로 정당하고"

**미증명** (no_facts): `FactoryHeavy`에 필요한 부동산 소재지(대도시 안)를 적은 문장이 판결문에 없다(피고가 인천광역시 계양구청장이라는 당사자 표시뿐이다). 또 법원은 (1) 이 사건 부동산이 시행규칙 제47조 제1호의 공장에 해당하고 (2) 임차인의 이전이 중과 제외 대상인 공장이전에 해당하지 않는다고 판단했을 뿐 "공장을 신설하기 위한 취득"이라고 말한 구절이 없고, 공장 해당 여부와 공장이전 제외는 규칙·어휘에 없어 `w.factoryNew`를 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[2] 지방세법 제112조 제3항, 구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제84조의2 제2항 제2호" -/
  f1 : w.decreeBefore = some 14481
  /-- [s14] 원문: "원고가 취득한 이 사건 부동산을 임차하여 공장을 이전한 것은 취득세 중과대상에서 제외되는 공장 이전에 해당하지 아니한다" -/
  f2 : w.tax = .acquisition
  /-- [s14] 원문: "원고가 취득한 이 사건 부동산을 임차하여 공장을 이전한 것은 취득세 중과대상에서 제외되는 공장 이전에 해당하지 아니한다" -/
  f3 : w.basis = .factory

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14481
    tax := .acquisition
    basis := .factory }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C96Nu2880
