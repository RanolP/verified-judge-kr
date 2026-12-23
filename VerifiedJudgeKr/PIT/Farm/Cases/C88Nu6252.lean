import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1989-02-14 선고 88누6252 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누6252.md` (sha256 `dfbf047870c9bb4f…`).
문장 대장: `docs/farm69/ledger/88누6252.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C88Nu6252

namespace I1

/-!
## 쟁점 88누6252-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s12] 원문: "이는 양도할 때까지 8년 이상 계속하여 경작한 토지에 해당하지 않는다 할 것이므로"

**미증명** (no_facts): 양도일·계약일 현재 실제로 경작되지 않았다는 사실은 있으나, 규칙의 FarmlandAt에는 일시적 휴경(temporaryFallow, 평가)과 환지처분 뒤 1년 내 양도(replotDate)의 길이 더 있다. 판결문에는 일시적 휴경이 아니라는 판단 구절도, 환지처분이 없었다는 구절도 없어 ¬ FarmlandAt w를 끌어낼 수 없다(법원은 '농경에 사용할 수 있는 상태에 있는 토지'로는 부족하다는 법 해석만 했다). 8년 미만이라는 길(¬ Years)도 경작 시작일이 없어 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조" -/
  f1 : w.basis = .pit5d
  /-- [s12] 원문: "1982.12. 이를 매각하였다면" -/
  f2 : w.transferDate = some 19821200
  /-- [s12] 원문: "이 사건 토지상에 1979.1.1.부터 서울특별시 지하철 건설본부가 지하철선로 및 뚝섬역의 건설을 위하여 자재를 쌓아 놓아서 원고가 경작을 포기하고 있다가 1982.12. 이를 매각하였다면" -/
  f3 : w.tilledAtTransfer = some false
  /-- [s12] 원문: "원고가 경작을 포기하고 있다가 1982.12. 이를 매각하였다면" -/
  f4 : w.tilledAtContract = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.tilledAtTransfer = some true ∨ (w.tilledAtContract = some true ∧ (w.basis = .pit5d ∨ w.basis = .cit59 ∨ (w.basis = .stta69 ∧ w.buyerAltered = true)))) := by
  simp [hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19821200
    tilledAtTransfer := some false
    tilledAtContract := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C88Nu6252
