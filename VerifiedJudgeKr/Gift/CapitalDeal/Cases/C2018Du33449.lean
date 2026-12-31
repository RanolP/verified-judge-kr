import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-07-25 선고 2018두33449 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-25_2018두33449.md` (sha256 `62b42dbfa1f27c64…`).
문장 대장: `docs/gift38/ledger/2018두33449.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2018Du33449

namespace I1

/-!
## 쟁점 2018두33449-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s23] 원문: "인수인에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법"

이 판결이 스스로 세운 법리로 증명함: underwriter_purpose
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 상증세법 제40조 제1항 제2호 (나)목이 적용됨" -/
  f1 : w.basis = some .convertible
  /-- [s22] 원문: "구 상증세법 제40조 제1항 제2호 (나)목이 적용됨" -/
  f2 : w.cbItemNa = true
  /-- [s16] 원문: "이 사건 사모투자전문회사로부터 이 사건 신주인수권증권을 매수한" -/
  f3 : w.acquiredFromIssuer = some false
  /-- [s18] 원문: "웰크론한텍의 웰크론강원 경영권 인수에 참여하여 투자수익을 얻을 목적으로 이 사건 신주인수권부사채를 취득하였고" -/
  f4 : w.sellerPurpose = some .investment

theorem holding (w : World) (hf : Findings w) : w.exceptional ∨ ¬ Lawful w := by
  by_cases he : w.exceptional
  · exact Or.inl he
  · exact Or.inr fun h => not_underwriterRoute_of_investor hf.f3 ⟨hf.f4, he⟩ (h.route hf.f1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false
    sellerPurpose := some .investment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두33449-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s40] 원문: "구 상증세법 제42조 제1항 제3호에 따라 과세할 수도 없다"

**미증명** (no_facts): 제42조 제3항의 적용 제외는 특수관계가 없는 자 사이의 거래에만 미친다. 원고와 신주인수권을 판 금융회사 사이에 특수관계가 없다고 말하는 구절이 판결문에 없다. 함께 다투어진 제2조 제4항 우회거래도 평가 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "구 상증세법 제42조 제1항 제3호에 따라 과세할 수도 없다" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "거래의 관행상 정당한 사유가 있으므로" -/
  a1 : w.justCause

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    justCause := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2018Du33449
