import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1988-06-14 선고 88누3031 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-06-14_88누3031.md` (sha256 `2d51d85301442ae8…`).
문장 대장: `docs/metro13/ledger/88누3031.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C88Nu3031

namespace I1

/-!
## 쟁점 88누3031-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "같은취지의 원심판결은 정당하고"

**미증명** (no_facts): 판결문에 인정사실 문장이 하나도 없다. 법리(지점 설치 이후 5년 이내에 취득하는 일체의 부동산등기는 중과 대상)와 원심이 같은 취지라 정당하다는 문장뿐이어서, 지점 설치일·소재지, 취득일·등기일, 부동산 소재지, 지점의 실질·사업자등록, 관계 여부 어느 것도 옮길 구절이 없다. 세목(등록세)과 지점 설치라는 계기도 법리 문장(s9)에만 나온다. 검토에서 고침: 처분의 근거(basis)를 참조조문(m1, 편집자가 붙인 것)에서 옮기던 f1을 지웠다. 근거 조항은 법령·법리 문장(s8~s9)에만 나와 인정사실의 출처가 될 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C88Nu3031
