import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-12-10 선고 2015도11550 (상표법위반·저작권법위반·부정경쟁방지및영업비밀보호에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2015-12-10_2015도11550.md` (sha256 `734ba727ffd50d75…`).
문장 대장: `docs/copyright/ledger/2015도11550.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Do11550

namespace I1

/-!
## 쟁점 2015도11550-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s19] 원문: "피고인의 저작권 침해가 성립한다고 한 결론은 정당하고"

**미증명** (rule_gap): 캐릭터의 창작성이 다툼이다. "흔히 볼 수 있는 실제 토끼의 모습과는 구별되는 독특한 형상"과 "다른 저작자의 기존 작품과 구별할 수 있는 정도"는 창작성 판단 그 자체다. 모양([s10])에서 창작성을 끌어내는 규칙이 없다. 수입·무허락은 부분 증명.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토끼인형을 무단으로 수입하여" -/
  f1 : w.importedToDistribute
  /-- [s13] 원문: "토끼인형을 무단으로 수입하여" -/
  f2 : ¬ w.holderLicense

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .importation ∧ Unpermitted w .importation := by
  exact ⟨.importToDistribute hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    importedToDistribute := True
    holderLicense := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2015Do11550
