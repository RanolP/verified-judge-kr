import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2011-10-13 선고 2011다10266 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-10-13_2011다10266.md` (sha256 `4fdb1811180a973e…`).
문장 대장: `docs/sale573/ledger/2011다10266.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2011Da10266

namespace I1

/-!
## 쟁점 2011다10266-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s11] 원문: "원고의 하자담보책임에 기한 손해배상청구권은 이 사건 소 제기 이전에 이미 소멸시효 완성으로 소멸되었다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: prescription_parallel
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 이 사건 하자담보에 기한 손해배상청구권" -/
  f1 : w.basis = some .saleDefect
  /-- [s11] 원문: "이 사건 부동산을 인도받았을 것으로 보이는 1998. 9. 14. 내지 1998. 10. 16." -/
  f2 : w.delivered = ⟨some 19980914, some 19981016⟩
  /-- [s10] 원문: "2006. 8. 17.과 2006. 8. 23. 및 2006. 8. 31. 총 3회에 걸쳐 소외 회사 및 망인에게 이 사건 폐기물의 발견 사실과 피고 회사 및 망인이 위 폐기물을 처리하여 줄 것과 미처리 시 손해배상을 청구할 예정이라는 내용의 내용증명우편을 발송한 사실" -/
  f3 : w.demanded.by_ = some 20060831
  /-- [s11] 원문: "2009. 8. 7.에서야 소외 회사 및 나머지 피고들에게 이를 구하는 이 사건 소를 제기하였음이 기록상 분명하므로" -/
  f4 : w.sued = onDay 20090807

theorem holding (w : World) (hf : Findings w) : Prescribed w := by
  have _ := hf.f3
  exact ⟨Or.inl hf.f1, 19981016, by simp [hf.f2], by decide, Or.inl ⟨20090807, by simp [hf.f4, onDay], by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    delivered := ⟨some 19980914, some 19981016⟩
    demanded := ⟨none, some 20060831⟩
    sued := onDay 20090807 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2011Da10266
