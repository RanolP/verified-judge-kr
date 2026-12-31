import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-01-18 선고 2005다65579 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-01-18_2005다65579.md` (sha256 `6ec1bf192149cf81…`).
원심: 서울고등법원 2005-10-14 선고 2005나1096, precedent-kr `민사/하급심/서울고등법원_2005-10-14_2005나1096.md` (sha256 `e6bb8565dd228ac1…`).
문장 대장: `docs/tort766/ledger/2005다65579.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da65579

namespace I1

/-!
## 쟁점 2005다65579-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s25] 원문: "위 피고들의 소멸시효 항변을 배척한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 소 제기일임이 기록상 명백한 2002. 12. 7." -/
  f1 : w.claimDate = some 20021207

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "1999. 12. 7. 이전에 피고 1, 피고 4가 대우자동차의 제26기 재무제표에 대한 분식회계에 가담한 사실을 원고가 알았다고 볼 자료가 없다고 판단하여" -/
  a1 : ∀ d, w.knewWrongdoer d → 19991207 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  refine ⟨20021207, hf.f1, not_done_of_unknown (n := 19991207) (fun e he => ?_) (by decide)⟩
  exact .wrongdoerUnknown (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20021207
    knewWrongdoer := fun d => 20000918 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨fun d hd => ?_⟩⟩
  exact Nat.le_trans (by decide) hd

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005다65579-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "피고 2, 피고 3, 피고 5의 주장을 배척한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 소 제기일임이 기록상 명백한 2002. 12. 7." -/
  f1 : w.claimDate = some 20021207
  /-- [원심 서울고등법원 2005-10-14 선고 2005나1096 · a168] 원문: "상법 제401조 제1항에 기한 것임은 앞서 본 바와 같은바"
  상급심이 수긍함: [s23] "원심이 같은 취지에서 상법 제401조에 기한 이사의 제3자에 대한 손해배상책임은 민법 제766조 제1항의 단기소멸시효가 적용되어야 한다는 피고 2, 피고 3, 피고 5의 주장을 배척한 것은 정당하고" -/
  f2 : w.basis = .directorThirdParty

theorem holding (w : World) (hf : Findings w) : ¬ ShortLapsed w := by
  exact not_short_of_basis w (by simp [hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .directorThirdParty
    claimDate := some 20021207 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2005Da65579
