import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2022-01-13 선고 2021다269562 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2022-01-13_2021다269562.md` (sha256 `deaa236f286b265b…`).
문장 대장: `docs/rent21/ledger/2021다269562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2021Da269562

namespace I1

/-!
## 쟁점 2021다269562-1 — 보정용

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s39] 원문: "직접 계속 거주하였는지 여부를 보다 신중하게 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 실제로 계속 거주했는지에 상당한 의문이 든다며 심리미진으로 파기환송했고 자격의 결론을 내지 않았다. 거주가 다툰 점이어서 resided를 전제로 받으면 순환이고, 선착순·무주택·거주를 인정한 원심 판단은 파기돼 쓰지 않는다. 해당 주택을 유일하고도 단일한 거주지로 하여야 한다는 거주의 뜻(s20)도 규칙에 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "공공건설 임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s24] 원문: "전용면적 약 84㎡" -/
  f2 : w.over85 = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    over85 := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2021Da269562
