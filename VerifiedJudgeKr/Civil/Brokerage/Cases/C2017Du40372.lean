import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2019-01-31 선고 2017두40372 (중개사무소의개설등록취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-01-31_2017두40372.md` (sha256 `8dce15a972a660a2…`).
문장 대장: `docs/broker33/ledger/2017두40372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2017Du40372

namespace I1

/-!
## 쟁점 2017두40372-1 — 검증용(사후 검증)

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s12] 원문: "원고가 업무정지기간 중에 부동산 매매 등을 의뢰받아 인터넷 포털사이트에 부동산 매물 광고를 한 것은 ‘업무정지기간 중에 중개업무를 한 경우’에 해당한다"

**미증명** (no_facts): 순환: 의뢰받아 매물 광고를 한 것이 알선(중개업무)인지가 바로 쟁점이어서 dealRole·stage·sociallyBrokerage를 법원의 결론에서 받을 수 없다. 업무정지기간의 첫날·끝날과 광고한 날도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "업무정지기간 중에 중개업무를 하였다는 별개의 처분사유를 근거로" -/
  f1 : w.ground = some .workedWhileSuspended
  /-- [s25] 원문: "중개사무소의 개설등록을 취소하는 처분" -/
  f2 : w.sanction = some .mustRevoke
  /-- [s12] 원문: "부동산 매매 등을 의뢰받아" -/
  f3 : w.requested = some true
  /-- [s12] 원문: "부동산 매매 등을 의뢰받아 인터넷 포털사이트에 부동산 매물 광고를 한 것" -/
  f4 : w.object = some .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : KindFits w ∧ ObjectOk w := by
  exact ⟨by simp [KindFits, hf.f1, hf.f2], objectOk_of w hf.f4 (by simp [Obj.Covered])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .workedWhileSuspended
    sanction := some .mustRevoke
    requested := some true
    object := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2017Du40372
