import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2003-05-30 선고 2001두5026 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-05-30_2001두5026.md` (sha256 `e4326df1edf00b2d…`).
문장 대장: `docs/pit96/ledger/2001두5026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2001Du5026

namespace I1

/-!
## 쟁점 2001두5026-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s13] 원문: "기준시가에 의하여 산출한 세액이 실지거래가액에 의한 양도차익의 범위를 넘을 수 없다 하여 이 사건 처분에 따른 세액을 제한한 조치는 옳다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: ceiling
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "기준시가에 의하여 산정한 양도소득세 67,275,720원(가산세 11,212,620원 포함)을 부과·고지하는 이 사건 처분을 한 사실" -/
  f1 : w.assessed = .standard
  /-- [s9] 원문: "기준시가에 의하여 산정한 양도소득세 67,275,720원(가산세 11,212,620원 포함)" -/
  f2 : ∃ t, w.standardTax = some t ∧ t + 11212620 = 67275720
  /-- [s9] 원문: "소외 1에게 이를 2억 원에 매도하되 그 대금을 같은 해 5. 25. 일시에 지급받기로 하는 내용으로 매매계약을 체결하고" -/
  f3 : w.saleAgreed = some 200000000
  /-- [s9] 원문: "175,110,000원에 경락받아 취득하였다가" -/
  f4 : w.acqPrice = some 175110000
  /-- [s9] 원문: "원고가 양도소득세 과세표준확정신고시 실지양도가액에 대해 사실과 다른 내용의 거래사실확인서를 첨부하여 신고하였으므로" -/
  f5 : w.final = .actual
  /-- [m1] 원문: "구 소득세법(1999. 8. 31. 법률 제5994호로 개정되기 전의 것) 제96조 제1호" -/
  f6 : w.lawBefore = some 5994
  /-- [m1] 원문: "구 소득세법시행령(1999. 9. 18. 대통령령 제16556호로 개정되기 전의 것) 제166조 제4항 제3호" -/
  f7 : w.decreeBefore = some 16556
  /-- [s9] 원문: "피고는 2000. 1. 11. 원고가 신고한 실지양도가액이 거래증빙 등에 의하여 확인되지 않는다는 이유로" -/
  f8 : w.assessDate = some 20000111

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f1]
  obtain ⟨t, ht, hsum⟩ := hf.f2
  exact Or.inr (Or.inr (Or.inr (Or.inl (Or.inr ⟨t, 200000000, 175110000, ht, Or.inr hf.f3, hf.f4, by omega⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    standardTax := some 56063100
    acqPrice := some 175110000
    final := .actual
    lawBefore := some 5994
    decreeBefore := some 16556
    assessDate := some 20000111
    saleAgreed := some 200000000 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨56063100, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2001Du5026
