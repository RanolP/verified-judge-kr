import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1984-12-11 선고 84누182 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누182.md` (sha256 `f34bcb7152f3b000…`).
문장 대장: `docs/pit98/ledger/84누182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C84Nu182

namespace I1

/-!
## 쟁점 84누182-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s8] 원문: "양도시기를 위 설시 매매계약중도금 지급일인 1980.4.10로 확정시킨 결과 위 같은법 제5조 제6호 (자)의 일세대 일주택이라는 원고주장을 배척하고 피고의 이 사건 양도소득세부과처분의 적법성을 받아들이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "이 사건 대지 및 건물의 양도시기를" -/
  f3 : w.acquisition = false
  /-- [s8] 원문: "1980.4.10. 중도금 지급일, 같은해 5.6. 잔대금 지급일로 약정되어 있는 사실" -/
  f4 : w.firstPartDue = some 19800410
  /-- [s8] 원문: "1980.3.27. 소외 1에게 양도하기로 매매계약을 체결" -/
  f5 : w.contract = some 19800327

theorem holding (w : World) (hf : Findings w) : Timing w .firstPartDue 19800410 ∧ (w.otherHouseUntil = some 19800504 → OtherHouseStillHeld w) := by
  have ht : Timing w .firstPartDue 19800410 := .oldFirstPartDue 19800410 (by simp [OldAct, Lacks, keyBefore, hf.f3]) hf.f4
  exact ⟨ht, fun h => ⟨_, _, _, ht, h, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    firstPartDue := some 19800410
    contract := some 19800327 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C84Nu182
