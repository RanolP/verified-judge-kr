import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2007-04-19 선고 2005도7288 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/대법원/대법원_2007-04-19_2005도7288.md` (sha256 `d5e31449adbe2f77…`).
원심: 부산고등법원 2005-09-14 선고 2005노332, precedent-kr `형사/하급심/부산고등법원_2005-09-14_2005노332.md` (sha256 `ae660c7fa5d186ec…`).
문장 대장: `docs/agg3/ledger/2005도7288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005Do7288

namespace I1

/-!
## 쟁점 2005도7288-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s15] 원문: "나머지 6억 2,600만 원을 그 가액이라고 보고 특경가법 제3조 제1항 제2호를 적용한 조치는 정당하고"

**미증명** (no_facts): 원심이 피해자를 여럿("피해자들")으로 적었고, 한 번의 매매로 여러 피해자를 속였으면 규칙은 피해법익이 같다고 볼 사정(sharedInterest)을 요구한다. 대법원과 원심은 각 대지의 가액을 합쳐 제2호를 적용하면서도 피해자들의 관계(공유·공동재산 등)나 죄수를 말하지 않아 그 사정을 뒷받침하는 구절이 없다. 그 밖의 요건은 모두 갖추어졌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "특경가법 제3조 제1항 제2호를 적용한" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제347조" -/
  f2 : w.base = some .fraud
  /-- [s15] 원문: "이 사건 각 대지에 아무런 부담이 없는 상태에서의 시가는 16억 4,600만 원이고, 위 각 대지에 설정된 근저당권의 채권최고액은 10억 2,000만 원인데, 그 피담보채권액은 이를 초과하므로" -/
  f3 : w.acts = [⟨.encumbered 1646000000 1020000000, .self, none, none, none⟩]
  /-- [s15] 원문: "피고인이 편취한 이 사건 각 대지의 가액을 산정함에 있어 위 각 대지의 시가에서" -/
  f4 : w.exhaustive = true
  /-- [원심 부산고등법원 2005-09-14 선고 2005노332 · a36] 원문: "피해자들로부터 위 각 대지를 매매대금 1,646,000,000원에 매수하기로 약정하면서 피해자들에게"
  상급심에서 파기·배척되지 않음: 상고이유는 기망 사실과 이득액에서 뺄 부담만 다투었고 매매계약과 소유권 이전의 날짜·상대방은 다투지 않았다. 대법원은 상고를 기각했다. -/
  f5 : w.multi = some false
  /-- [원심 부산고등법원 2005-09-14 선고 2005노332 · a39] 원문: "이에 속은 피해자들로부터 그 무렵 위 각 대지의 소유권이전등기에 필요한 서류를 넘겨받고"
  상급심에서 파기·배척되지 않음: 상고이유는 기망 사실과 이득액에서 뺄 부담만 다투었고 매매계약과 소유권 이전의 날짜·상대방은 다투지 않았다. 대법원은 상고를 기각했다. -/
  f6 : w.victimsDiffer = some true
  /-- [원심 부산고등법원 2005-09-14 선고 2005노332 · a26] 원문: "2003. 6. 3. 피고인 명의로 소유권이전등기를 경료해 준 점"
  상급심에서 파기·배척되지 않음: 상고이유는 기망 사실과 이득액에서 뺄 부담만 다투었고 매매계약과 소유권 이전의 날짜·상대방은 다투지 않았다. 대법원은 상고를 기각했다. -/
  f7 : w.endedOn = some 20030603
  /-- [s4] 원문: "부산고법 2005. 9. 14. 선고 2005노332 판결" -/
  f8 : w.lowerOn = some 20050914

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그러한 약정이나 능력이 있는 것처럼 피해자들을 기망한 사실을 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.sharedInterest → Aggravated w 2 := by
  intro hsh
  have hA : AmountIs w 626000000 := by
    refine ⟨hf.f4, ?_⟩
    simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, fun _ _ => Or.inl hsh⟩, Or.inr (Or.inl hf.f5), by simp only [countedActs, coveredFrom, hf.f1, hf.f2, hf.f3]; decide⟩
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 626000000, ⟨2, 500000000, 1, 3⟩, hA, ?_, rfl⟩
  simp only [Applies, hf.f1, hf.f7, hf.f8]
  exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.encumbered 1646000000 1020000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    victimsDiffer := some true
    endedOn := some 20030603
    lowerOn := some 20050914
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005Do7288
