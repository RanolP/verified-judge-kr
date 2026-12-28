import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2025-07-17 선고 2021도11886 (근로기준법위반[근로자가 시내버스회사 단체협약에서 정한 휴가 청구에 관한 기한을 지나 연차를 지정하자 사용자가 연차를 반려한 사건])

원문: precedent-kr `형사/대법원/대법원_2025-07-17_2021도11886.md` (sha256 `8b8c3f002878504c…`).
문장 대장: `docs/overt56/ledger/2021도11886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2021Do11886

namespace I1

/-!
## 쟁점 2021도11886-1 — 검증용(사후 검증)

법원의 결론: 청구한 시기에 휴가를 줄 의무가 없다
[s30] 원문: "피고인이 이 사건 근로자가 지정한 휴가 시기에 휴가를 주지 않은 것은 근로기준법 제60조 제5항에 따라 적법하게 시기변경권을 행사함에 따른 것이라고 봄이 상당하므로"

**미증명** (other): 순환: 그 시기에 휴가를 주는 것이 사업 운영에 막대한 지장이 있는지(hindrance)가 바로 다툰 점이다. 그 판단을 전제로 받으면 결론을 되풀이하게 된다. 판결은 노선버스처럼 정시성이 중요한 사업에서 단체협약의 청구 기한을 불가피한 사유 없이 넘긴 청구는 막대한 지장이 있는 경우라고 했으나(s20), 규칙에는 이를 사실에서 끌어내는 정의도, 청구 기한과 사유를 담는 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "‘2019. 7. 8. 오후 휴가를 사용하겠다.’고 하였으나" -/
  f1 : w.requested = some true
  /-- [s14] 원문: "피고인이 시기변경권을 행사하여 휴가를 부여하지 않은 것" -/
  f2 : w.timeChanged = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    requested := some true
    timeChanged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2021Do11886
