import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2003-08-19 선고 2001두10974 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-19_2001두10974.md` (sha256 `b9215749140f5eaa…`).
문장 대장: `docs/metro13/ledger/2001두10974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2001Du10974

namespace I1

/-!
## 쟁점 2001두10974-1 — 보정용

법원의 결론: 중과하지 않는다
[s11] 원문: "등록세 중과세 대상이 되는 부동산등기는 새로 전입하는 대도시인 서울에 소재하는 부동산에 관한 취득등기를 하는 경우에 한정된다고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: one_metro
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 지방세법(2000. 12. 29. 법률 제6312호로 개정되기 전의 것) 제138조 제1항 제3호, 같은법시행령 제102조 제2항의 규정에 의하여 등록세를 중과한 이 사건 처분" -/
  f1 : w.basis = .metroCorp
  /-- [s7] 원문: "원고가 과밀억제권역에 속하는 대도시인 고양시에서 서울특별시로 본점을 이전한 것" -/
  f2 : w.eventKind = .relocation
  /-- [s7] 원문: "원고가 과밀억제권역에 속하는 대도시인 고양시에서 서울특별시로 본점을 이전한 것" -/
  f3 : w.fromPlace = some .capital
  /-- [s7] 원문: "원고가 과밀억제권역에 속하는 대도시인 고양시에서 서울특별시로 본점을 이전한 것" -/
  f4 : w.eventPlace = some .seoul
  /-- [s7] 원문: "대도시의 범위 내에 속하는 고양시에 소재한 이 사건 부동산을 취득하여" -/
  f5 : w.propPlace = some .capital

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_prop w hf.f1
  intro ⟨p, hp, _, hd⟩
  rw [hf.f5] at hp
  cases hp
  have h := hd ⟨hf.f2, hf.f3, hf.f4⟩
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .relocation
    fromPlace := some .capital
    eventPlace := some .seoul
    propPlace := some .capital }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2001Du10974
