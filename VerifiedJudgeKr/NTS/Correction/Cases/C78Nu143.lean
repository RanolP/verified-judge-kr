import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1979-03-13 선고 78누143 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-03-13_78누143.md` (sha256 `19ed1c47a51d4729…`).
문장 대장: `docs/nts22/ledger/78누143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C78Nu143

namespace I1

/-!
## 쟁점 78누143-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 받아들인다
[s15] 원문: "원고들에 대하여 구체적인 과세처분이 있었다고 볼 수 없다고 판단하고 있는 바, 원심의 위와 같은 판단은 모두 정당하고"

이 판결이 스스로 세운 법리로 증명함: taxpayer_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1976년도 수시분 증여세" -/
  f1 : w.tax = some .gift
  /-- [s15] 원문: "원고들을 납세의무자로 명시하지 아니한 과세결정 및 고지서의 발부" -/
  f2 : w.noticeNamesPlaintiff = some false

theorem holding (w : World) (hf : Findings w) : ¬ ImposedOnPlaintiff w := by
  intro h
  cases h with
  | named hn => rw [hf.f2] at hn; injection hn with hn; cases hn
  | representative ht => rw [hf.f1] at ht; injection ht with ht; cases ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    noticeNamesPlaintiff := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C78Nu143
