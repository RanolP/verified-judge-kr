import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2024-06-17 선고 2024도4234 (특정경제범죄가중처벌등에관한법률위반(사기)·정보통신망이용촉진및정보보호등에관한법률위반(정보통신망침해등)·업무방해)

원문: precedent-kr `형사/대법원/대법원_2024-06-17_2024도4234.md` (sha256 `74b9e56dfe0a1442…`).
문장 대장: `docs/confisc48/ledger/2024도4234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2024Do4234

namespace I1

/-!
## 쟁점 2024도4234-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s13] 원문: "같은 법 제8조 제1항, 제10조 제1항에 따라 추징의 대상이 되고"

**미증명** (no_facts): 정보통신망침해등죄와 업무방해죄가 중대범죄에 드는 근거(별표, 또는 법정형과 행위일)를 말하는 구절이 없고, 몰수할 수 없는 때와 금액 특정의 구절도 없다. 범죄피해재산이라는 이유로 막히지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "같은 법 제8조 제1항, 제10조 제1항에 따라" -/
  f1 : w.basis = .poca
  /-- [s12] 원문: "이 사건 공소사실을 모두 유죄로 판단하면서도" -/
  f2 : w.crimeFact = some .convicted
  /-- [s14] 원문: "피고인이 이 사건 각 범행으로 취득한 게임 아이템" -/
  f3 : w.link = some .acquired
  /-- [s13] 원문: "(정보통신망침해등)죄 및 업무방해죄에 의하여 생긴 재산" -/
  f4 : w.sourceCrime = some .other

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NexusOk w ∧ ¬ VictimBar w := by
  exact ⟨Or.inl hf.f2, by simp [VictimBar, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeFact := some .convicted
    link := some .acquired
    sourceCrime := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2024Do4234
