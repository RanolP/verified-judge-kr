import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2013-03-28 선고 2010도8467 (컴퓨터프로그램보호법위반)

원문: precedent-kr `형사/대법원/대법원_2013-03-28_2010도8467.md` (sha256 `5bebecbefd911762…`).
문장 대장: `docs/copyright/ledger/2010도8467.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Do8467

namespace I1

/-!
## 쟁점 2010도8467-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s15] 원문: "프로그램저작권을 침해하였다고 판단한 것은 정당하므로"

**미증명** (rule_gap): 리습 파일의 창작성·실질적 유사성 판단이 필요하다. "유사도가 매우 높"다는 사정만으로 침해를 끌어내는 일반 법리가 판결문에 없다([s10]은 창작적 표현만 대비하라는 법리).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "그러한 리습 파일을 복제·배포함으로써" -/
  f1 : w.copiedAndDistributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .reproduction ∧ Uses w .distribution := by
  exact ⟨.copied hf.f1, .distributed hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도8467-2 — 보정용

법원의 결론: 결론 없음
[s21] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 창작성 있는 부분을 가려 대비하라고 파기환송하였다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "엘콘플랜 프로그램의 심볼파일들 중 상당 부분은 그 전부터 시중에서 판매되던 다른 유사 프로그램의 심볼파일과 동일·유사" -/
  a1 : w.partsInEarlierWorks

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010도8467-3 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s24] 원문: "이 사건 각 폰트파일의 프로그램저작권을 침해한 것이 된다"

**미증명** (no_facts): 사용 기능이 없어도 복제·배포가 침해라는 점은 부분 증명된다. 허락이 없었다는 사실이 판결문 문장에 따로 없고 다툼 없음으로도 적혀 있지 않다. 고소권(권리자) 문제는 별도 쟁점이다. 빠진 사실: 해당 복제·배포에 허락이 없었다는 사실 구절.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "세 개의 폰트파일(이하 ‘이 사건 각 폰트파일’이라 한다)을 복제하여 이를 배포한 사실이 인정" -/
  f1 : w.copiedAndDistributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .reproduction ∧ Uses w .distribution := by
  exact ⟨.copied hf.f1, .distributed hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2010도8467-4 — 보정용

법원의 결론: 결론 없음
[s33] 원문: "필요한 심리를 다하지 아니한 위법이 있다"

**미증명** (court_undetermined): 고소인의 권원을 심리하라고 파기환송하였다.
-/

end I4

end VJK.Copyright.Ledger.Cases.C2010Do8467
