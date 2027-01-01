import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1979-06-26 선고 79누73 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-06-26_79누73.md` (sha256 `e8b8294e10cad51d…`).
문장 대장: `docs/metro13/ledger/79누73.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C79Nu73

namespace I1

/-!
## 쟁점 79누73-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s16] 원문: "이는 정당한 법령의 해석과 적법한 사실인정에 따른 옳은 판단이라 할 것이고"

이 판결이 스스로 세운 법리로 증명함: resale_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 지방세법 제138조 제1항 3호 소정의 등록세 중과세 대상" -/
  f1 : w.basis = .metroCorp
  /-- [s15] 원문: "위 지방세법 제138조 제1항 3호 소정의 등록세 중과세 대상" -/
  f2 : w.tax = .registration
  /-- [s13] 원문: "같은 법 시행령(1976.12.31 령 제8339호 제102조 제2항" -/
  f3 : w.decreeAsOf = some 8339
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f4 : w.eventKind = .establishment
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f5 : w.eventDate = some 19750331
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f6 : w.eventPlace = some .seoul
  /-- [s14] 원문: "1977.6.30 이를 준공하는 동시에 원고 명의로 위 토지에 대한 소유권취득등기를 경료한 후" -/
  f7 : w.regDate = some 19770630
  /-- [s14] 원문: "이 사건 토지상에 아파트를 건설하여 실수요자인 입주자에게 분양할 목적으로 위 토지를 1976.8.17 매수하여" -/
  f8 : w.usePurpose = some .buildAndSell

theorem holding (w : World) (hf : Findings w) : Removed w := by
  exact Or.inr (Or.inl ⟨⟨hf.f1, hf.f2⟩, Or.inl ⟨8339, hf.f3, by decide⟩, hf.f8⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 8339
    eventDate := some 19750331
    eventPlace := some .seoul
    regDate := some 19770630
    usePurpose := some .buildAndSell }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C79Nu73
