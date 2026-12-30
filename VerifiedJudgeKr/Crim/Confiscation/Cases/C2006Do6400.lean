import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2006-12-08 선고 2006도6400 (사행행위등규제및처벌특례법위반·음반·비디오물및게임물에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2006-12-08_2006도6400.md` (sha256 `b0ea5e99776bf86d…`).
문장 대장: `docs/confisc48/ledger/2006도6400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2006Do6400

namespace I1

/-!
## 쟁점 2006도6400-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s8] 원문: "이 사건 게임기의 기판뿐만 아니라 본체도 몰수의 대상이 된다고 본 원심의 판단은 정당하고"

**미증명** (vocab_gap): 쟁점은 기판과 물리적으로 결합된 본체도 제공된 물건에 드는가이다. 결합되어야만 기능을 발휘한다는 사실(s7)을 옮길 어휘가 없고, 한 부분의 사용을 전체의 사용으로 보는 규칙도 없다. 본체가 범행에 사용되었다고 적으면 다툰 결론을 전제로 받는 것이 된다. 게임기의 소유와 현존(압수)을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제48조 제1항" -/
  f1 : w.basis = .code48
  /-- [s7] 원문: "서로 물리적으로 결합되어야만 비로소 그 기능을 발휘할 수 있는 기계로서" -/
  f2 : w.asset = some .tangible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2006Do6400
