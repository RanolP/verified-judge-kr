import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1995-06-13 선고 95마500 (경매신청각하결정)

원문: precedent-kr `민사/대법원/대법원_1995-06-13_95마500.md` (sha256 `539d87d796f2f4ef…`).
문장 대장: `docs/mort360/ledger/95마500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C95Ma500

namespace I1

/-!
## 쟁점 95마500-1 — hold-out(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권을 대위할 수 없다
[s7] 원문: "신청외 회사를 대위하여 이 사건 부동산에 대하여 근저당권을 행사할 수 없다"

이 판결이 스스로 세운 법리로 증명함: mixed_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "채무자 소유의 제주시 (주소 생략) 다세대주택 3층 301호 85.40㎡에 관하여 제2순위 근저당권을 설정한 바 있었는데" -/
  f1 : w.ownerA = some .debtor
  /-- [s7] 원문: "그 공동담보로 신청외 1 소유(후에 신청외 2에게 소유권이 이전되었다)의" -/
  f2 : w.ownerB = some .surety
  /-- [s7] 원문: "그 공동담보로" -/
  f3 : w.jointLien = some true
  /-- [s7] 원문: "소유의 위 부동산에 대하여서만 근저당권을 실행하여 경매대금 전액을 선순위권자로서 배당받아 갔음" -/
  f4 : w.dist = some .sequential

theorem holding (w : World) (hf : Findings w) : ¬ JuniorReachesOther w := by
  exact not_reaches_of_debtor_surety hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownerA := some .debtor
    ownerB := some .surety
    jointLien := some true
    dist := some .sequential }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C95Ma500
