import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-12-10 선고 2020다205455 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2020-12-10_2020다205455.md` (sha256 `f7c3ca4d20413584…`).
문장 대장: `docs/tort766/ledger/2020다205455.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da205455

namespace I2

/-!
## 쟁점 2020다205455-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "민법 제766조 제1항의 단기소멸시효는 완성되지 않았다고 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: finding_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 소는 2013. 6. 18. 제기된 사실" -/
  f1 : w.claimDate = some 20130618
  /-- [s18] 원문: "과거사정리위원회는 2010. 6. 30. “1970년대 유신정권의 경제개발 과정에서 국가기관이 노조의 설립과 활동을 방해하고, 이른바 ‘블랙리스트’를 작성·관리하면서 해직된 노동조합 간부 및 조합원의 재취업을 막는 등의 중대한 인권침해 행위가 있었다.”라는 취지의 진실규명결정(이하 ‘이 사건 진실규명결정’이라고 한다)을 한 사실" -/
  f2 : w.findingOn = some 20100630

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨20130618, hf.f1, not_done_of_unknown (n := 20100630) (fun e he => .findingPending _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130618
    findingOn := some 20100630 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da205455
