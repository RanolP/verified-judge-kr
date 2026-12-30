import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1999-08-13 선고 99마2198_2199 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1999-08-13_99마2198_2199.md` (sha256 `a6f77b3261f3d4a4…`).
문장 대장: `docs/seiz246/ledger/99마2198_2199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Ma2198_2199

namespace I1

/-!
## 쟁점 99마2198_2199-1 — 검증용(사후 검증)

법원의 결론: 적법한 항고사유가 아니다
[s6] 원문: "집행채권이 변제나 상계 등에 의하여 소멸되었다는 것과 같은 실체상의 사유는 적법한 항고이유가 되지 아니하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 집행채권의 대부분이 채권자의 상계로 소멸되었으므로 그 전액을 구하는 이 사건 전부명령은 부당하다는 취지의 주장" -/
  f1 : w.ground = some .execClaimGone
  /-- [s6] 원문: "이 사건 전부명령" -/
  f2 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .execClaimGone
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99마2198_2199-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s6] 원문: "채무자에 대한 청산절차가 진행 중이라거나 파산신청이 되어 있다는 사정만으로는 집행에 장애사유가 된다고 할 수 없고"

**미증명** (rule_gap): 청산절차의 진행이나 파산신청이 집행장애사유인지에 관한 법리가 규칙에 없고 항고사유 어휘(Ground)에도 이 사유가 없다.
-/

end I2

end VJK.Civil.Seizure.Cases.C99Ma2198_2199
