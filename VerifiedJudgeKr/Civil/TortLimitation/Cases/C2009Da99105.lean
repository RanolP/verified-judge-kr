import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-04-29 선고 2009다99105 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2010-04-29_2009다99105.md` (sha256 `c4c595ccc9f1787c…`).
원심: 서울고등법원 2009-10-23 선고 2009나6303, precedent-kr `민사/하급심/서울고등법원_2009-10-23_2009나6303.md` (sha256 `e5215c3acfe44a30…`).
문장 대장: `docs/tort766/ledger/2009다99105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da99105

namespace I1

/-!
## 쟁점 2009다99105-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이러한 원심의 판단에는 채무의 승인으로 인한 소멸시효의 중단에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: acknowledgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2009-10-23 선고 2009나6303 · a34] 원문: "원고가 이 사건 사고로 인한 손해배상금의 지급을 구하는 이 사건 소를 2006. 12. 18. 제기한 사실은 기록상 명백하고"
  상급심에서 파기·배척되지 않음: 대법원은 치료비 지급의 승인 효력에 관한 법리만 이유로 파기했고(s15, s16), 소 제기일은 원심이 기록상 명백하다고 인정한 사실로 상고이유에서 다투어지지 않았다. -/
  f1 : w.claimDate = some 20061218

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 손해배상청구권의 소멸시효가 2002. 9. 4.부터 진행된다고 판단하였다" -/
  a1 : ∀ k, w.knewOn k → 20020904 ≤ k
  /-- [s14] 원문: "2003. 1. 25.과 같은 해 2. 28.에 치료비를 지급하였고, 다시 그로부터 3년 이내인 2005. 9. 23.과 같은 해 9. 26.에 치료비를 지급하는 등 소멸시효 완성 전에 원고에 대한 치료비를 지급한 사실" -/
  a2 : w.acknowledged 20030125 ∧ w.acknowledged 20030228 ∧ w.acknowledged 20050923 ∧ w.acknowledged 20050926
  /-- [s14] 원문: "소멸시효 완성 전에 원고에 대한 치료비를 지급한 사실" -/
  a3 : ¬ LongRunOut w 20030228

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Interrupted w := by
  have h1 : Alive w 20030228 := by
    refine Alive.running _ ?_ ha.a3
    intro ⟨_, k, hk, hlt⟩
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le (ha.a1 k hk) (by decide)))
  have h2 : Alive w 20050926 := Alive.afterAck 20030228 20050926 h1 ha.a2.2.1 (by decide) (by decide)
  exact ⟨20061218, hf.f1, Or.inl ⟨20050926, h2, ha.a2.2.2.2, by decide, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20061218
    knewOn := fun d => d = 20020904
    acknowledged := fun d => d = 20030125 ∨ d = 20030228 ∨ d = 20050923 ∨ d = 20050926 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩
  · simp [model, World.base]
  · intro k hk
    exact Nat.le_of_eq hk.symm
  · simp [model, World.base]
  · intro ⟨_, t, ht, _⟩
    exact ht

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da99105
