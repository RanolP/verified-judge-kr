import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-05-17 선고 2006두8648 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-17_2006두8648.md` (sha256 `87bc987064f345c3…`).
문장 대장: `docs/cit52/ledger/2006두8648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du8648

namespace I2

/-!
## 쟁점 2006두8648-2 — 보정용

법원의 결론: 부인하지 않는다
[s13] 원문: "이 사건 처분은 위법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 주식의 양도가액과 보충적 평가방법(구 상증법 제63조 제1항 제1호 다목)으로 평가한 가액의 숫자가 없다. 법원은 유상증자 발행가액 5,000원이 시가가 아니고 시가가 불분명하므로 보충적 평가방법에 의해야 한다는 것, 무효인 시행령 규정으로 평가한 가액에 기초한 처분이 위법하다는 것만 말했다. 그래서 양도가액이 시가보다 낮지 않다는 것(¬ Below w)을 사실에서 끌어낼 수 없다. 이 사건 주식이 비상장주식이라는 것도 '양도일 후에 증권업협회에 유가증권신고가 된'이라는 구절에서 미루어 알 수 있을 뿐 직접 말하는 구절이 없어 옮기지 않았다. 특수관계를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항 제3호" -/
  f2 : w.decreeBefore = some 17457
  /-- [s13] 원문: "주식의 양도일 후에 증권업협회에 유가증권신고가 된 이 사건 주식" -/
  f3 : w.form = .transfer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "시가가 불분명한 이 사건 주식" -/
  a1 : ∀ c, ¬ ComparableOk w c

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .transfer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro c hc
  simp [ComparableOk, model, World.base] at hc

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du8648
