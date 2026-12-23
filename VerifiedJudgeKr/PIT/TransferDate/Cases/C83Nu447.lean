import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1984-09-11 선고 83누447 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-11_83누447.md` (sha256 `32f4a6b209a7ff1b…`).
문장 대장: `docs/pit98/ledger/83누447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C83Nu447

namespace I1

/-!
## 쟁점 83누447-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s12] 원문: "원심이 이 사건 자산양도에 관하여 그 양도시기를 이 사건 양도계약에 의하여 중도금을 수령한 날로본 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1981.12.31 법률 제3472호로 개정되기전의 법률) 제27조 제1항" -/
  f1 : w.lawBefore = some 3472
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "이 사건 자산양도에 관하여 그 양도시기를" -/
  f3 : w.acquisition = false
  /-- [s12] 원문: "이 사건 양도계약에 의하여 중도금을 수령한 날" -/
  f4 : ∃ d, w.firstPart = some d

theorem holding (w : World) (hf : Findings w) : At w .firstPart := by
  obtain ⟨d, hd⟩ := hf.f4
  exact (Timing.oldFirstPart d (Or.inl (by simp [hf.f1])) hd).toAt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3472
    firstPart := some 19741228 }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], ⟨19741228, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C83Nu447
