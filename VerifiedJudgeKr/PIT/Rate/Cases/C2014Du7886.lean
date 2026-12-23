import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2016-07-14 선고 2014두7886 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-07-14_2014두7886.md` (sha256 `994184f13c91d6b5…`).
문장 대장: `docs/pit104/ledger/2014두7886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2014Du7886

namespace I1

/-!
## 쟁점 2014두7886-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "법리를 오해한 나머지 필요한 심리를 다하지 아니하여 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 쟁점토지가 통상적인 제한을 넘어 특별히 사용이 제한되었다고 '볼 여지가 있다'고만 하고, 실제 이용현황과 그 변경 경위를 심리해 특별한 사용 제한이 있었는지 판단하라며 파기환송하였다(s21~s23). 처분의 적법 여부(비사업용 토지 해당, 제외사유 해당)를 스스로 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "비사업용 토지에 해당한다는 이유로 중과세율 60%를 적용하여 양도소득세를 부과하는 이 사건 처분" -/
  f1 : w.applied = .nonBusinessLand
  /-- [s17] 원문: "원고는 2008. 5. 2. 소외 회사에 이 사건 각 토지를 양도" -/
  f2 : w.transferDate = some 20080502
  /-- [s17] 원문: "이 사건 각 토지를 양도" -/
  f3 : w.asset = .realEstate
  /-- [s13] 원문: "원고는 1983. 12. 20. 시흥시 (주소 1 생략) 대 519㎡ 등 14필지의 이 사건 각 토지를 상속받았다" -/
  f4 : w.acqDate = some 19831220

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Since w 20060101 ∧ w.asset = .realEstate := by
  refine ⟨?_, hf.f3⟩
  simp [Since, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .nonBusinessLand
    transferDate := some 20080502
    asset := .realEstate
    acqDate := some 19831220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2014Du7886
