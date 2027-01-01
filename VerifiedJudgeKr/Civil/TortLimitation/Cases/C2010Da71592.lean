import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-12-09 선고 2010다71592 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-12-09_2010다71592.md` (sha256 `e307ae8e42de7372…`).
문장 대장: `docs/tort766/ledger/2010다71592.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da71592

namespace I1

/-!
## 쟁점 2010다71592-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "이러한 원심판결에는 단기소멸시효의 기산점에 관한 법리를 오해하여 판결 결과에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: counter_prosecution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "2008. 3. 12. 이 사건 소가 제기되었으므로" -/
  f1 : w.claimDate = some 20080312
  /-- [s10] 원문: "원고가 이 사건 폭행으로 인한 손해배상청구를 한다는 것은" -/
  f2 : w.basis = .tort
  /-- [s10] 원문: "원고가 2005. 5. 25. ○○지구대 소속 소외 1, 소외 2 등 경찰관들을 폭행죄로 고소하였으나 오히려 2005. 10. 13. 원고가 무고죄로 기소된 사실, 원고는 2005. 5. 16. 징역 10월의 실형을 선고받았다가(서울중앙지방법원 2005고단5739 판결) 2007. 7. 25. 무죄판결(같은 법원 2006노1427 판결)을, 2007. 10. 11. 상고기각판결(대법원 2007도6560 판결)을 각 선고받은 사실" -/
  f3 : ∃ x, w.counterAcquittedOn = some x ∧ 20070725 ≤ x

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  obtain ⟨x, hx, hle⟩ := hf.f3
  exact ⟨20080312, hf.f1, not_done_of_unknown (n := x) (fun e he => .counterProsecuted x hx he) (le_addYears_of_le hle (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20080312
    counterAcquittedOn := some 20071011 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨20071011, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da71592
