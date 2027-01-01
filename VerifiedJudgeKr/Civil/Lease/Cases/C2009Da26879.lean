import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2009-08-20 선고 2009다26879 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-08-20_2009다26879.md` (sha256 `074b409cbf85970b…`).
문장 대장: `docs/lease3/ledger/2009다26879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2009Da26879

namespace I1

/-!
## 쟁점 2009다26879-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "원심의 위와 같은 판단은 위 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: use_change_after_lien
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고들 및 선정자들과 제1심 공동피고들에게 각 임대하였고" -/
  f1 : w.leased = true
  /-- [s11] 원문: "이 사건 건물에 대한 등기부상 ‘건물내역’도 1층 교회, 2층 당구장, 3, 4층 다가구주택으로 변경등기한 사실" -/
  f2 : w.premises = .mixed
  /-- [s11] 원문: "채권최고액 392,000,000원의 근저당권설정계약을 체결하고" -/
  f3 : w.rival = .secured
  /-- [s11] 원문: "1999. 1. 28. 용도 변경 전의 이 사건 각 부동산 소유자인 소외인과 사이에 채권최고액 392,000,000원의 근저당권설정계약을 체결하고, 같은 달 30. 위와 같은 내용의 근저당권설정등기를 마친 사실" -/
  f4 : w.rivalDate = some 19990130
  /-- [s11] 원문: "이 사건 건물전체를 원룸 주택으로 개조하여 피고들 및 선정자들과 제1심 공동피고들에게 각 임대하였고" -/
  f5 : w.usedAsHome = true
  /-- [s11] 원문: "소외인은 위 근저당권설정등기를 마친 후 이 사건 건물전체를 원룸 주택으로 개조하여" -/
  f6 : w.convertedAfterLien = true

theorem holding (w : World) (hf : Findings w) : CoveredAfterConversion w := by
  exact ⟨⟨hf.f1, Or.inr (Or.inr hf.f5)⟩, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    premises := .mixed
    rival := .secured
    rivalDate := some 19990130
    usedAsHome := true
    convertedAfterLien := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2009Da26879
