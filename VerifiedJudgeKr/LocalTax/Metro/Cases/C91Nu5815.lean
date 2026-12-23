import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1992-01-21 선고 91누5815 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-01-21_91누5815.md` (sha256 `e757cfbdd346b57e…`).
문장 대장: `docs/metro13/ledger/91누5815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C91Nu5815

namespace I1

/-!
## 쟁점 91누5815-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심이 위 각 증거에 관하여는 아무런 언급도 없이 위와 같이 판단하고 말았음은 증거가치의 판단을 그르쳐 판결에 영향을 미친 위법을 저지른 것"

**미증명** (court_undetermined): 대법원은 상계지점이 실질적으로 인적·물적 설비를 갖추고 계속하여 사무 또는 사업을 행한 장소인지(branchSubstance)에 관하여 원심이 반대 증거를 판단하지 않았다는 이유로 파기환송했고, 중과 여부의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "지방세법 제138조 제1항 제3호 및 같은법시행령 제102조 제2항 소정의 등록세 중과세 요건에 해당하므로 피고의 이 사건 과세처분은 정당하다 하여" -/
  f1 : w.basis = .metroCorp
  /-- [s7] 원문: "지방세법 제138조 제1항 제3호 및 같은법시행령 제102조 제2항 소정의 등록세 중과세 요건에 해당하므로 피고의 이 사건 과세처분은 정당하다 하여" -/
  f2 : w.tax = .registration
  /-- [s7] 원문: "그 해 6. 28. 지점설치등기를 마쳤으며" -/
  f3 : w.eventKind = .branch
  /-- [s7] 원문: "원고 법인이 1988. 6. 4. 서울 노원구 상계동 695 지상 2층 상가건물 920.86㎡ 매수하여 그 해 8. 4.소유권이전등기를 한 사실" -/
  f4 : w.regDate = some 19880804
  /-- [s7] 원문: "원고 법인이 1988. 6. 4. 서울 노원구 상계동 695 지상 2층 상가건물 920.86㎡ 매수하여 그 해 8. 4.소유권이전등기를 한 사실" -/
  f5 : w.propPlace = some .seoul
  /-- [s9] 원문: "원고 법인은 원심인정과 같이 이 사건 상계지점 소재지에 사업자등록을 마치고" -/
  f6 : w.branchRegistered = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PropOk w := by
  exact ⟨.seoul, hf.f5, trivial, fun _ => rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    regDate := some 19880804
    propPlace := some .seoul
    branchRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C91Nu5815
