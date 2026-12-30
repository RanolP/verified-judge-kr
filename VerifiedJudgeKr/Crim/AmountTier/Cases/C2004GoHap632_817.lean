import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구지방법원 2005-02-01 선고 2004고합632_817 (특정경제범죄가중처벌등에관한법률위반(사기)·사기{인정된죄명:특정경제범죄가중처벌등에관한법률위반(사기)}·폭력행위등처벌에관한법률위반(야간·공동공갈)·여신전문금융업법위반)

원문: precedent-kr `형사/하급심/대구지방법원_2005-02-01_2004고합632_817.md` (sha256 `c3732262a80e464e…`).
문장 대장: `docs/agg3/ledger/2004고합632_817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004GoHap632_817

namespace I1

/-!
## 쟁점 2004고합632_817-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s27] 원문: "제3조 제1항 제2호, 형법 제347조 제1항(판시 각 사기의 점을 포괄하여)"

**미증명** (no_facts): 순환: 범의의 단일성과 방법의 동일성(포괄일죄)이 검사와 법원의 견해가 갈린 점이라 s40의 평가를 전제로 받을 수 없다. 그것이 없으면 하나의 죄(OneCrime)가 서지 않는다. 이득액도 법원은 갚은 돈을 뺐지만 규칙은 빼지 않아 산정 방법이 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "특정경제범죄가중처벌등에관한법률(이하 '특경법'이라 한다) 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s27] 원문: "형법 제347조 제1항(판시 각 사기의 점" -/
  f2 : w.base = some .fraud
  /-- [s16] 원문: "1,692,162,000원{위 범죄일람표 (1) 기재 1,548,912,000원 ＋ 위 (2) 기재 143,250,000원}을 송금받고, 위 금원에 대한 원금 및 이자 명목으로 합계 1,088,331,000원을 지급하여" -/
  f3 : w.acts = [⟨.cash 1692162000, .self, none, some 1088331000, none⟩]
  /-- [s16] 원문: "총 59회에 걸쳐 상품권 판매를 가장한 자금융통 사업자금 등의 명목으로 1,692,162,000원" -/
  f4 : w.exhaustive = true
  /-- [s16] 원문: "총 59회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s40] 원문: "동일 피해자인 공소외 7로부터" -/
  f6 : w.victimsDiffer = some false
  /-- [s16] 원문: "2002. 8. 6.경 공소외 8 명의의 제일은행 계좌로 21,344,000원을 송금받은 것을 비롯하여" -/
  f7 : w.startedOn = some 20020806
  /-- [s16] 원문: "2002. 8. 26.경까지" -/
  f8 : w.endedOn = some 20020826
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "판시 각 사기의 점" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.singleIntent ∧ w.sameMethod → Aggravated w 2 := by
  intro ⟨h1, h2⟩
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1692162000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨h1, h2, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inl hf.f7, by simp [coveredFrom, hf.f1, hf.f2, created]⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f9, hf.f10]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.cash 1692162000, .self, none, some 1088331000, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedOn := some 20020806
    endedOn := some 20020826
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2004GoHap632_817
