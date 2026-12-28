import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2012-02-09 선고 2011다62076_62083 (주주총회결의부존재확인·주권발행)

원문: precedent-kr `민사/대법원/대법원_2012-02-09_2011다62076_62083.md` (sha256 `e2303248362f3ab1…`).
문장 대장: `docs/corpnull429/ledger/2011다62076_62083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2011Da62076_62083

namespace I1

/-!
## 쟁점 2011다62076_62083-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주가 아니다
[s11] 원문: "주식병합 전 구주권 발행 상태에서는 이 사건 주식의 소유권을 취득하지 못하였다고 판단한 범위 내에서는 정당하다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "271,228주(이하 ‘이 사건 주식’)의 주권을 가져갔다가 이를 분실한 사실" -/
  f1 : w.certIssued = some true
  /-- [s9] 원문: "이 사건 합의 당시에는 이 사건 주식에 대하여는 그 주권의 점유를 취득하지 못하였다가" -/
  f2 : w.delivered = some false

theorem holding (w : World) (hf : Findings w) : ¬ HoldsShares w := by
  rintro ⟨_, h⟩
  revert h
  rintro (⟨h, _⟩ | ⟨_, h⟩)
  · rw [hf.f1] at h; cases h
  · rw [hf.f2] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some true
    delivered := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다62076_62083-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "원고가 이 사건 주식에 상응한 병합 후 주식의 소유권을 취득하였는지 여부에 관해서 판단하였어야 함에도 이에 이르지 아니한 채"

**미증명** (court_undetermined): 주식병합 뒤 6월이 지날 때까지 신주권이 발행되었는지를 심리하라고 파기환송했다. 신주권을 발행하지 않았다는 취지의 피고들 진술(s20)은 가능성을 말하는 데 쓰였을 뿐 인정사실로 확정되지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1985. 1. 10. 망 소외 1(이하 ‘망인’)의 공동상속인들 중" -/
  f1 : w.transferOn = some 19850110

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferOn := some 19850110 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2011Da62076_62083
