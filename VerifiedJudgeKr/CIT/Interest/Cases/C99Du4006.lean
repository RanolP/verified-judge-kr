import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-08-22 선고 99두4006 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-08-22_99두4006.md` (sha256 `59e21a833e29ce5b…`).
문장 대장: `docs/cit28/ledger/99두4006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du4006

namespace I1

/-!
## 쟁점 99두4006-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s17] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 원고가 임업을 주업으로 하지 않는다는 사실이나 판단이 판결문 전체(s9~s22)에 없다. 임업 주업 예외는 일반론(s15-s16)에만 나온다. 정당한 사유·예고등기 주장 배척은 제외사유라 본문 요건 증명이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "비업무용 부동산의 요건에 해당하게 된 이 사건 임야" -/
  f1 : w.ground = .forest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .forest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C99Du4006
