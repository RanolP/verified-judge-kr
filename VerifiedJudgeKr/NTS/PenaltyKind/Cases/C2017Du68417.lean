import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2019-07-11 선고 2017두68417 (증여세부과처분일부취소소송)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2017두68417.md` (sha256 `eb98c7122abea543…`).
문장 대장: `docs/nts47/ledger/2017두68417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2017Du68417

namespace I1

/-!
## 쟁점 2017두68417-1 — 검증용(사후 검증)

법원의 결론: 위법
[s22] 원문: "무신고 가산세 또는 부당무신고 가산세에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: wrongDonorStillReturn
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "무신고 가산세 부과처분" -/
  f1 : w.kind = some .noReturn
  /-- [s13] 원문: "원고 2가 2007. 12. 29. 소외인으로부터" -/
  f2 : w.giftOn = some 20071229
  /-- [s13] 원문: "원고 2는 2008. 3. 29. 피고에게 ‘원고 2가 2007. 12. 29. 소외인으로부터 이 사건 주식을 증여받은 것’을 원인으로 증여세 신고를 하면서" -/
  f3 : w.filing = .onMisstated 20080329 .donor

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  have b : NoReturnBreach w := by simpa only [Imposable, hf.f1] using h.1.1
  simp only [NoReturnBreach, hf.f3] at b
  obtain ⟨g, hg, hlt⟩ := b
  rw [hf.f2] at hg
  cases hg
  exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    giftOn := some 20071229
    filing := .onMisstated 20080329 .donor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두68417-2 — 검증용(사후 검증)

법원의 결론: 위법
[s25] 원문: "납부불성실 가산세에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 결론은 "신고가 유효하므로 납부 효력도 유지된다"(s24, 원심)에 기대는데, 물납 취소·반환(s15) 뒤의 납부 효력을 정하는 규칙이 없다. 증액된 평가차액분에 대한 주장은 상고심에서 처음 나와 판단되지 않았다(s26).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "납부불성실 가산세 16,315,596,957원" -/
  f1 : w.kind = some .unpaid
  /-- [s13] 원문: "원고 2는 2008. 3. 29. 피고에게" -/
  f2 : w.filing = .on 20080329

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    filing := .on 20080329 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2017Du68417
