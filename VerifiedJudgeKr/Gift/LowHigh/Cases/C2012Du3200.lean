import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2012-06-14 선고 2012두3200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-14_2012두3200.md` (sha256 `49c95af5893b636c…`).
문장 대장: `docs/gift35/ledger/2012두3200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2012Du3200

namespace I1

/-!
## 쟁점 2012두3200-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "‘시가’에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 보충적 평가액이 제35조 제2항의 시가에 해당할 수 있다는 법리만 판단하고 파기환송했다. 이 사건 주식의 시가를 산정하기 어려웠는지(hardToValue), 거래의 관행상 정당한 사유가 없었는지(noJustification)를 말하는 구절이 없어 과세요건을 갖췄는지 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2006. 12. 30. 법률 제8139호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2006. 12. 30. 법률 제8139호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 8139
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2007. 2. 28. 대통령령 제19899호로 개정되기 전의 것) 제26조 제6항" -/
  f3 : w.decreeBefore = some 19899
  /-- [s11] 원문: "비상장주식인 이 사건 주식을 1주당 750,000원에 양도한 사실" -/
  f4 : w.direction = .highSale ∧ w.price = 750000 ∧ w.listedShare = false
  /-- [s11] 원문: "상증세법 제63조 제1항 제1호 (다)목에 따라 평가한 이 사건 주식 1주당 가액 14,676원" -/
  f5 : w.supplementary = some 14676

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고들이 특수관계가 없는 주식회사 폴리비전" -/
  a1 : ¬ Related w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.hardToValue → UnrelatedGap w := by
  intro h
  refine ⟨14676, .supplementary 14676 hf.f5 h, ?_, ?_⟩ <;> simp [Diff, hf.f4.1, hf.f4.2.1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8139
    decreeBefore := some 19899
    direction := .highSale
    price := 750000
    supplementary := some 14676 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, rfl⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Related]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2012Du3200
