import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1997-12-12 선고 96누18434 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-12_96누18434.md` (sha256 `0d8677e99dfbc09a…`).
문장 대장: `docs/farm69/ledger/96누18434.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C96Nu18434

namespace I1

/-!
## 쟁점 96누18434-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s10] 원문: "이 사건 토지가 도시계획법에 의한 주거지역에 편입된 날은 안산 신도시 2단계 건설사업 실시계획이 건설부장관에 의하여 승인·고시된 1992. 3. 11.이라고 한 원심의 판단은 옳고"

**미증명** (no_facts): ZoneExcluded w(rsta55)에는 양도일이 편입일(1992. 3. 11.)부터 1년이 지난 뒤라는 것과 양도일 현재 농지가 시에 있다는 것이 필요하다. 판결문에는 양도일이 없고(개정시행령 시행 1996. 1. 1. 전에 양도했다는 것뿐), 토지가 시 지역에 있다고 인정한 구절도 없다('안산 신도시' 사업명과 피고 이름에서 미루어 짐작하지 않았다). 편입일과 1년 판본 적용, 단서 불해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "조세감면규제법 제55조 제1항" -/
  f1 : w.basis = .rsta55
  /-- [m1] 원문: "구 조세감면규제법시행령(1994. 12. 31. 대통령령 제14477호로 개정되기 전의 것) 제54조 제1항 제1호" -/
  f2 : w.decreeBefore = some 14477
  /-- [s10] 원문: "이 사건 토지가 도시계획법에 의한 주거지역에 편입된 날은 안산 신도시 2단계 건설사업 실시계획이 건설부장관에 의하여 승인·고시된 1992. 3. 11.이라고 한 원심의 판단은 옳고" -/
  f3 : w.zonedOn = some 19920311
  /-- [s14] 원문: "위 개정시행령이 시행되기 전에 이 사건 토지를 양도한 원고" -/
  f4 : ∃ t, w.transferDate = some t ∧ t < 19960101

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.zonedOn = some 19920311 ∧ DecreeLacks w 14869 ∧ ¬ Relieved w := by
  refine ⟨hf.f3, ⟨14477, hf.f2, by decide⟩, fun h => ?_⟩
  have hb := h.1
  rw [hf.f1] at hb
  cases hb

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .rsta55
    decreeBefore := some 14477
    zonedOn := some 19920311
    transferDate := some 19951231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C96Nu18434
