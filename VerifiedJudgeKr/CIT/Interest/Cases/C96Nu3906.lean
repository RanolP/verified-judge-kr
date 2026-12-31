import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-04-24 선고 96누3906 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-04-24_96누3906.md` (sha256 `ef66cb56a71e03bf…`).
문장 대장: `docs/cit28/ledger/96누3906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu3906

namespace I1

/-!
## 쟁점 96누3906-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s25] 원문: "건축물에 직접 사용하는 부속토지로서 비업무용 부동산에서 제외된다고 보아야 한다"

**미증명** (court_undetermined): 대법원은 부속토지로 쓴 부분 중 기준면적 초과분만 비업무용이라고 했을 뿐 그 면적과 기준면적을 정하지 않고 환송했다. "직접 사용하는 부속토지"를 판단 전제로 받으면 결론의 반복이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "현장사무실 및 인부숙소용 가건물을 건축하고" -/
  f1 : w.ground = .unused

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누3906-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "자재 야적장으로 사용한 부분은"

**미증명** (court_undetermined): 야적장으로 썼는지는 원심이 심리하지 않았고 대법원은 "원고 주장과 같이 사용하였다면"이라는 가정 아래 판단한 뒤 환송했다.
-/

end I2

namespace I3

/-!
## 쟁점 96누3906-3 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s22] 원문: "비업무용 부동산으로 본 원심판결에는 비업무용 부동산에 관한 법리오해의 위법이 있으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이로써 그 토지가 원고의 고유업무에 사용되었다고 할 수는 없다고 판단하였다" -/
  f1 : w.ground = .unused
  /-- [s20] 원문: "1986. 12. 1. 신문로구역 제1지구 재개발사업의 건물신축공사에 착공" -/
  f2 : w.constructionStart = some 19861201
  /-- [s20] 원문: "공사를 계속해 오다가 건물완공 전에" -/
  f3 : w.constructionContinued = true
  /-- [s21] 원문: "1990, 1991 각 사업연도" -/
  f4 : w.fiscalYear = some 1991
  /-- [s20] 원문: "원고가 취득할 건물의 용도를 원고의 사옥으로 결정하고" -/
  f5 : w.constructionForBusiness = true

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.2.2.2.2.1 ⟨hf.f1, hf.f5, hf.f3, 19861201, 1991, hf.f2, hf.f4, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused
    constructionStart := some 19861201
    constructionContinued := true
    constructionForBusiness := true
    fiscalYear := some 1991 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 96누3906-4 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s11] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (rule_gap): 남는 다툼은 재개발조합 참여·사업 제공이 "직접 사용"인지인데 이를 가르는 규칙이 없고, "직접 사용한 것이라고 볼 수는 없다"(s10)를 판단 전제로 받으면 결론의 반복이다. 정당한 사유 부분(s29)은 제외사유 배척이라 본문 요건 증명에 쓰이지 않는다.
-/

end I4

end VJK.CIT.Interest.Cases.C96Nu3906
