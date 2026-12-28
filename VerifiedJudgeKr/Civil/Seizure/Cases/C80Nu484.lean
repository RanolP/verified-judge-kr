import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1981-09-22 선고 80누484 (납세의무자지정처분취소ㆍ과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-09-22_80누484.md` (sha256 `c5fe99b7b390ab87…`).
문장 대장: `docs/seiz246/ledger/80누484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C80Nu484

namespace I1

/-!
## 쟁점 80누484-1 — 검증용(사후 검증)

법원의 결론: 압류·전부명령은 실체상 효력이 없다
[s13] 원문: "위 전부명령은 이미 위 양도된 채권에는 그 효력이 미친다고는 할 수 없고"

이 판결이 스스로 세운 법리로 증명함: absent_at_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1978.5.8 위 압류 및 전부명령을 받아" -/
  f1 : w.ordered = some 19780508
  /-- [s13] 원문: "1978.5.11 위 명령이 제3채무자인 진양군에 송달되었을 때" -/
  f2 : w.servedOn = some 19780511
  /-- [s13] 원문: "공사금 채권 금 47,224,000원 전액은 이미 1977.12.26 위 소외 조합에 적법히 양도된 후여서" -/
  f3 : w.claim = some .absent
  /-- [s13] 원문: "위 압류 및 전부명령을 받아" -/
  f4 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : Ineffective w := by
  exact Or.inr (Or.inr (Or.inl hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19780508
    servedOn := some 19780511
    claim := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C80Nu484
