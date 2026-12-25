import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2010-01-14 선고 2007두23200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두23200.md` (sha256 `25f35cb78929877f…`).
원심: 서울고등법원 2007-10-17 선고 2007누9848, precedent-kr `세무/하급심/서울고등법원_2007-10-17_2007누9848.md` (sha256 `3bf4706fc27a6162…`).
문장 대장: `docs/inh60/ledger/2007두23200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2007Du23200

namespace I1

/-!
## 쟁점 2007두23200-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 하급심(a12-a21)으로 증여일, 신고일, 과세관청이 쓴 유사 아파트의 매매일·가액은 채웠다. 남는 것은 그 아파트가 유사 재산이라는 판단(similar, 2017. 3. 10. 전이라 판단 전제)과 거래가액이 객관적 교환가치를 반영한다는 판단(sound)이다. a50은 일반 전제와 처분이 적법하다는 결론을 함께 말할 뿐이어서 받지 않는다. 시행령 조항의 효력은 규칙이 다루는 요건이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f2 : w.cause = .gift
  /-- [s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f3 : w.method = .market
  /-- [s12] 원문: "이 사건 시행령조항에 따라 증여재산의 가액을 평가하여 한 피고의 이 사건 증여세 부과처분" -/
  f4 : ∃ e, e ∈ w.used ∧ e.own = false
  /-- [원심 서울고등법원 2007-10-17 선고 2007누9848 · a17] 원문: "증여일자인 2005. 5. 3."
  상급심에서 파기·배척되지 않음: 부과처분의 경위(증거로 인정한 사실). 상고이유는 시행령 조항의 효력과 가산세만 다투었다(s8, s13). -/
  f5 : w.baseDate = 20050503
  /-- [원심 서울고등법원 2007-10-17 선고 2007누9848 · a15] 원문: "원고는 2005. 8. 2. 이 사건 아파트에 관한 증여세를 신고하면서"
  상급심에서 파기·배척되지 않음: 부과처분의 경위(증거로 인정한 사실). 상고이유는 시행령 조항의 효력과 가산세만 다투었다(s8, s13). -/
  f6 : w.filedOn = some 20050802
  /-- [원심 서울고등법원 2007-10-17 선고 2007누9848 · a17] 원문: "103호 아파트는 1층이나 이 사건 아파트는 3층임)가 2005. 3. 10. 800,000,000원에 거래된 사실을 밝혀내고"
  상급심에서 파기·배척되지 않음: 부과처분의 경위(증거로 인정한 사실). 상고이유는 시행령 조항의 효력과 가산세만 다투었다(s8, s13). -/
  f7 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = false ∧ e.date = some 20050310 ∧ e.amount = 800000000 ∧ w.asset = .apartment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.method = .market ∧ ¬ DeemedMarket w ∧ ∃ e, e ∈ w.used ∧ KindOk w e ∧ DatesIn w e (InPeriod w) ∧ FiledOk w 20050310 := by
  obtain ⟨e, he, hk, _, hd, _, hapt⟩ := hf.f7
  have hl : ¬ DeemedMarket w := fun h => by rw [h.2] at hapt; cases hapt
  refine ⟨hf.f3, hl, e, he, by simp [KindOk, hk], ⟨⟨20050310, hd, inPeriod_of hf.f2 hf.f5 rfl⟩, fun h => by rw [hk] at h; cases h⟩, Or.inl (by rw [hf.f5]; decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20050503
    filedOn := some 20050802
    asset := .apartment
    method := .market
    used := [{ kind := .sale, amount := 800000000, date := some 20050310, own := false }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩, rfl, rfl,
    ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2007Du23200
