import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2015-12-23 선고 2012두16299 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2012두16299.md` (sha256 `b20d369738e82d95…`).
문장 대장: `docs/cit40/ledger/2012두16299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2012Du16299

namespace I1

/-!
## 쟁점 2012두16299-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s18] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 배당 수입시기는 시행령상 처분결의일이지만, 다툼은 정관상 지급 유보가 이를 배제하는지다. 규칙에 그 개념이 없어 다툼을 쓰지 않고 결론이 나오며, 법원의 "법률상 제한이 없어 확정"을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2001. 4. 1.부터 2002. 3. 31.까지인 원고의 2002 사업연도" -/
  f1 : w.yStart = some 20010401
  /-- [s8] 원문: "2001. 4. 1.부터 2002. 3. 31.까지인 원고의 2002 사업연도" -/
  f2 : w.yEnd = some 20020331
  /-- [s8] 원문: "원고의 2002 사업연도 중 한빛프라임유동화전문 유한회사가 원고에게 잉여금처분을 결의한 배당금" -/
  f3 : ∃ d, w.resolved = some d ∧ 20010401 ≤ d ∧ d ≤ 20020331
  /-- [s8] 원문: "잉여금처분을 결의한 배당금" -/
  f4 : w.item = Item.dividend
  /-- [s8] 원문: "원고의 2002 사업연도 익금에 산입되어야 한다고 보아" -/
  f5 : w.disp = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, Ref w d ∧ 20010401 ≤ d ∧ d ≤ 20020331 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f3
  exact ⟨d, Ref.dividend d hf.f4 hd ⟨_, hf.f1, by decide⟩, h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20010401
    yEnd := some 20020331
    item := .dividend
    disp := true
    resolved := some 20010501 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2012Du16299
