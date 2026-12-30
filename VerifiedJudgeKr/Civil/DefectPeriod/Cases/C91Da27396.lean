import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1991-12-10 선고 91다27396 (토지소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_1991-12-10_91다27396.md` (sha256 `20e18a1472ebff5d…`).
문장 대장: `docs/sale573/ledger/91다27396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C91Da27396

namespace I1

/-!
## 쟁점 91다27396-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s10] 원문: "달리 원고가 위 매매계약의 해제와 손해배상을 구하기 1년 이전에 이를 알았다고 볼 증거가 없다고 하여 이를 배척한 것은 정당한 것으로 수긍이 되며"

**미증명** (no_facts): 법원은 1989. 2. 27.에 이전할 수 없음이 확실하게 된 사실을 알았다고 인정하기에 부족하고, 해제와 손해배상을 구하기 1년 이전에 알았다고 볼 증거도 없다고 했을 뿐이다(증명책임에 따른 배척). 확실하게 안 날과 권리를 행사한 날의 인정이 없다. "1년 이전에 알지 못했다"는 판단을 그대로 전제로 받으면 결론을 되풀이하는 것이다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 후 위 각 건물은 대부분 국유지인 위 (주소 2 생략)대 450평방미터 지상에 건립된 것으로 밝혀진 사실" -/
  f1 : w.basis = some .partialRight
  /-- [s8] 원문: "원고는 1985.7.17. 피고로부터 원주시 (주소 1 생략) 답 2,097평방미터와 (주소 2 생략) 대 450평방미터의 각 일부 지상에 건립된 판시 주택 39.42평방미터 및 그 부속건물인 단층 돈사 129.93평방미터와 그 대지로 사용되고 있는 이 사건 토지를 대금 8,000,000원으로 정하여 매수한 사실" -/
  f2 : w.contracted = onDay 19850717
  /-- [s8] 원문: "위 매매계약 당시에는 당사자 모두 위 각 건물이 피고 소유의 위 (주소 1 생략) 답 2,097평방미터 지상에 건립된 것으로 알고" -/
  f3 : w.goodFaith = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이에 원고는 부득이 1989.2.27. 건물부지를 국가로부터 3년 간 임차하였으나" -/
  a1 : w.knew.by_ = some 19890227

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .partialRight
    contracted := onDay 19850717
    goodFaith := some true
    knew := ⟨none, some 19890227⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C91Da27396
