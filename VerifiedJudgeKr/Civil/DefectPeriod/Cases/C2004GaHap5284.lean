import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대구지방법원 2004-09-09 선고 2004가합5284 (손해배상(기))

원문: precedent-kr `민사/하급심/대구지방법원_2004-09-09_2004가합5284.md` (sha256 `4a1a2319bd9a3e53…`).
문장 대장: `docs/sale573/ledger/2004가합5284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2004GaHap5284

namespace I1

/-!
## 쟁점 2004가합5284-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s37] 원문: "원고의 위 손해배상청구권은 위 최고 및 이 사건 소제기 이전에 이미 시효로 소멸하였다고 할 것이다"

**미증명** (no_facts): 목적물을 인도받은 날의 인정이 없다(1988. 8. 16. 소유권이전등기만 있다). 규칙(Prescribed)은 대법원 2011다10266의 법리대로 인도받은 때부터 세는데, 이 판결은 매매계약이 체결된 1988. 8. 4.경부터 세었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "목적물이 통상 갖출 것으로 기대되는 품질 내지 상태를 갖추지 못한 하자가 있는 경우에 해당한다고 할 것이고" -/
  f1 : w.basis = some .saleDefect
  /-- [s10] 원문: "피고들은 1988. 8. 4.경 건설회사인 원고에게 별지 목록 기재 각 토지(이하 '이 사건 각 토지'라 한다)를 매도" -/
  f2 : w.contracted.by_ = some 19880804
  /-- [s37] 원문: "2003. 6.경에서야 하자담보책임에 기한 손해배상으로서 피고들에게 이 사건 폐기물의 처리비용 상당액을 지급하여 줄 것을 최고하고" -/
  f3 : w.demanded.notBefore = some 20030601
  /-- [s37] 원문: "2003. 6.경에서야 하자담보책임에 기한 손해배상으로서 피고들에게 이 사건 폐기물의 처리비용 상당액을 지급하여 줄 것을 최고하고 이 사건 소를 제기하였음이 기록상 분명하므로" -/
  f4 : w.sued.notBefore = some 20030601

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Past 19880804 20030601 120 ∧ NotExercisedBefore w 20030601 ∧ (w.delivered.by_ = some 19880816 → Prescribed w) := by
  have _ := hf.f2
  have hn : NotExercisedBefore w 20030601 := ⟨20030601, 20030601, hf.f3, hf.f4, by decide, by decide, Or.inl rfl⟩
  exact ⟨by decide, hn, fun hd => ⟨Or.inl hf.f1, 19880816, hd, by decide, Or.inr ⟨20030601, hn, by decide⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    contracted := ⟨none, some 19880804⟩
    demanded := ⟨some 20030601, none⟩
    sued := ⟨some 20030601, none⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2004GaHap5284
