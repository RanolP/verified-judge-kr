# nts45 `From1995` 독립 검토

- 대상: 커밋 `f1ca3332976fa1a0a7f7d608b826e6c74b756873`의 `VerifiedJudgeKr/NTS/Refund/Rules.lean` `From1995`와 nts45 대장.
- 방법: 부칙·법인세법·상증법은 legalize-kr의 해당 시점 커밋 원문, 판결은 precedent-kr 원문과 대장의 판례내용 문장을 읽었다. 고친 쪽의 설명은 근거로 쓰지 않았다. 규칙과 대장은 고치지 않았다. 사람 검토 전이다.

## 판정 요약

| # | 항목 | 판정 |
|---|---|---|
| 2 | 1995-01-01 조건은 과세기간 개시일 기준인가 | **맞음** |
| 3 | 개시일·종료일·연도·없음의 경계에서 당시 법과 반대되는 결론이 서는가 | **틀림** (날짜를 모르면 부정이 섬. 좁은 긍정 반례 2종) |
| 4 | 상속세·증여세를 막아 부정이 잘못 서는가 | **틀림** |
| 5 | 증명·부분 증명의 날짜 전제가 판결문과 맞는가 | **맞음** |

지금 nts45의 증명 20건·부분 증명 15건 가운데 결론이 틀린 것은 찾지 못했다. 대장의 증명 항과 `Cases`의 Lean에는 `From1995`를 쓰는 곳이 없다. 아래 "틀림"은 규칙의 틀림이다.

## 2. 개시일 기준: 맞음

- 법률 제4810호(1994-12-22) 부칙 제1조: 1995-01-01 시행. 제5조: "제45조의2의 개정규정은 이 법 시행후 최초로 개시되는 과세기간분부터 적용한다." (`kr/국세기본법/법률.md`, 커밋 `48c73483edf`)
- 영 부칙 제14473호(1994-12-31) ②: "제25조의2의 개정규정은 이 영 시행 후 최초로 발생하는 후발적 사유분부터". 시행령 사유의 발생 시점에 관한 것이고 법 제45조의2의 적용 과세기간을 정하지 않는다. (`kr/국세기본법/시행령.md`, `d544e24dbec`)

## 3. 경계 시험: 틀림

| 입력 | 1994-12-31 | 1995-01-01 | 1995-12-30 | 1995-12-31 |
|---|---|---|---|---|
| 개시일만 | 거짓 | 참 | 참 | 참 |
| 종료일만, 법인세 | 거짓 | 거짓 | 거짓 | 참 |
| 종료일만, `.other` | 거짓 | 거짓 | 거짓 | 거짓 (연도 1995 이상을 더하면 참) |

귀속연도만: 1994 거짓, 1995 참. 아무것도 없음: 거짓. 개시일이 있는 줄은 부칙과 맞는다.

### 3-1. 날짜를 모르면 부정이 선다 (틀림, 가장 넓다)

`From1995`는 `OrdinaryOk`·`SubsequentOk`의 요건이라, 과세기간이 적혀 있지 않으면 `¬ Lawful`이 증명된다. 아래 `T1`은 법정신고기한 2010. 3. 31., 청구 2010. 6. 1.인 World다. 같은 World에 연도 2009만 더하면 `OrdinaryOk`가 선다(`T1'`). 당시 법으로는 적법할 수 있는 청구를 "모른다"가 아니라 "적법하지 않다"로 결론짓는다. 종료일만 있고 법인세가 아닌 경우(종료일 2010. 3. 31.도 거짓)와, 종료일만 1995-01-01~12-30인 법인세(1995-01-01 개시일 수 있음)도 같다. 앞 검토의 3번(날짜를 모를 때 부정이 서지 않음)은 이번 고침 뒤에는 성립하지 않는다.

### 3-2. 종료일만 있는 법인세 (좁게 틀림)

- 1995년 법인세법(1994-12-22 개정, `74b29fdc44b`) 제5조 제1항 단서에 "그 기간은 1년을 초과하지 못한다"가 **있었다**.
- 그러나 같은 법 제6조 제6항은 사업연도를 변경할 때 종전 개시일부터 변경 개시일 전날까지가 1월 미만이면 "변경한 사업연도에 이를 포함한다"고 한다. 이때 한 사업연도가 1년을 넘는다. 예: 1994-12-15~1995-12-31. 개시일이 1995년 전인데, 종료일만 적으면 `From1995`가 참이다.
- 청산소득에 대한 법인세의 기간은 확인 못 함.

### 3-3. 귀속연도만 1995 (좁게 틀림)

사업연도를 끝나는 해로 부르는 판결이 있다. 대법원 98두7350 "1988 사업연도(1987. 7. 1.∼1988. 6. 30.)", 부산지방법원 99구2048 "1994 사업연도(1993. 10. 1.∼1994. 9. 30.)". 같은 방식의 "1995 사업연도"는 1994년에 개시하는데 `taxYear := 1995`만 적으면 참이다. 반대로 시작 해로 부르는 판결도 있어 연도만으로는 정할 수 없다. nts45의 증명·부분 증명에는 `taxYear = 1995`가 없다.

## 4. 상속세·증여세: 틀림

`levy`가 `inheritanceOrGift`·`nominalTrustGift`·`inheritanceOfGift`면 다른 사실이 무엇이든 `¬ Lawful`이 증명된다(`T3`). 당시 법과 반대다.

- 대법원 2008두10133(2010. 12. 9.): 1997. 9. 13. 상속개시분의 **상속세**에 관하여, 연대보증채무가 판결로 확정된 것이 구 국세기본법 제45조의2 제2항 제1호의 후발적 경정청구사유라고 하고 파기환송했다(s15, s16). 대장 모델에 세목을 상속세로 적으면 `Ground`는 서는데 `¬ SubsequentOk`가 증명된다(`T4`).
- 대법원 2012두12822(2014. 6. 26.): 상속세 증액경정처분일에 3년의 경정청구기간이 남아 있었다고 했다(s22).
- 대법원 2002두9261(2004. 8. 16.): 상속세 감액경정청구 거부처분에서 구 제45조의2 제1항을 적용했다(s8, s10).
- 증여세도 같다. 2012두8151은 사해행위취소 판결이 사유가 아니라고 했을 뿐인데, 규칙은 다른 사유의 증여세 청구까지 모두 부정한다.
- `Ground1`의 `.fraudRevocation` 갈래는 `.inheritanceOrGift`에 사유가 설 수 있게 두었는데 `From1995`가 늘 거짓이라 어긋난다.
- 1994·1995년 경계의 상속·증여에 어느 시점을 기준으로 할지는 확인 못 함(과세기간이 없다).

### 상속세 사건인데 세목이 `.other`인 대장

nts45 대장의 판례내용에서 "상속세·증여세"가 나오는 사건은 5건이다. 2012두8151(`nominalTrustGift`)과 2014두46485(`inheritanceOfGift`)는 적혀 있다. 나머지 3건은 판결문상 상속세 사건인데 `levy`가 없어 `.other`다.

| 쟁점 | 상태 | 판결문 | 세목을 바로 적으면 |
|---|---|---|---|
| 2008두10133-1 | 증명 `Ground w` | 상속세 경정거부(s12, s21) | 증명은 남지만 같은 사실의 `SubsequentOk`가 부정됨 |
| 2012두12822-1 | 미증명 | 상속세(s22) | 긍정이 설 수 없음 |
| 2002두9261-1 | 미증명 | 상속세(s8) | 긍정이 설 수 없음 |

## 5. 날짜 전제: 맞음

날짜나 연도를 적은 전제가 있는 증명 12건과 부분 증명 10건을 확인했다. 값이 인용 문구와 맞고, 뜻이 인용만으로 분명하지 않은 것은 문장 전체를 읽었다. 판례내용(s) 출처 인용(세목 인용 포함) 53개는 precedent-kr 원본 파일에도 있다(공백 무시). 하급심(b) 출처 2007두18284는 대장 문장으로 확인했다. `increaseDate = none` 3건(2009두20274, 2009두23587, 2015두36003)은 원본에 "증액경정·증액결정"이 없다.

- 증명: 2006두10023-1, 2008두10133-1, 2009두20274-1, 2009두23587-1, 2011두16971-1, 2011두4855-1·-2, 2012두8151-1, 2012두8885-1, 2014두45246-1, 2014두5514-1, 2017두41740-1
- 부분 증명: 2007두18284-1, 2009두22379-1, 2015두36003-1, 2015두55134-1, 2017두38119-1, 2017두38812-1·-2, 2017두73068-1, 2018두30471-1, 2021두39997-1

2009두20274-1의 청구일 2007. 8. 2.와 2009두23587-1의 2007. 4. 20.은 파기된 원심을 옮긴 문장(s10, s11)에 있다. 파기 사유는 기간의 기산일이고 청구일 자체는 다툼이 아니다.

## 사람이 정할 것

- 날짜를 모를 때 부정이 서지 않게 하는 방법. 긍정에는 `From1995`, 부정에는 "1995년 전임이 확인됨"을 따로 두는 것이 한 방법이다(컴파일하지 않음).
- 상속세·증여세의 배제를 풀고 상속개시일·증여일 필드를 둘지.
- 3건의 `levy`를 적을지. 배제를 풀기 전에 적으면 부정이 선다.

## 재현 코드

`Basic`, `NTS/Refund/Rules`, `NTS/Refund/Cases`를 빌드한 뒤(전체 빌드 안 함, `LEAN_NUM_THREADS=2`) `lake env lean -j2`로 아래가 오류 없이 컴파일됐다. 사건 파일의 `holding`은 20개, `partial_holding`은 15개다.

```lean
import VerifiedJudgeKr.NTS.Refund.Rules
open VJK VJK.NTS.Refund

def w0 : World := { World.base with filing := some .onTime, due := some 20100331, claimDate := some 20100601 }
theorem T1 : ¬ Lawful w0 := by
  apply not_lawful <;> intro h <;> exact absurd h.2.2.2 (by simp [From1995, w0, World.base])
theorem T1' : OrdinaryOk { w0 with taxYear := some 2009 } := by
  refine ⟨Or.inl ?_, ?_, ?_, by simp [From1995, w0, World.base]⟩
  · simp [Filer1, w0, World.base]
  · simp [SubjectCovered, w0, World.base]
  · exact ⟨20100331, 20100601, Or.inr ⟨rfl, rfl⟩, rfl, Or.inl ⟨by simp [ProvisoApplies, w0, World.base], Or.inl (by decide)⟩⟩

example : ¬ From1995 { World.base with periodStart := some 19941231 } := by simp [From1995, World.base]
example : From1995 { World.base with periodStart := some 19950101 } := by simp [From1995, World.base]
example : From1995 { World.base with periodStart := some 19951230 } := by simp [From1995, World.base]
example : From1995 { World.base with periodStart := some 19951231 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with levy := .corporate, periodEnd := some 19941231 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with levy := .corporate, periodEnd := some 19950101 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with levy := .corporate, periodEnd := some 19951230 } := by simp [From1995, World.base]
example : From1995 { World.base with levy := .corporate, periodEnd := some 19951231 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 19951231 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 20100331 } := by simp [From1995, World.base]
example : From1995 { World.base with periodEnd := some 19951231, taxYear := some 1995 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with taxYear := some 1994 } := by simp [From1995, World.base]
example : From1995 { World.base with taxYear := some 1995 } := by simp [From1995, World.base]
example : ¬ From1995 World.base := by simp [From1995, World.base]
/- 상속세 -/
def inh : World := { World.base with levy := .inheritanceOrGift, filing := some .onTime, due := some 20100930, claimDate := some 20101101, taxYear := some 2010, periodStart := some 20100301 }
theorem T2 : ¬ Lawful inh := by
  apply not_lawful <;> intro h <;> exact absurd h.2.2.2 (by simp [From1995, inh, World.base])

/- T3: 세목이 상속세·증여세면 다른 사실과 관계없이 부정이 선다. -/
theorem T3 (w : World) (h : w.levy = .inheritanceOrGift ∨ w.levy = .nominalTrustGift ∨ w.levy = .inheritanceOfGift) :
    ¬ Lawful w := by
  have hn : ¬ From1995 w := fun f => by
    rcases h with h | h | h
    · exact f.2.2.1 h
    · exact f.1 h
    · exact f.2.1 h
  exact not_lawful w (fun o => hn o.2.2.2) (fun s => hn s.2.2.2)

/- T4: 2008두10133의 대장 모델. 세목을 상속세로 적어도 사유는 서지만 청구는 부정된다. -/
def m2008 : World := { World.base with event := .ruling .judgment, eventDate := some 20040913, determined := true, aboutBasis := True, fixedOtherwise := True, levy := .inheritanceOrGift }
example : Ground m2008 := by
  simp [Ground, Ground1, FixedOtherwise, m2008, World.base]
example : ¬ SubsequentOk m2008 := fun s => T3 m2008 (Or.inl rfl) (Or.inr s)

/- 종료일만, `.other`의 나머지 세 날짜 -/
example : ¬ From1995 { World.base with periodEnd := some 19941231 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 19950101 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 19951230 } := by simp [From1995, World.base]
```
