import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-05-29 선고 97누4036 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-05-29_97누4036.md` (sha256 `ad75bbaf28b743c4…`).
문장 대장: `docs/cit28/ledger/97누4036.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu4036

namespace I1

/-!
## 쟁점 97누4036-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s10] 원문: "정류장용 토지에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: terminal_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "당초 면허에서 정한 정류장 면적에 포함되어 있다가 규모변경 인가에 의하여 정류장 면적에서 제외된 이 사건 토지" -/
  f1 : w.inTerminalArea = some false

theorem holding (w : World) (hf : Findings w) : ¬ TerminalExempt w := by
  rintro ⟨_, h⟩
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inTerminalArea := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누4036-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s13] 원문: "2년간은 비업무용 부동산으로 볼 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 일부 폐업 후 2년 제외(구 규칙 제18조 제4항 제3호) 규칙이 없고, 규모변경일과 사업연도가 판결문에 없다. otherListed의 본문 요건은 옮기지 않아 부정 목표도 증명되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "규모변경 인가에 의하여 정류장 면적에서 제외된" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C97Nu4036
