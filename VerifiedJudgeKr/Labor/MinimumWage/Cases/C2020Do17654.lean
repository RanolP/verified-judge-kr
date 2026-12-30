import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2021-02-25 선고 2020도17654 (근로기준법위반ㆍ근로자퇴직급여보장법위반ㆍ최저임금법위반)

원문: precedent-kr `형사/대법원/대법원_2021-02-25_2020도17654.md` (sha256 `65b1c40f8935f9f5…`).
문장 대장: `docs/minwage6/ledger/2020도17654.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2020Do17654

namespace I1

/-!
## 쟁점 2020도17654-1 — 검증용(사후 검증)

법원의 결론: 최저임금법 제28조 제1항(미달 지급) 위반죄가 성립한다
[s9] 원문: "최저임금법 위반죄에서의 근로자성 판단에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 근로자성(w.worker)이 다툰 점 자체이고, 이 영역의 규칙에는 지휘·감독 등의 사실에서 근로자성을 끌어내는 법리가 없다. 지급액·근로시간·적용 최저임금액도 판결문에 없어 미달을 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피해근로자들의 웨딩플래너로서의 주요 업무" -/
  f1 : w.taxi = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2020Do17654
