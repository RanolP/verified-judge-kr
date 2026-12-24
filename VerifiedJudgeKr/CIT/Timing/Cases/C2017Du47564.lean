import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2019-09-09 선고 2017두47564 (부가가치세및법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-09-09_2017두47564.md` (sha256 `28b41d296f828626…`).
문장 대장: `docs/cit40/ledger/2017두47564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du47564

namespace I2

/-!
## 쟁점 2017두47564-2 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): "2009 사업연도"의 개시일·종료일이 판결문에 없다. 기준일(용역 완료일)까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "판매대행 용역" -/
  f1 : w.item = Item.service
  /-- [s26] 원문: "2009. 8. 24. 변경 전 매매계약이 체결됨으로써 완료" -/
  f2 : w.completed = some 20090824
  /-- [s19] 원문: "2009 사업연도 법인세 178,684,000원(가산세 포함)도 경정·고지" -/
  f3 : w.disp = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ref w 20090824 := by
  exact Ref.service _ hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.service
    completed := some 20090824
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2017Du47564
