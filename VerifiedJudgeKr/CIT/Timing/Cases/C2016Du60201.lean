import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-09-21 선고 2016두60201 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-21_2016두60201.md` (sha256 `b042782eb5712adf…`).
문장 대장: `docs/cit40/ledger/2016두60201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2016Du60201

namespace I1

/-!
## 쟁점 2016두60201-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s34] 원문: "법리를 오해함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 2009 사업연도의 기간(개시일)이 판결문에 없어 시행령 제69조③이 적용되지 않는 사업연도임을 보일 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2013. 5. 8. 이를 거부하였다" -/
  f1 : w.disp = true
  /-- [s14] 원문: "원고는 이 사건 아파트 등의 작업진행률과 분양률을 기준으로" -/
  f2 : w.item = .progress
  /-- [s16] 원문: "2011 사업연도에 약 17%, 2012 사업연도에 약 6%, 2013 사업연도에 약 11%가 해제되었다" -/
  f3 : ∃ d, w.cancelled = some d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "분양계약은 수분양자들의 잔금 미지급 등으로 인하여" -/
  a1 : w.unrealized

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .progress
    cancelled := some 20120101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2016Du60201
