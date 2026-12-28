import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2001-02-23 선고 99후1768 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2001-02-23_99후1768.md` (sha256 `fa75453ab4cb7f05…`).
문장 대장: `docs/design33/ledger/99후1768.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C99Hu1768

namespace I1

/-!
## 쟁점 99후1768-1 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지·반포되었다고 할 수 없다
[s16] 원문: "이 사건 등록의장이 그 출원 전에 공지되었다고 보기 어렵고"

**미증명** (vocab_gap): 순환: 계열사와 그 직원들이 비밀로 하여야 할 관계에 있다는 판단(w.confined, s14·s15)이 바로 다툰 점인데, 이것을 받아야만 선다. 개발 단계에서 보여 주었다는 사정은 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1995. 2. 16. 이 사건 등록의장에 관한 등록출원을 하여" -/
  f1 : w.filed = some 19950216
  /-- [s9] 원문: "1994년 9월경 이러한 완제품 샘플을 가지고" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s9] 원문: "이 사건 등록의장과 동일한 완제품 샘플을 만들었고" -/
  f3 : w.sameShape = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19950216
    priorBeforeFiling := some true
    sameShape := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C99Hu1768
