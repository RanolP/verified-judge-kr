import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2012-10-11 선고 2010두19713 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-11_2010두19713.md` (sha256 `4cb9286edb1991af…`).
문장 대장: `docs/nts81/ledger/2010두19713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2010Du19713

namespace I1

/-!
## 쟁점 2010두19713-1 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s15] 원문: "부가가치세 부과처분을 한 것에 절차상 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: early_collection_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2006. 9. 29. 원고 소유의 김포시 대곶면" -/
  f1 : w.seizedForDelinquency = some 20060929
  /-- [s9] 원문: "2007. 1. 3.에 2001년 제2기분 부가가치세 86,424,963원의 부과처분을 하고, 2007. 6. 1.에 2002년 제1기분 부가가치세 67,495,411원의 부과처분을 한 사실" -/
  f2 : w.dispDate = some 20070103 ∨ w.dispDate = some 20070601
  /-- [s10] 원문: "납기 전 징수의 사유가 있었으므로 과세전적부심청구에 대한 결정이 있기 전이라도 과세처분을 할 수 있었다는 피고의 주장" -/
  f3 : w.waitRaised = some [.earlyCollection]

theorem holding (w : World) (hf : Findings w) : ¬ WaitDefect w := by
  intro h
  rcases hf.f2 with h2 | h2
  · exact h.2.2 .earlyCollection (by simp [hf.f3]) (Or.inl ⟨_, _, hf.f1, h2, by decide⟩)
  · exact h.2.2 .earlyCollection (by simp [hf.f3]) (Or.inl ⟨_, _, hf.f1, h2, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    seizedForDelinquency := some 20060929
    dispDate := some 20070103
    waitRaised := some [.earlyCollection] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2010Du19713
