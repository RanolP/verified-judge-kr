import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2015-10-29 선고 2010두1804 (수정신고서및과오납부세액환부청구반려처분취소등)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2010두1804.md` (sha256 `c3648c739d9df816…`).
문장 대장: `docs/acq7/ledger/2010두1804.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2010Du1804

namespace I1

/-!
## 쟁점 2010두1804-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s15] 원문: "산정 방법에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: third_party_land_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합원으로부터 신탁받은 토지와 제3자로부터 추가로 매입한" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "위 각 토지는 일단의 토지를 구성한 후 재건축사업이 추진되었고, 이후 아파트 및 상가 부분, 도로 및 학교용지 등으로 구획정리가 되었을 뿐만 아니라 아파트 및 상가의 대지 전체가 1필지의 토지로 환지된 점" -/
  f2 : w.singleSite = some true
  /-- [s7] 원문: "제3자로부터 추가로 매입한 24,187.8㎡의 토지" -/
  f3 : w.thirdPartyArea = some 2418780
  /-- [s7] 원문: "그중 일반분양분에 해당하는 대지면적은 30,773.68㎡인 사실" -/
  f4 : w.nonMemberArea = some 3077368

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → PurchasedAllNonMember w := by
  intro hs
  exact ⟨hf.f2, hs, 2418780, 3077368, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    singleSite := some true
    thirdPartyArea := some 2418780
    nonMemberArea := some 3077368 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2010Du1804
