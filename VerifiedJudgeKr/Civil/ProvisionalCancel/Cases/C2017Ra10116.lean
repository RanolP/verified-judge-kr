import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대전지방법원 2017-07-19 선고 2017라10116 (가처분취소)

원문: precedent-kr `민사/하급심/대전지방법원_2017-07-19_2017라10116.md` (sha256 `96e8dafe06653a65…`).
문장 대장: `docs/prov288/ledger/2017라10116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2017Ra10116

namespace I1

/-!
## 쟁점 2017라10116-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s17] 원문: "민사집행법 제301조, 제288조 제1항 제1호에 의하여 이를 취소하여야 한다"

**미증명** (rule_gap): 법원은 당사자능력이 없다는 이유로 소각하가 확정되어 다시 본안의 소를 제기해 피보전권리를 행사할 수 없으므로 가처분을 유지할 필요가 없다고 했다(s16). 규칙은 소각하를 보전의사를 포기했을 때(w.abandoned)만 사정변경으로 보고 이 예외를 담지 않는다. 판결문에 보전의사 포기를 말한 구절은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "민사집행법 제301조, 제288조 제1항 제1호에 의하여" -/
  f1 : w.ground = some .changed
  /-- [s16] 원문: "피신청인에게 당사자능력이 인정되지 아니하는 사유로 피신청인의 소를 각하하는 판결이 선고되고 확정된" -/
  f2 : w.circumstance = some .suitDismissed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.abandoned := by
  simp only [CancelGround, Changed, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .suitDismissed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2017Ra10116
