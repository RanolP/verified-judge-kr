import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2021-10-14 선고 2021다240851 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2021-10-14_2021다240851.md` (sha256 `d2215cd356d80950…`).
문장 대장: `docs/mort360/ledger/2021다240851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2021Da240851

namespace I1

/-!
## 쟁점 2021다240851-1 — 검증용(사후 검증)

법원의 결론: 지연배상 1년분 제한이 걸리지 않는다
[s37] 원문: "민법 제360조 단서는 근저당권에 적용되지 않으므로 근저당권의 피담보채권 중 지연손해금도 근저당권의 채권최고액 한도에서 전액 담보된다"

이 판결이 스스로 세운 법리로 증명함: year_keun, year_keun_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채권최고액 18억 원인 근저당권(이하 ‘이 사건 근저당권’이라 한다)을 설정하였다" -/
  f1 : w.kind = some .keun
  /-- [s10] 원문: "채권최고액 18억 원" -/
  f2 : w.maxAmount = some 1800000000
  /-- [s17] 원문: "원고는 한국고벨에 대한 공익채권자로서" -/
  f3 : w.party = some .creditor

theorem holding (w : World) (hf : Findings w) : ¬ YearCap w ∧ ∀ day, ¬ DelayUnsecured w day := by
  have h : ¬ YearCap w := by
    rintro ⟨h | ⟨h, _⟩, _⟩ <;> (rw [hf.f1] at h; cases h)
  exact ⟨h, fun _ hd => h hd.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 1800000000
    party := some .creditor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2021Da240851
