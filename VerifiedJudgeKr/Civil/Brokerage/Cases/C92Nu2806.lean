import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1992-11-10 선고 92누2806 (부동산중개업허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-11-10_92누2806.md` (sha256 `6aaf0b9fda85f184…`).
문장 대장: `docs/broker33/ledger/92누2806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C92Nu2806

namespace I1

/-!
## 쟁점 92누2806-1 — hold-out(사후 검증)

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s8] 원문: "피고의 이 사건 처분은 적법하다고 판단하였는 바 기록에 비추어 원심의 위 사실인정과 판단은 수긍이 되고"

**미증명** (rule_gap): 거짓 그 밖의 부정한 방법으로 허가(등록)를 받은 때의 취소 사유(옛 제22조 제1항 제2호, 현행 제38조 제1항 제2호)가 규칙에 없다. Ground.other의 otherGround로 받으면 결론을 그대로 전제하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부동산중개업법제22조 제1항 제2호 소정의 허위 기타 부정한 방법으로 중개업의 허가를 받은 경우" -/
  f1 : w.ground = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C92Nu2806
