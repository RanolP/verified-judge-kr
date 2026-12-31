import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1979-03-13 선고 78누143 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-03-13_78누143.md` (sha256 `19ed1c47a51d4729…`).
문장 대장: `docs/ntc9/ledger/78누143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C78Nu143

namespace I2

/-!
## 쟁점 78누143-2 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s15] 원문: "원고들에 대하여 구체적인 과세처분이 있었다고 볼 수 없다고 판단하고 있는 바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고가 1976. 3. 15 납세의무자를 소외 조송미 외 2인이라고 표시하여" -/
  f1 : w.noticeDate = some 19760315
  /-- [s11] 원문: "1976년도 수시분 증여세로" -/
  f2 : w.tax = some .gift
  /-- [s15] 원문: "원고들을 납세의무자로 명시하지 아니한 과세결정 및 고지서의 발부" -/
  f3 : w.plaintiffNamed = some false

theorem holding (w : World) (hf : Findings w) : NoDisposition w := by
  exact .unnamed .gift hf.f2 (by decide) hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := some 19760315
    tax := some .gift
    plaintiffNamed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C78Nu143
