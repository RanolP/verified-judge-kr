import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1990-09-28 선고 90누127 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-09-28_90누127.md` (sha256 `8150aa409c34f56d…`).
문장 대장: `docs/metro13/ledger/90누127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C90Nu127

namespace I1

/-!
## 쟁점 90누127-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "한남동지점이 위 화양동 소재 서울연락사무소로의 지점이전이라고 볼 수 없다고 판시한 것은 그 이유설시에서 다소 미흡한 점이 있으나 그 결론에 있어서 정당하다"

**미증명** (rule_gap): 법원이 판단한 것은 '최초 설치된 지점이 동일성을 유지한 채 이전되었으면 5년은 최초 설치일부터 센다. 한남동 지점은 폐쇄·소멸했으므로 그 이전이 아니다'라는 것인데, 지점 이전의 동일성(업무의 계속성)과 5년 기산점에 관한 법리가 규칙에 없다. 사실도 모자란다: 이 사건 부동산의 등기일·취득일(판결문은 1986. 10. 13. '매수'만 적었다), 새 지점의 설치일, 새 지점이 인적·물적 설비를 갖춘 장소라는 판단 구절, 관계되어 취득했다는 판단 구절이 없어 Scope·TriggerMet도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "새로운 지점이 설치된 날로부터 5년이 경과하기 전에 원고 회사가 이 사건 오천주유소 부동산을 취득하였음이 명백한 이상 이 사건 부동산취득에 대하여는 등록세가 중과세가 되어야 한다고 판시하였는바" -/
  f1 : w.basis = .metroCorp
  /-- [s14] 원문: "이 사건 부동산취득에 대하여는 등록세가 중과세가 되어야 한다고 판시하였는바" -/
  f2 : w.tax = .registration
  /-- [s8] 원문: "같은달 25. 관할세무서에 오천주유소로 하여 새로운 지점설치를 사유로 사업자등록을 한 후 주유소영업을 개시하였으며" -/
  f3 : w.eventKind = .branch
  /-- [s8] 원문: "서울 강남구 (주소 4 생략), (주소 5 생략)의 이 사건 대지 및 건물을 매수하고 그곳으로 위 (주소 3 생략) 지점을 이전하는 지점이전등기를 하고" -/
  f4 : w.propPlace = some .seoul
  /-- [s8] 원문: "서울 강남구 (주소 4 생략), (주소 5 생략)의 이 사건 대지 및 건물을 매수하고 그곳으로 위 (주소 3 생략) 지점을 이전하는 지점이전등기를 하고" -/
  f5 : w.eventPlace = some .seoul
  /-- [s8] 원문: "같은달 25. 관할세무서에 오천주유소로 하여 새로운 지점설치를 사유로 사업자등록을 한 후 주유소영업을 개시하였으며" -/
  f6 : w.branchRegistered = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PropOk w ∧ ∃ p, w.eventPlace = some p ∧ InMetro w p := by
  exact ⟨⟨.seoul, hf.f4, trivial, fun _ => rfl⟩, .seoul, hf.f5, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    propPlace := some .seoul
    eventPlace := some .seoul
    branchRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C90Nu127
