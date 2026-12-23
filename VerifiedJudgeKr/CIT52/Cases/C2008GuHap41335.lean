import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2009-03-11 선고 2008구합41335 (법인세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2009-03-11_2008구합41335.md` (sha256 `819424c86e89e642…`).
문장 대장: `docs/cit52/ledger/2008구합41335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008GuHap41335

namespace I1

/-!
## 쟁점 2008구합41335-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s62] 원문: "특수관계자 간의 자산 저가양도에 해당하는 것으로 보아 이루어진 이 사건 처분은 적법하다"

**미증명** (no_facts): 경제적 합리성이 없다는 판단을 말하는 구절이 없다(법원은 시가만 다투었다). 특수관계는 '법인세법상 특수관계자인'이라는 구절을 판단 전제로 받았고, 저가양도 유형 해당까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s23] 원문: "구 법인세법 시행령(2003. 12. 30. 대통령령 제18174호로 개정되기 전의 것, 이하 같다)" -/
  f2 : w.decreeBefore = some 18174
  /-- [s17] 원문: "2003 사업연도(2003. 1. 1. ~ 2003. 12. 31.)" -/
  f3 : w.fyStart = 20030101
  /-- [s10] 원문: "원고는 2003. 12. 2." -/
  f4 : w.actDate = 20031202
  /-- [s12] 원문: "매도하는 내용의 매매계약을 체결하였는데" -/
  f5 : w.form = .transfer
  /-- [s14] 원문: "이 사건 토지의 경우 1㎡당 3,425,000원" -/
  f6 : w.price = 3425000
  /-- [s35] 원문: "이 사건 토지의 2003. 1. 1. 기준 개별공시지가는 1㎡당 4,270,000원이다" -/
  f7 : w.supplementary = some 4270000
  /-- [s11] 원문: "대 2,205.5㎡(이하 ‘이 사건 토지’라 한다)" -/
  f8 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "법인세법상 특수관계자인" -/
  a1 : Related w
  /-- [s61] 원문: "이 사건 토지의 시가로 볼 수 있는 감정평가법인의 감정가액이 존재하지 않는 것" -/
  a2 : w.appraisals = []
  /-- [s61] 원문: "이 사건 토지의 2003. 1. 1. 기준 개별공시지가를 이 사건 토지의 시가로 인정" -/
  a3 : ∀ v, w.supplementary = some v → Market w v

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp only [TypeMet, hf.f5]
  refine ⟨4270000, ha.a3 4270000 hf.f7, by simp [hf.f6], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 18174
    fyStart := 20030101
    actDate := 20031202
    form := .transfer
    price := 3425000
    supplementary := some 4270000
    supplementaryLawful := True
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, rfl, ?_⟩⟩
  intro v hv
  exact .supplementary v (by intro c hc; simp [ComparableOk, model, World.base] at hc) (Or.inl rfl) hv trivial

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2008GuHap41335
