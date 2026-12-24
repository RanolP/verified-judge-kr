import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1991-03-27 선고 88누10329 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-27_88누10329.md` (sha256 `63266ef849d85bd8…`).
문장 대장: `docs/nts14/ledger/88누10329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C88Nu10329

namespace I1

/-!
## 쟁점 88누10329-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s10] 원문: "따라서 원심의 위 판단 역시 정당"

**미증명** (no_facts): 신탁자의 위임·승낙이 없었다는 것과 양도대금이 환원되지 않았다는 것이 적극적 사실로 인정되지 않았다("인정하기 어렵다", "증거가 없다"뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "조합대표인 망 소외 2 명의로 소유권이전등기" -/
  f1 : .third ∈ w.titled
  /-- [s8] 원문: "이 사건 토지를 소외 주식회사 라이프에 매도한" -/
  f2 : .third ∈ w.disposed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.third],
    disposed := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C88Nu10329
