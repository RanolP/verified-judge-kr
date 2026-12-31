import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2005-07-28 선고 2003두9312 (토지수용이의재결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2005-07-28_2003두9312.md` (sha256 `0d11a0ebd88a036f…`).
문장 대장: `docs/plan48/ledger/2003두9312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2003Du9312

namespace I1

/-!
## 쟁점 2003두9312-1 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s8] 원문: "위 신청 역시 위 도시계획사업의 사업시행기간 내에 적법하게 행하여졌으며"

**미증명** (no_facts): 시행기간의 끝 날과 재결신청일이 판결문에 없다. "사업시행기간 내에 적법하게 행하여졌으며"(s8)는 다툰 결론이라 appliedInPeriod로 받지 않았다. 공사 준공으로 사업이 끝나는지에 관한 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 도시계획법" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두9312-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s14] 원문: "위 사업시행허가나 변경허가의 효력이 상실되었다고 볼 수 없다"

**미증명** (rule_gap): 순환: 변경허가가 새 허가로서의 요건을 갖췄는지(reapprovalMeets), 그 흠이 중대·명백한지가 다툰 점이라 전제로 받지 않았다. 기간의 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 도시계획법" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003두9312-3 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s17] 원문: "이 사건 사용재결 및 이의재결의 필요성이 없으므로 위법하다는 원고들의 주장을 배척하였다"

**미증명** (rule_gap): 순환: 필요성이 바로 다툰 점이라 needed를 전제로 받지 않았고, 필요성을 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 도시계획법" -/
  f1 : w.law = some .old
  /-- [s27] 원문: "이 사건 토지 지하 부분에 대하여 사용재결을 하고" -/
  f2 : w.target = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    target := some .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003두9312-4 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하지 않다
[s22] 원문: "서울특별시장이 권한의 위임 없이 도시계획사업의 시행허가를 변경하거나 실시계획을 변경인가하고 이를 고시하였다는 원고들의 주장을 배척하였다"

이 판결이 스스로 세운 법리로 증명함: delegated_to_governor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 도시계획법" -/
  f1 : w.law = some .old
  /-- [s14] 원문: "서울특별시장이 오랜 기간에 걸쳐 사업시행기간을 연장 변경하는 과정에서" -/
  f2 : w.approverOffice = some .governor
  /-- [s22] 원문: "이 사건에서와 같이 행정청이 아닌 자에 대한 도시계획사업시행허가의 변경이나 실시계획 변경인가에 대한" -/
  f3 : w.implementerOffice = some .nonAgency
  /-- [m2] 원문: "구 도시계획법(1993. 3. 6. 법률 제4541호로 개정되기 전의 것)" -/
  f4 : w.lawBefore = some 4541

theorem holding (w : World) (hf : Findings w) : ApproverCompetent w := by
  exact ⟨hf.f1, ⟨4541, hf.f4, by decide, by decide⟩, hf.f2, Or.inr hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    lawBefore := some 4541
    approverOffice := some .governor
    implementerOffice := some .nonAgency }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Admin.UrbanPlan.Cases.C2003Du9312
