import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-05-25 선고 92누12742 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누12742.md` (sha256 `533138efa0e055c6…`).
문장 대장: `docs/metro13/ledger/92누12742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C92Nu12742

namespace I1

/-!
## 쟁점 92누12742-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니"

이 판결이 스스로 세운 법리로 증명함: continued_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니" -/
  f1 : w.basis = .metroCorp
  /-- [s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니" -/
  f2 : w.tax = .registration
  /-- [s12] 원문: "‘대도시내에서의 지점설치 이후의 부동산등기’" -/
  f3 : w.eventKind = .branch
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeAsOf = none
  /-- [s10] 원문: "소외 주식회사 대한 조선공사(주식회사 한진중공업으로 상호변경됨)의 항업부문 영업 및 관련자산 일체를 양수하게 됨으로써 위 소외 회사의 항업부문 영업을 위하여 설치된 서울지점이 사용하고 있던 이 사건 부동산을 취득함과 동시에 그 지점 사무실을 원고의 분사무소 형태로 유지시킨 것" -/
  f7 : w.officeTakenOver = some true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr ⟨hf.f1, Or.inr (Or.inr (Or.inr ⟨hf.f3, by simp [hf.f7]⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    officeTakenOver := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C92Nu12742
