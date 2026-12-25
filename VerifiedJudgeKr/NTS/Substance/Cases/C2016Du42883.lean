import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-12-27 선고 2016두42883 (법인세징수및부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-27_2016두42883.md` (sha256 `bec8002330bd6525…`).
문장 대장: `docs/nts14/ledger/2016두42883.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du42883

namespace I1

/-!
## 쟁점 2016두42883-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s12] 원문: "조세협약을 적용할 수 없다고 본 결론은 정당하고"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다. 원심 이유 설시는 부적절한 부분이 있다고 해 결론만 수긍되었으므로 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2010년" -/
  f1 : w.date = some 20100101
  /-- [s10] 원문: "IV IL은 형식상 거래당사자의 역할" -/
  f2 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 20100101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2016Du42883
