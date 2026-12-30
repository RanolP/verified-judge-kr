import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2003-05-30 선고 2001다10748 (추심금)

원문: precedent-kr `민사/대법원/대법원_2003-05-30_2001다10748.md` (sha256 `dd74c5d6562c6201…`).
문장 대장: `docs/seiz246/ledger/2001다10748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2001Da10748

namespace I1

/-!
## 쟁점 2001다10748-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s11] 원문: "이 사건 압류 전에 이미 또는 이 사건 압류로 인하여 피고의 범진여객에 대한 미지급 운송수입금 채무는 압류경합 상태가 되었다고 할 것이고"

**미증명** (rule_gap): 영역 밖: 전부명령이 없는 추심금 사건이다. 계속적 수입채권에 압류가 경합한 때 각 압류의 효력이 미치는 채권의 범위, 추심권자에 대한 변제·공제의 효력, 압류의 상대적 효력, 선정당사자의 권한이 쟁점이다. 규칙의 경합 결론(OverlapVoid)은 전부명령의 무효를 말하므로 이 판결의 결론(압류 효력의 확장)을 담지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "위 결정정본이 1998. 9. 12. 피고에게 송달되었는데" -/
  f1 : w.servedOn = some 19980912
  /-- [s7] 원문: "999,197,680원에 이를 때까지의 채권에 대한 채권압류 및 추심명령" -/
  f2 : w.seized = some 999197680
  /-- [s7] 원문: "채권압류 및 추심명령(이하 '이 사건 압류 및 추심명령'이라 한다)을 받았고" -/
  f3 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect
    servedOn := some 19980912
    seized := some 999197680 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2001Da10748
