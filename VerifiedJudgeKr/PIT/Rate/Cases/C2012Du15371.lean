import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2014-10-30 선고 2012두15371 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-10-30_2012두15371.md` (sha256 `7ccb0f4130a36410…`).
제1심: 서울행정법원 2011-09-28 선고 2010구단27748, precedent-kr `세무/하급심/서울행정법원_2011-09-28_2010구단27748.md` (sha256 `06ac46157a292021…`).
문장 대장: `docs/pit104/ledger/2012두15371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2012Du15371

namespace I1

/-!
## 쟁점 2012두15371-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s8] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 양도일(2007. 10. 18.)과 처분이 적용한 세율 구분은 제1심에서 채웠다. 제104조의3 제1항 각 호 해당과 기간기준(itemPeriod)은 원고의 임야·공원 주장을 배척한 판단과 "비사업용 토지에 해당한다"는 결론 구절(s7, b30)뿐이어서, 받으면 결론을 되풀이하게 되므로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지의 양도에 대하여는" -/
  f1 : w.asset = .realEstate
  /-- [제1심 서울행정법원 2011-09-28 선고 2010구단27748 · b9] 원문: "2007. 10. 18. 임의경매로 매각되었고"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.transferDate = some 20071018
  /-- [제1심 서울행정법원 2011-09-28 선고 2010구단27748 · b10] 원문: "60%의 중과세율을 적용하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f3 : w.applied = .nonBusinessLand

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "‘토지를 취득한 후 법령에 따라 사용이 금지 또는 제한된 토지’에 해당한다고 볼 수 없다고 판단하였다" -/
  a1 : ¬ w.useRestricted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate
    transferDate := some 20071018
    applied := .nonBusinessLand }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두15371-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "구 소득세법 제104조 제1항 후문의 법리를 오해하고 필요한 심리를 다하지 아니하여 판단을 그르친 것이다"

**미증명** (court_undetermined): 대법원은 한 필지가 사업용 부분과 비사업용 부분으로 나뉘면 각각을 하나의 자산으로 보아 다른 세율을 적용해야 한다는 법리만 밝히고, 배수로·등산로 부분이 재산세 비과세 토지인지는 원심이 심리하도록 환송하였다(s17). 그 부분에 대한 세율 적용의 당부는 정해지지 않았다. 필지의 일부를 별개 자산으로 나누는 어휘와 규칙도 없다(rules_notes '옮기지 않은 것').
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지의 양도에 대하여는" -/
  f1 : w.asset = .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C2012Du15371
