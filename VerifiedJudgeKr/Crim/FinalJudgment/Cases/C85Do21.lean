import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1985-05-28 선고 85도21 (특정범죄가중처벌등에관한법률위반·절도)

원문: precedent-kr `형사/대법원/대법원_1985-05-28_85도21.md` (sha256 `928d640a2eab148c…`).
문장 대장: `docs/jeop326/ledger/85도21.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C85Do21

namespace I1

/-!
## 쟁점 85도21-1 — 보정용

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s26] 원문: "본건 공소를 기각하기로 한다."

이 판결이 스스로 세운 법리로 증명함: protection_dismissal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소년원 송치의 보호처분결정을 받은 사실" -/
  f1 : w.prior = some .juvenileProtection
  /-- [s12] 원문: "본건 공소사실은 피고인이 1983.2. 초순부터 같은해 11. 중순까지 7회에 걸쳐 절도범행을 반복수행한 사실" -/
  f2 : ∃ b e, w.act = some (.dates b e) ∧ 19830201 ≤ b ∧ b ≤ 19830210 ∧ 19831111 ≤ e ∧ e ≤ 19831120
  /-- [s11] 원문: "1984.2.21 부산지방법원 소년부지원" -/
  f3 : w.ref = some (.protection 19840221)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.protectionRevoked = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 보호처분의 결정을 받은 사건이 피고인의 본건 공소사실과 포괄일죄를 이루고 있음이 분명한" -/
  a1 : w.relation = some .habitual ∨ w.relation = some .continuing

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Dismiss327 w := by
  obtain ⟨b, e, hact, _, hb, _, he⟩ := hf.f2
  refine dismiss_of_protection w ⟨Or.inl hf.f1, by simp [hf.f4], Or.inr ⟨hf.f1, ha.a1, ?_⟩⟩
  simp only [BeforeCutoff, hact, afterRef, cutoff, hf.f1, hf.f3]
  exact ⟨fun ⟨d, hd, hlt⟩ => by cases hd; exact absurd (Nat.lt_of_lt_of_le hlt hb) (by decide),
    Or.inl ⟨19840221, rfl, Nat.lt_of_le_of_lt he (by decide)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ref := some (.protection 19840221)
    prior := some .juvenileProtection
    act := some (.dates 19830201 19831120)
    relation := some .habitual
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19830201, 19831120, rfl, by decide, by decide, by decide, by decide⟩, rfl, rfl⟩, ⟨Or.inl rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C85Do21
