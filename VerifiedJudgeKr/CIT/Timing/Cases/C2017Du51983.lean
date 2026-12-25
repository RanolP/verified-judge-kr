import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2022-01-27 선고 2017두51983 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두51983.md` (sha256 `d2beebf3695c0703…`).
문장 대장: `docs/cit40/ledger/2017두51983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du51983

namespace I1

/-!
## 쟁점 2017두51983-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 지급기간 1년 초과 임대료(후불임대료)를 경과 기간 비율로 안분하는 시행령 제71조① 단서 규칙이 없다. 사업연도 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 임차인들이 인천국제공항 국제업무지역 내 원고 소유의 토지" -/
  f1 : w.item = Item.lease
  /-- [s15] 원문: "법인세 익금에 가산하여 이 사건 처분을 하였다" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lease
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I7

/-!
## 쟁점 2017두51983-7 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 토지 가치를 높인 조성비를 선수임대료로 보아 사용기간에 안분하는 규칙이 없다. 사업연도 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s58] 원문: "토지사용료를 지급하며" -/
  f1 : w.item = Item.lease
  /-- [s61] 원문: "법인세 익금에 가산하여 이 사건 처분을 하였다" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lease
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.CIT.Timing.Cases.C2017Du51983
