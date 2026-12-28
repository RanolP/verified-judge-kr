import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2000-03-14 선고 99도4923 (특정경제범죄가중처벌등에관한법률위반(횡령·배임)·부정수표단속법위반·특정범죄가중처벌등에관한법률위반(뇌물)·뇌물수수·뇌물공여·사기·배임수재·배임증재)

원문: precedent-kr `형사/대법원/대법원_2000-03-14_99도4923.md` (sha256 `094ccf15d7f70f5f…`).
문장 대장: `docs/badcheck2/ledger/99도4923.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C99Do4923

namespace I1

/-!
## 쟁점 99도4923-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s29] 원문: "원심이 위 피고인의 행위가 부정수표단속법위반죄에 해당한다고 판단한 조치는 정당하고"

**미증명** (other): 순환: 다툰 점이 발행 당시의 예견(당좌예금의 확보책 유무)인데, 자금사정이 파탄상태였다는 사정에서 예견을 끌어내는 규칙이 없고 법원의 판단을 받으면 결론을 되풀이한다. 제시일·지급거절 사유의 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s29] 원문: "피고인 1이 이 사건 당좌수표를 발행함에 있어" -/
  f2 : w.act = some .delivered
  /-- [s29] 원문: "피고인 1이 이 사건 당좌수표를 발행함에 있어" -/
  f3 : w.role = some .issuer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f3], hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    act := some .delivered
    role := some .issuer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C99Do4923
