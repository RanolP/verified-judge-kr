import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1962-01-18 선고 4294민상648 (가압류명령취소)

원문: precedent-kr `민사/대법원/대법원_1962-01-18_4294민상648.md` (sha256 `b3769477cc39a283…`).
문장 대장: `docs/prov288/ledger/4294민상648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C4294MinSang648

namespace I1

/-!
## 쟁점 4294민상648-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "이 사건의 가 압류 명령을 취소할 수 있는 사정 변경이 있다고 인정하여 신청인의 취소 신청을 허용하였음은 정당하다"

**미증명** (rule_gap): [순환] 다툼은 제1심과 공소심의 패소 이유가 다른데도 그 패소 판결이 상급심에서 취소될 염려가 없다고 볼 수 있는지이다(s12). reversalUnlikely는 그 판단 자체이고 그것 하나로 결론이 정해지므로 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "사정 변경이 있다고 인정하여 신청인의 취소 신청을 허용하였음" -/
  f1 : w.ground = some .changed
  /-- [s12] 원문: "피신청인이 패소된 사실을 인정하고(논지 에서 지적하는 바와 같이 피신청인의 본안 소송 패소의 이유가 제1심 판결 이유와 그 공소심 판결 이유가 다르다 할지라도 피신청인의 패소로 공소 기각이 되었으니 결국에 있어서는 같다) 그로써 원심은 자유의견에 의하여 그 판결이 상급심에서도 취소될 염려가 없다고 인정" -/
  f2 : w.circumstance = some .lostPending
  /-- [s12] 원문: "이 사건의 가 압류 명령" -/
  f3 : w.measure = some .attachment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.reversalUnlikely := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .lostPending
    measure := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C4294MinSang648
