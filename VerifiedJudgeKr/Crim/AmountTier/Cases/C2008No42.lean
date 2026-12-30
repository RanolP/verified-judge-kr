import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대전고등법원 2008-08-08 선고 2008노42 (특정범죄가중처벌등에관한법률위반(뇌물)(일부인정된죄명:뇌물수수)·건설산업기본법위반·근로기준법위반)

원문: precedent-kr `형사/하급심/대전고등법원_2008-08-08_2008노42.md` (sha256 `b43e60bab2da8c8e…`).
문장 대장: `docs/agg3/ledger/2008노42.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2008No42

namespace I1

/-!
## 쟁점 2008노42-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s99] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(뇌물)죄를 적용할 수 없고"

**미증명** (no_facts): 순환: 4억 원 차용에 따른 금융이익의 가액을 산정할 수 있는지를 검사가 다투었고(연 9% 이자 상당액) 그 점이 결론을 갈랐으므로 unascertainable을 전제로 받지 않는다. 그 판단을 조건으로 둔 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s99] 원문: "특정범죄 가중처벌 등에 관한 법률 위반(뇌물)죄" -/
  f1 : w.law = .bribe
  /-- [s204] 원문: "형법 제129조 제1항(뇌물수수의 점)" -/
  f2 : w.base = some .bribery
  /-- [s57] 원문: "2006. 4. 5. 및 2006. 7. 3. 코오롱건설로부터 수수한" -/
  f3 : w.endedOn = some 20060703
  /-- [s57] 원문: "2006. 4. 5. 및 2006. 7. 3. 코오롱건설로부터 수수한" -/
  f4 : w.startedOn = some 20060405
  /-- [s57] 원문: "2006. 4. 5. 및 2006. 7. 3. 코오롱건설로부터 수수한" -/
  f5 : w.multi = some true
  /-- [s57] 원문: "코오롱건설로부터 수수한" -/
  f6 : w.giversDiffer = some false
  /-- [s5] 원문: "2008. 1. 4. 선고" -/
  f7 : w.lowerOn = some 20080104

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.exhaustive = false → w.unascertainable → Excluded w := by
  intro he h
  exact ⟨fun _ => Or.inr (Or.inl ⟨20060703, hf.f3, by decide⟩), Or.inr (Or.inr (Or.inl ⟨he, h⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    endedOn := some 20060703
    startedOn := some 20060405
    multi := some true
    giversDiffer := some false
    lowerOn := some 20080104 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008노42-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s202] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제3호"

**미증명** (vocab_gap): 받은 용역대금 2억 2,000만 원에서 정당한 용역가액 172,590,000원을 뺀 차액이 뇌물이라는 것이 다툰 점의 판단이다. Gain에는 대가를 과다하게 정해 준 뇌물의 가액을 차액으로 계산하는 꼴이 없고(repaid는 빼지 않는다), 차액 47,410,000원을 바로 사실로 적으면 순환이다. 그 액수를 조건으로 둔 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s202] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제3호" -/
  f1 : w.law = .bribe
  /-- [s203] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s187] 원문: "같은 달 31.경 제이컴 명의의 은행계좌로 용역대금 2억 2,000만 원을 송금받아" -/
  f3 : w.multi = some false
  /-- [s187] 원문: "같은 달 31.경 제이컴 명의의 은행계좌로 용역대금 2억 2,000만 원을 송금받아" -/
  f4 : w.endedNotBefore = some 20061001
  /-- [s5] 원문: "2008. 1. 4. 선고" -/
  f5 : w.lowerOn = some 20080104
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s133] 원문: "도시정비법 제69조 소정의 설계자 선정에 관한 업무의 지원과 관련하여 이루어졌다고 할 것이다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : AmountIs w 47410000 → Aggravated w 3 := by
  intro h
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], fun _ _ _ => ?_, 47410000, ⟨3, 30000000, 1, 5⟩, h, ?_, rfl⟩
  · exact Or.inr (Or.inr (Or.inl ⟨20061001, hf.f4, by decide⟩))
  · have he : w.endedOn = none := hf.f6
    simp only [Applies, hf.f1, hf.f4, hf.f5, he]
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some false
    endedNotBefore := some 20061001
    lowerOn := some 20080104
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2008No42
