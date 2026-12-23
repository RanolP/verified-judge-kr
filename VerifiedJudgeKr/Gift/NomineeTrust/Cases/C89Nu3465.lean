import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-02-27 선고 89누3465 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_89누3465.md` (sha256 `1afb584cc177a7e7…`).
문장 대장: `docs/gift45/ledger/89누3465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C89Nu3465

namespace I1

/-!
## 쟁점 89누3465-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s11] 원문: "인정한 것이 정당하다고 본 원심판단에 수긍이 가고"

**미증명** (no_facts): 판결문에 원고 앞으로 등기를 했다는 인정사실 구절과 그 날짜가 없다. '소유명의자가 원고로 되어 있으나'(s8)는 피고가 본 내용을 소개한 부분이고 어느 장부의 명의인지도 말하지 않는다. 공포번호 표기도 없어 적용 법률(Has w 3474 19820101), 건물이 대상 재산인지(Lacks w 5193 19970101), 등기등(Recorded w)을 끌어낼 수 없다. 상고심은 실질소유자 인정의 당부와 위헌 주장만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 아파트의 총분양대금 81,438,000원중" -/
  f1 : w.asset = .building

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고의 반대증거에 의하여 위 아파트의 실질소유자는 원고가 아니라 소외 1이라고 인정한 것" -/
  a1 : w.ownerDiffers

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .building
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C89Nu3465
