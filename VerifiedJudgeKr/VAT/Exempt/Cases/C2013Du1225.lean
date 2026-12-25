import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2013-06-13 선고 2013두1225 (법인세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-13_2013두1225.md` (sha256 `6c94b01fe9a340b4…`).
문장 대장: `docs/vat26/ledger/2013두1225.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2013Du1225

namespace I1

/-!
## 쟁점 2013두1225-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "원심의 이러한 판단에 부가가치세 면세대상인 주택임대용역의 범위"

**미증명** (rule_gap): '상시주거용'인지는 최종 소비자의 실제 용도로 판단한다는 법리는 있으나, 투숙기간·서비스 사실에서 상시주거용이 아니라고 끌어내는 기준이 조문에도 법리에도 없다. 그 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "7일 이하의 일회성 투숙객의 비율이 가장 높고 나머지 투숙객들도 그 사용기간이 대부분 1년 미만이고" -/
  f1 : w.mostlyShortStay = true
  /-- [s11] 원문: "장·단기 투숙객 모두에게 투숙에 필요한 침구와 가구 및 세탁, 청소 등 각종 생활편의서비스를 제공하고 있고" -/
  f2 : w.lodgingServices = true
  /-- [s11] 원문: "투숙객들에게 임대한 이 사건 부동산" -/
  f3 : w.activity = .residenceSublet

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mostlyShortStay := true
    lodgingServices := true
    activity := .residenceSublet }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2013Du1225
