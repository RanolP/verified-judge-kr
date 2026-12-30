import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 서울행정법원 None 선고 2019구단52402 (요양결정처분 취소 청구의 소)

원문: precedent-kr `일반행정/하급심/서울행정법원_0000-00-00_2019구단52402.md` (sha256 `4f33fa7f111c78e3…`).
문장 대장: `docs/admappeal27/ledger/2019구단52402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2019GuDan52402

namespace I1

/-!
## 쟁점 2019구단52402-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s26] 원문: "팩스로 송부됨으로써 원고에게 고지된 날인 2019. 1. 17. 비로소 효력이 발생하였다고 할 것이고"

**미증명** (rule_gap): 규칙은 처분서를 보내지 않은 사실(notSent)에서만 송달이 없다는 결론을 낸다. 법원의 말은 "송달하였다는 점에 관한 주장·증명(증거)이 없다"여서, 이를 보내지 않은 사실로 옮기면 구절보다 더 말하고 결론을 되풀이한다. 증명책임으로 낸 결론을 옮길 규칙이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2019구단52402-2 — hold-out(사후 검증)

법원의 결론: 송달(도달)되어 효력이 있다
[s26] 원문: "팩스로 송부됨으로써 원고에게 고지된 날인 2019. 1. 17. 비로소 효력이 발생하였다고 할 것이고"

**미증명** (vocab_gap): 상대방의 요청에 따라 처분서를 팩스로 보낸 것을 나타내는 송달 방법이 어휘에 없다. 우편·교부(paper)도 아니고, 정보통신망(electronic)으로 보려면 판결문이 말하지 않은 송달 동의와 지정한 컴퓨터 등에의 입력을 전제로 넣어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고는 2019. 1. 17. 소송대리인을 통해 피고에게 요청하여 이 사건 처분의 처분서(갑 제4호증)를 팩스로 송부 받은 사실" -/
  f1 : w.receivedBy = some .self
  /-- [s24] 원문: "원고는 2019. 1. 17. 소송대리인을 통해 피고에게 요청하여 이 사건 처분의 처분서(갑 제4호증)를 팩스로 송부 받은 사실" -/
  f2 : w.receivedOn = some 20190117

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedBy := some .self
    receivedOn := some 20190117 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C2019GuDan52402
