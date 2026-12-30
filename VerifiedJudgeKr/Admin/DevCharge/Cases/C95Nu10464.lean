import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1996-07-12 선고 95누10464 (개발부담금부과처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_1996-07-12_95누10464.md` (sha256 `605b08c133d426a5…`).
문장 대장: `docs/devcharge5/ledger/95누10464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C95Nu10464

namespace I1

/-!
## 쟁점 95누10464-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s14] 원문: "이 사건 개발사업은 부담금의 부과대상 사업에 해당한다고 판단한 것은 위에서 설시한 법리에 따른 것으로서 옳고"

**미증명** (no_facts): 형질변경허가를 받은 날(permitDate)을 말하는 구절이 없다. 규칙의 최소 면적(MinArea)과 법 시행 뒤의 사업인지(AfterAct)는 인가일이 있어야 정해진다. 1992. 8. 25. 개정 전 시행령을 적용했다는 것에서 허가일을 짐작하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "공동으로 토지형질변경 허가신청을 하여 그 허가를 받고" -/
  f1 : w.kind = some .landForming
  /-- [s14] 원문: "공동으로 토지형질변경 허가신청을 하여 그 허가를 받고" -/
  f2 : w.landPermit = some true
  /-- [s14] 원문: "이 사건 개발사업을 공동으로 시행한 사실" -/
  f3 : w.landWork = some true
  /-- [s14] 원문: "4,425㎡ 부분에 대하여 공동으로 토지형질변경 허가신청을 하여 그 허가를 받고" -/
  f4 : w.permitArea = some 442500
  /-- [m1] 원문: "구 개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정되기 전의 것)" -/
  f5 : w.oldActApplied = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.permitDate = some d → d < 19920825 → KindMet w ∧ SizeMet w := by
  intro d hd hlt
  exact ⟨by simp [KindMet, hf.f1, hf.f2, hf.f3], 330000, 442500, ⟨d, hd, Or.inl ⟨hlt, rfl⟩⟩, by simp [baseArea, hf.f1, hf.f4], Or.inl (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landForming
    landPermit := some true
    landWork := some true
    permitArea := some 442500
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C95Nu10464
