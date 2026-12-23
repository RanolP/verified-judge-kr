import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1982-06-22 선고 82누42 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-06-22_82누42.md` (sha256 `d2dfaa4cd7e70767…`).
문장 대장: `docs/metro13/ledger/82누42.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu42

namespace I1

/-!
## 쟁점 82누42-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 소유권보존등기일, 건물 취득일, 법인의 설립·설치·전입과 그 날짜를 말하는 구절이 없다. 등기일이 없어 대통령령 제11751호(1985. 8. 26.) 이후 버전의 갈래(`related`)와 설립 등 이전 취득분의 뒤 버전 갈래를 배제하지 못해 `¬ Scope w`, `¬ Heavy w`를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "법인 등의 설립, 설치, 전입에 따른 부동산등기인가 또는 그 설립, 설치, 전입 이후의 부동산등기인가의 여부에" -/
  f3 : w.basis = .metroCorp
  /-- [s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f4 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이는 법인이 직접 그 업무에 사용하는 고정재산적 성질의 부동산취득은 아니라고 할 것이며" -/
  a1 : ¬ w.ownUse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu42
