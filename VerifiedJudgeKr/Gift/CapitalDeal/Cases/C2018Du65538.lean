import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2020-11-12 선고 2018두65538 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-11-12_2018두65538.md` (sha256 `0db85d395fb6ed5d…`).
문장 대장: `docs/gift38/ledger/2018두65538.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2018Du65538

namespace I1

/-!
## 쟁점 2018두65538-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s25] 원문: "원심이 이 사건 전환이익은 구 상증세법 제42조 제1항 제3호의 증여세 과세대상에 해당한다고 판단하면서"

이 판결이 스스로 세운 법리로 증명함: art42_independent, relation_at_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 상증세법 제42조 제1항 제3호에 근거하여" -/
  f1 : w.basis = some .reorg
  /-- [s21] 원문: "이 사건 전환사채를 코센 주식 5,648,267주(이하 ‘이 사건 주식’이라 한다)로 전환하였는데" -/
  f2 : w.cbConverted = true
  /-- [s21] 원문: "원고는 2013. 2. 13." -/
  f3 : w.giftDate = some 20130213
  /-- [s21] 원문: "전환 당시 이 사건 주식의 가액은 1주당 1,190원이었다" -/
  f4 : w.convMarket = some 1190
  /-- [s21] 원문: "1주당 779원을 전환가액으로 하여" -/
  f5 : w.convPrice = some 779
  /-- [s21] 원문: "코센 주식 5,648,267주" -/
  f6 : w.convShares = some 5648267

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "특수관계가 없었던 코센으로부터 이 사건 전환사채를 취득하였고" -/
  a1 : ¬ w.relatedAtAcquisition
  /-- [s24] 원문: "코센의 특수관계인이 된 이후인 2013. 2. 13. 이 사건 전환사채를 이 사건 주식으로 전환함으로써" -/
  a2 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ConversionTaxed w := by
  exact ⟨hf.f1, hf.f2, ⟨_, hf.f3, by decide, by decide⟩, ha.a1, ⟨_, _, _, hf.f4, hf.f5, hf.f6, by decide⟩, Or.inl ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    cbConverted := true
    giftDate := some 20130213
    convMarket := some 1190
    convPrice := some 779
    convShares := some 5648267
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2018Du65538
