import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2008-11-27 선고 2008도7270 (특정범죄가중처벌등에관한법률위반(절도)·사기·사기미수·여신전문금융업법위반)

원문: precedent-kr `형사/대법원/대법원_2008-11-27_2008도7270.md` (sha256 `5c5e5fe83adeba6c…`).
문장 대장: `docs/jeop326/ledger/2008도7270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2008Do7270

namespace I1

/-!
## 쟁점 2008도7270-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s9] 원문: "위 조항으로 처벌받은 확정판결의 기판력은 그 판결확정 전에 범한 다른 절도범행에 대하여는 미치지 않는다고 봄이 상당하다"

**미증명** (other): 순환: 다툰 점이 바로 특정범죄가중법 제5조의4 제5항으로 처벌받은 확정판결을 상습범으로 처단된 것으로 볼 수 있는지다. "상습범으로 기소되어 처벌받은 경우라고 볼 수는 없으므로"(s9)를 convictedAsHabitual = false로 받으면 결론을 전제로 받게 된다. 처벌 조항이 제5조의4 제5항이라는 사실에서 상습범 처단이 아님을 끌어내는 어휘와 규칙이 없다. 두 범죄의 관계도 "설령 피고인에게 절도의 습벽이 인정되더라도"라는 가정으로만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 조항으로 처벌받은 확정판결" -/
  f1 : w.prior = some .judgment
  /-- [s9] 원문: "위 조항으로 처벌받은 확정판결" -/
  f2 : w.priorFinal = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2008Do7270
