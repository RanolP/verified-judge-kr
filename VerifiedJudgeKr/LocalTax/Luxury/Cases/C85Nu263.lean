import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1985-08-20 선고 85누263 (지방세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-08-20_85누263.md` (sha256 `1ecc0bd6d7b49a9c…`).
원심: 광주고등법원 1985-03-05 선고 84구95, precedent-kr `세무/하급심/광주고등법원_1985-03-05_84구95.md` (sha256 `e4ceecf9d4a2662e…`).
문장 대장: `docs/lux13/ledger/85누263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu263

namespace I1

/-!
## 쟁점 85누263-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "위 인정사실을 전제로 판단 역시 위 설시한 법리에 따른 것으로서 정당하고 거기에 아무런 위법도 없다"

**미증명** (no_facts): 원심에서 납기개시일(1983. 5. 16.), 그날 휴업 중이었던 사실, 고급오락장용 건축물로 중과한 처분을 가져왔다. 종류(무도유흥음식점)·부속토지 요건은 채워지나, 휴업 중이므로 '영업장으로서의 실체를 구비'했다는 판단(inSubstance)이 더 필요한데 대법원·원심 어느 쪽에도 그것만 따로 말한 구절이 없다(s8은 일반 법리, 원심 a10의 '일반건축물로 전환되는 것이 아니'라는 것은 결론이다). 그 판단을 가정한 Heavy w까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 재산세 납기개시일 현재" -/
  f1 : w.tax = .property
  /-- [s9] 원문: "위 휴업기간을 제외한 기간에는 캬바레 영업장소로 사용되어 온 사실" -/
  f2 : w.venue = .danceBar
  /-- [s9] 원문: "지상건물 연면적 3,546.81 평방미터 중 지하 1층 건평 851.11평방미터" -/
  f3 : w.object = .building
  /-- [s9] 원문: "지하 1층 건평 851.11평방미터는 무도유흥 전문음식점 영업장소인" -/
  f4 : w.venueArea = some (.m2 8511100)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.ruleBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawBefore = none
  /-- [원심 광주고등법원 1985-03-05 선고 84구95 · a10] 원문: "이 사건 재산세 납기개시일인 1983. 5. 16. 현재 위와같이 휴업신고를 한 채 영업을 하지 아니하고 있는 사실"
  상급심에서 파기·배척되지 않음: 휴업 기간과 납기개시일의 현황에 관한 원심 인정사실. 대법원이 "위 인정은 정당"하다고 함(s9) -/
  f8 : w.date = some 19830516
  /-- [원심 광주고등법원 1985-03-05 선고 84구95 · a9] 원문: "카바레로 사용되는 지하1층 851.11평방미터는 고급오락장용 건축물로 보아 중과세율을 적용하고"
  상급심에서 파기·배척되지 않음: 처분의 내용으로 당사자 사이에 다툼 없는 사실(a9) -/
  f9 : w.ground = .entertainment
  /-- [원심 광주고등법원 1985-03-05 선고 84구95 · a10] 원문: "이 사건 재산세 납기개시일인 1983. 5. 16. 현재 위와같이 휴업신고를 한 채 영업을 하지 아니하고 있는 사실"
  상급심에서 파기·배척되지 않음: 원심 인정사실. 대법원이 "위 인정은 정당"하다고 함(s9) -/
  f10 : w.operating = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.inSubstance → Heavy w := by
  intro h
  unfold Heavy
  rw [hf.f9]
  refine ⟨Or.inr (Or.inl (.danceOld ⟨?_, ?_⟩ (Or.inl hf.f2))), Or.inr (Or.inr h), Or.inl (by rw [hf.f3]; decide), Or.inr (Or.inl (by rw [hf.f3]; decide))⟩
  · simp [DecreeV, inForce, hf.f5, hf.f8]
  · simp [RuleV, inForce, hf.f6, hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .property
    venue := .danceBar
    venueArea := some (.m2 8511100)
    date := some 19830516
    ground := .entertainment
    operating := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu263
