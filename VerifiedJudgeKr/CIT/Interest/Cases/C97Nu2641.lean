import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-03-13 선고 97누2641 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-13_97누2641.md` (sha256 `7cb8de13014c5927…`).
문장 대장: `docs/cit28/ledger/97누2641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu2641

namespace I1

/-!
## 쟁점 97누2641-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s11] 원문: "취득 후 법령의 규정 등에 의하여 사용이 금지되거나 제한된 토지로서 비업무용 부동산의 예외에 해당한다 할 수 없다"

**미증명** (no_facts): 문제된 사업연도와 부동산매출 비율을 말하는 문장이 판결문 전체에 없다. 매매용 부동산의 본문 요건은 "주업 법인의 2년 이내 보유가 아님"이라 둘 중 하나는 있어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1988. 8. 4. 잔대금을 지급" -/
  f1 : w.acquired = some 19880804
  /-- [s21] 원문: "이 사건 토지는 매매용 부동산임을" -/
  f2 : w.ground = .trading

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19880804
    ground := .trading }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu2641
