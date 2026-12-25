import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-08-27 선고 90누9247 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-08-27_90누9247.md` (sha256 `6dbc949be581c54a…`).
문장 대장: `docs/vat26/ledger/90누9247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C90Nu9247

namespace I1

/-!
## 쟁점 90누9247-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s8] 원문: "여기에 법리오해나 이유모순의 위법은 없다"

**미증명** (rule_gap): 무상사용권 취득이 기부채납의 대가인지가 곧 다툼인데, 기부와 무상사용을 맞바꾸기로 한 협약·계약·허가조건이나 사용료 면제액 같은 더 낮은 인정사실이 없다. 있는 것은 '대가'라는 판단뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "준공과 동시에 시설물일체를 시에 귀속케 한 후" -/
  f1 : w.activity = .facilityDonation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReturnBenefit w → ¬ GratisToStateExempt w := by
  intro h hg
  exact hg.2.2.1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .facilityDonation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 90누9247-3 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s13] 원문: "소정의 면세용역이라는 법리를 간과한 판단"

**미증명** (no_facts): 삭도시설 설계용역이 면세 인적용역이라는 결론만 있다. 빠진 사실: 설계용역을 공급한 자가 개인인지 법인인지, 기술사 등 자격과 물적시설·고용 여부(시행령 제35조 제1호·제2호).
-/

end I3

end VJK.VAT.Exempt.Cases.C90Nu9247
