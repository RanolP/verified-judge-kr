import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1982-11-23 선고 81누393 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-11-23_81누393.md` (sha256 `db101cf0e36d4c2f…`).
문장 대장: `docs/pit96/ledger/81누393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C81Nu393

namespace I3

/-!
## 쟁점 81누393-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s24] 원문: "피고가 상속 당시의 이 사건 부동산의 시가표준액을 취득가액으로 삼은 것은 잘못이라고 판단한 원심의 조치는 옳고"

**미증명** (rule_gap): 쟁점은 상속으로 취득한 부동산의 '취득에 소요된 실지거래가액'(구 시행령 제94조 제1항 제1호·제86조 제1항 제3호의 취득 당시 정상가액)을 상속 당시 시가표준액으로 볼 수 있는지다. 법원은 상속 2개월 뒤의 매매대금이 곧 상속 당시의 정상시가이고 시가표준액을 정상시가로 볼 것이 아니라고 했다. 규칙에는 상속·증여로 취득한 자산의 취득가액(정상가액)이 없다(rules_notes '규칙에 없는 것'). 피고는 시가표준액 9,065,277원을 '실지거래가액으로 보아' 과세했으므로 처분의 기준을 w.assessed의 standard·mixed·actual 가운데 하나로 옮길 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "소외 망 이상목이 1979.1.25 사망함으로써 원고들은 이 사건 과세대상인 서울 강서구 화곡동 소재 대지의 공유지분을 공동상속하였고" -/
  f1 : w.acqDate = some 19790125
  /-- [s18] 원문: "1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도하였는바" -/
  f2 : ∃ d, w.transferDate = some d ∧ 19790324 ≤ d
  /-- [s18] 원문: "1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도하였는바" -/
  f3 : w.transferPrice = some 11258000
  /-- [s14] 원문: "피고는 당초 1980.2.14에 원고들 3인을 연대납세의무자로 하여 양도소득세금 1,482,953원 및 방위세 금 148,295원을 부과하는 처분을 하였다가" -/
  f4 : w.assessDate = some 19800214
  /-- [s18] 원문: "서울 강서구 화곡동 소재 대지의 공유지분" -/
  f5 : w.asset = .realty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19790125
    transferDate := some 19790324
    transferPrice := some 11258000
    assessDate := some 19800214 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19790324, rfl, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C81Nu393
