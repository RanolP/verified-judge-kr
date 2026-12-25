import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-08-20 선고 99두3379 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-08-20_99두3379.md` (sha256 `68e414b0105ba9f9…`).
문장 대장: `docs/cit28/ledger/99두3379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du3379

namespace I1

/-!
## 쟁점 99두3379-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s12] 원문: "위에서 본 법리에 따른 것으로 정당하고"

**미증명** (rule_gap): 임대 전용 부동산의 요건(건물별 판정, 직접 사용 10% 기준)과 차입금 과다 법인 요건(구 법 제18조의3 제2항) 규칙이 없다. otherListed의 본문 요건은 옮기지 않아 참·거짓이 정해지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "가, 나동 건물을 다동 건물 및 창고, 소각장 등과 분리하여" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C99Du3379
