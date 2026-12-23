import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-05-27 선고 2007두23309 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두23309.md` (sha256 `3841dfb4a19e6bb0…`).
문장 대장: `docs/cit52/ledger/2007두23309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du23309

namespace I1

/-!
## 쟁점 2007두23309-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s28] 원문: "원고가 공사대금을 회수하지 않은 것은 적어도 회수가 가능하였던 금액의 범위 내에서는 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 결여된 비정상적인 행위로서 부당행위계산에 해당한다고 할 것이므로"

**미증명** (no_facts): 채권 회수 지연 유형(TypeMet)은 Below w, 곧 받은 이자가 시가 이자율보다 낮다는 것을 요구하는데, 판결문에 회수 지연 기간의 이자 약정·수취 여부나 시가 이자율(당좌대월이자율 등)을 말하는 구절이 없다. 특수관계도 '특수관계자인'이라는 원심 인정 구절만 있고 출자관계 사실이 없어 판단으로 받았다. 인정이자 기산일(2000. 1. 1.)은 연속된 회수 지연의 한 시점이라 actDate·loanDate로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m11] 원문: "구 법인세법(2008. 12. 26. 법률 제9267호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 9267
  /-- [m10] 원문: "구 법인세법 시행령(2008. 2. 22. 대통령령 제20619호로 개정되기 전의 것) 제88조 제1항 제6호" -/
  f2 : w.decreeBefore = some 20619
  /-- [s28] 원문: "화양건업이 그 분양대금을 수령한 이후에도 원고가 공사대금을 회수하지 않은 것" -/
  f3 : w.form = .nonCollection
  /-- [s23] 원문: "원고는 화양건업에 대하여 1999년 말 현재 242억여 원의 장기 미회수채권을 갖게 된 사실" -/
  f4 : w.claimHeld = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "특수관계자인 주식회사 화양건업" -/
  a1 : Related w
  /-- [s28] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 결여된 비정상적인 행위" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ w.claimHeld = true ∧ ¬ w.rational := by
  exact ⟨ha.a1, hf.f4, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9267
    decreeBefore := some 20619
    form := .nonCollection
    claimHeld := true
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du23309
