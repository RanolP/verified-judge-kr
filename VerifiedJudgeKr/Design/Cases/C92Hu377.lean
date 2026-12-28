import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1992-10-27 선고 92후377 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1992-10-27_92후377.md` (sha256 `506f8b0d20e896a4…`).
문장 대장: `docs/design33/ledger/92후377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C92Hu377

namespace I1

/-!
## 쟁점 92후377-1 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지·반포되었다고 할 수 없다
[s18] 원문: "원심이 위 형식승인의뢰서를 반포된 간행물로 볼 수 없다고 판단한 것은 정당하고"

**미증명** (vocab_gap): 순환: 받은 회사가 비밀로 할 의무가 있다는 판단(w.confined, s17)을 받아야만 선다. 공개할 목적으로 만든 것이 아니어서 간행물이 아니라는 이유(s17)는 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 건 의장출원일(1987.4.18)" -/
  f1 : w.filed = some 19870418
  /-- [s17] 원문: "이전인 1987.2.23. 대우자동차주식회사에 제출하여" -/
  f2 : w.priorBeforeFiling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19870418
    priorBeforeFiling := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92후377-2 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지·반포되었다고 할 수 없다
[s25] 원문: "위 인정사실만으로 위 의장이 공지된 것이라거나 공연히 실시된 의장에 해당한다고 할 수 없다"

**미증명** (vocab_gap): 순환: 견본을 본 두 회사 직원들이 모두 비밀을 지킬 의무가 있다는 판단(w.confined, s25)을 받아야만 선다. 비밀에 준하여 관리하라는 지시가 있었다는 사실은 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 건 의장출원일(1987.4.18)" -/
  f1 : w.filed = some 19870418
  /-- [s25] 원문: "이 건 의장의 출원 이전에 심판청구인으로부터 인용의장의 제작도면과 함께 그 제품(견본)도 제출받았고" -/
  f2 : w.priorBeforeFiling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19870418
    priorBeforeFiling := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C92Hu377
