import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-05-27 선고 2010다10276 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2010-05-27_2010다10276.md` (sha256 `a5a20a5310c4a50c…`).
원심: 서울남부지방법원 2009-12-10 선고 2009나7941, precedent-kr `민사/하급심/서울남부지방법원_2009-12-10_2009나7941.md` (sha256 `149561ac5a9c5867…`).
제1심: 서울남부지방법원 2009-07-17 선고 2009가단18711, precedent-kr `민사/하급심/서울남부지방법원_2009-07-17_2009가단18711.md` (sha256 `d21adf669852f68d…`).
문장 대장: `docs/lease3/ledger/2010다10276.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da10276

namespace I1

/-!
## 쟁점 2010다10276-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: claim_assignee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 임차인 소외인으로부터 임대차보증금반환채권을 양수한 일반 금전채권자에 불과할 뿐" -/
  f1 : w.leased = true
  /-- [s12] 원문: "서울 양천구 (동 및 지번 생략) ○○마을 3단지아파트 301동 102호(이하 ‘이 사건 부동산’라고 한다)" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "서울 양천구 (동 및 지번 생략) ○○마을 3단지아파트 301동 102호(이하 ‘이 사건 부동산’라고 한다)" -/
  f3 : w.site = some .seoul
  /-- [s12] 원문: "원고는 임차인 소외인으로부터 임대차보증금반환채권을 양수한 일반 금전채권자에 불과할 뿐" -/
  f4 : ∃ d : Nat, w.claimAssignedOn = some d
  /-- [제1심 서울남부지방법원 2009-07-17 선고 2009가단18711 · b19] 원문: "나. 원고는 2004. 6. 14."
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(다툼 없는 사실 포함)이고 원심이 제1심 이유를 인용했다(a12~a18). 상고이유는 채권양수인이 우선변제권을 행사할 수 있는지만 다투었다. b19~b21은 한 문장이 줄바꿈으로 나뉜 것이다("원고는 2004. 6. 14. … 소외 1로부터 … 반환채권을 양도받았고"). -/
  f5 : ∀ d : Nat, w.claimAssignedOn = some d → d = 20040614

theorem holding (w : World) (hf : Findings w) : PriBarred w := by
  obtain ⟨d, hd⟩ := hf.f4
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨d, hd, by rw [hf.f5 d hd]; decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .seoul
    claimAssignedOn := some 20040614 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da10276
