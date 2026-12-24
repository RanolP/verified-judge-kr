import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-04-25 선고 97누10154 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-04-25_97누10154.md` (sha256 `e7d7ec6fc17ff0ae…`).
문장 대장: `docs/cit28/ledger/97누10154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu10154

namespace I1

/-!
## 쟁점 97누10154-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s15] 원문: "비업무용 부동산에서 제외된다고 한 원심의 판단은 위와 같은 법리를 따른 것으로서 정당하고"

**미증명** (rule_gap): 임대용 부동산 수입금액 비율(구 규칙 제18조 제3항 제11호)과 임대료 제한 제외 단서를 담은 규칙이 없다. otherListed는 본문 요건이 거짓이라 부정 목표는 공허하게 성립하므로 증명하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "관리기관인 상공부장관이 이를 반려함으로 인하여" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu10154
