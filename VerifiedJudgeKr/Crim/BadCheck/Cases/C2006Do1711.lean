import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2006-05-26 선고 2006도1711 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(사기)·횡령(일부인정된죄명:업무상횡령,업무상배임변경된죄명:업무상횡령)·배임(인정된죄명:상법위반)·사기·부정수표단속법위반·주차장법위반·무고)

원문: precedent-kr `형사/대법원/대법원_2006-05-26_2006도1711.md` (sha256 `c38e96f2f720eb21…`).
문장 대장: `docs/badcheck2/ledger/2006도1711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2006Do1711

namespace I1

/-!
## 쟁점 2006도1711-1 — 검증용(사후 검증)

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s24] 원문: "공소기각의 판결을 선고하지 않았다고 하여 거기에 무슨 잘못이 있다고 할 수 없다"

**미증명** (no_facts): 제권판결이 회수가 아니라는 것은 규칙에서 나온다. 그러나 이 수표들의 소지인이 처벌불원 의사를 표시하지 않았다는 사실 구절은 없고, 제권판결이 그 의사표시에도 해당하지 않는다는 것은 다툰 점에 대한 결론이라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제4항" -/
  f1 : w.barInForceAtRuling = some true
  /-- [s24] 원문: "제권판결이 선고된 수표들" -/
  f2 : w.recovery = some .nullified

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Recovered w := by
  simp [Recovered, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recovery := some .nullified }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도1711-2 — 검증용(사후 검증)

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s25] 원문: "이 부분 상고이유의 주장도 모두 받아들일 수 없다"

**미증명** (other): 순환: 확인서의 작성명의자가 소지인인지가 다툰 점이고, 판결문은 최종소지인이라고 볼 자료가 없다고만 한다. 이를 소지인이 아니라는 사실(wisher = notHolder)로 받으면 결론을 되풀이하고 구절보다 더 말하게 된다. 회수 여부를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제4항" -/
  f1 : w.barInForceAtRuling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C2006Do1711
