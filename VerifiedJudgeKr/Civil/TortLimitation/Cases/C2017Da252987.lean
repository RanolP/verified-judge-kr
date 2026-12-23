import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2017-12-05 선고 2017다252987 (손해배상(기)·부당이득금)

원문: precedent-kr `민사/대법원/대법원_2017-12-05_2017다252987_252994.md` (sha256 `cd350319324db006…`).
문장 대장: `docs/tort766/ledger/2017다252987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2017Da252987

namespace I2

/-!
## 쟁점 2017다252987-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): DefenseBarred w에는 장애 해소일(거래관계 종료일)과 권리행사일, 그리고 그 사이가 상당한 기간(Timely) 안이라는 점이 필요하다. 판결문에는 원고별 거래종료일도 소 제기일도 없고, 상당한 기간 안에 행사했다는 판단 구절도 없다. 법원은 '소멸시효는 위 거래종료일로부터 진행한다'는 원심 판단을 수긍했을 뿐이다(s21, s23). 또 원고들도 이 부분에 상고했다가 기각된 것이어서(s15, s31) 원고별로 시효 항변이 어떻게 되었는지는 판결문만으로 알 수 없다. 원고들이 2007. 1. 15.경 통지 이후 각 구입강제 행위가 있을 때마다 불법행위임을 인식했다는 판단(s21)은 행위마다 따로 생기는 손해에 관한 것이어서 knewOn 한 날짜로 옮길 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "그러한 사실상의 장애사유는 위 원고들이 피고와 거래관계가 종료한 날 해소되었다고 보아" -/
  a1 : ∃ d, w.barLiftedOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∃ d, ReliefOn w d := by
  obtain ⟨d, hd⟩ := ha.a1
  exact ⟨d, Or.inl hd⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barLiftedOn := fun d => d = 20100101 }

theorem consistent : Assessments model := by
  exact ⟨⟨20100101, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2017Da252987
