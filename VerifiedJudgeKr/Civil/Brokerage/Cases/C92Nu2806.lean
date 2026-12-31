import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1992-11-10 선고 92누2806 (부동산중개업허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-11-10_92누2806.md` (sha256 `6aaf0b9fda85f184…`).
문장 대장: `docs/broker33/ledger/92누2806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C92Nu2806

namespace I1

/-!
## 쟁점 92누2806-1 — hold-out(사후 검증)

법원의 결론: 등록취소·업무정지 처분이 적법하다
[s8] 원문: "피고의 이 사건 처분은 적법하다고 판단하였는 바 기록에 비추어 원심의 위 사실인정과 판단은 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: false_renewal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부동산중개업법제22조 제1항 제2호 소정의 허위 기타 부정한 방법으로 중개업의 허가를 받은 경우" -/
  f1 : w.ground = some .falseRegistration
  /-- [s8] 원문: "사무소위치를 종전사무소 소재지로 한 허위의 신청을 하고 현장확인을 나온 오류1동 사무소직원에게는 조만간 신청서상의 사무소로 이전할 예정이니 그 장소에서 원고가 영업을 하고 있는 것처럼 복명처리 하여 달라고 부탁을 함으로써 피고에게 허위의 사실을 복명케 하여 이를 믿은 피고로부터 중개업허가갱신을 받은 사실" -/
  f2 : w.falseApplication = some true

theorem holding (w : World) (hf : Findings w) : GroundMet w := by
  simp only [GroundMet, hf.f1]
  exact hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .falseRegistration
    falseApplication := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C92Nu2806
