# traffic3 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/Crim/TrafficAccident/Rules.lean`, 어휘 목록: `docs/traffic3/rules.json`. 사람 검토 전이다.

## 결론 술어

조문 구조대로 본문 요건과 단서를 나눴다.

| 술어 | 뜻 | 쓰는 곳 |
|---|---|---|
| `Art3Body` = `Covered ∧ Consented` | 제3조 제2항 본문 | |
| `Art4Body` = `Covered ∧ Insured` | 제4조 제1항 본문 | |
| `Excluded3`, `Excluded4` | 제3조 제2항 단서, 제4조 제1항 단서 각 호 | |
| `Prosecutable w` | 각 본문 요건이 차면 그 단서에 해당한다 | lawful |
| `Excluded3 w` | 제3조 제2항 단서 해당(두 특례 모두 배제) | lawful |
| `BarredStrict w` | 본문 요건 + 단서 사유가 하나도 없음(조문 그대로) | unlawful. 판결문만으로는 거의 증명할 수 없다 |
| `Barred w` | 본문 요건 + 공소사실·판결이 문제 삼은 단서 사유(`raised`)가 모두 불해당 | unlawful의 기본 목표 |
| `RaisedGroundsFail w`, `Consented w`, `Insured w` | 요건 하나(약한 목표) | 법원이 그 요건만 판단한 unlawful 쟁점 |
| `¬ Consented w`, `¬ Insured w`, `AnyClauseAct w` | 요건 하나(약한 목표) | 법원이 그 요건만 판단한 lawful 쟁점 |

- 단서 사유가 "없다"는 것은 전제할 수 없다. 그래서 `Barred`는 `raised`에 든 사유만 본다(공소장이 든 호의 범위에서 심판한다는 91도2674).
  `raised = none`(판결문 전체에 단서 사유 언급 없음, `src: "whole"`)이면 `Barred`는 본문 요건만 요구한다.
- `Prosecutable`은 `prosecutable_of_excluded3`, `prosecutable_of_not_covered`, `prosecutable_of_neither`,
  `prosecutable_of_no_consent_excluded4`로 만든다.

## 옛 Bool 입력이 바뀐 것

| 옛 입력 | 새 구조 |
|---|---|
| `date`(없으면 선고일) | 원자 사실 `accidentDate : Option Date`. 선고일로 대신하지 않는다. `lawBefore`(판결문의 "제n호로 개정되기 전" 표기)와 함께 `Since`로 호별 적용 여부를 정한다 |
| `item` | `raised : Option (List Ground)`(문제 된 단서 사유). 호는 문장 단위 `Clause`로 나눴다(1호 신호/안전표지, 2호 중앙선/고속도로등, 8호 음주/약물) |
| `exceptionMet`(단서 해당 판단) | 규칙 `ClauseMet` = 치상죄 ∧ `ClauseAct`(호별 행위) ∧ `directCause`(평가) |
| ― 신호위반 | 적색 등화에 정지하지 않고 직진·좌회전 진입은 원자 사실 `ranRed`, 그 밖(우회전, 황색, 유턴 등)은 평가 `signalViolated` |
| ― 안전표지 | 원자 `disobeyedSigns`(종류) + 규칙 `SignCounts`(백색실선·권한 없는 표시는 제외) + 평가 `prohibitive` |
| ― 중앙선 | 원자 `crossedLines`, `laneMarked`, `keptAcross` + 평가 `unavoidable`(부득이한 사유) |
| ― 횡단·유턴·후진 | 원자 `onExpressway`, `turnedOrReversed` |
| ― 과속 | 원자 `speedLimit`, `speed`(20km/h 초과는 계산) |
| ― 횡단보도 | 원자 `pedOnCrosswalk`, `pedMode`, `pedLight` + 평가 `failedToYield`, `pedestrianLike` |
| ― 무면허 | 원자 `license`, `knewUnlicensed`, `machine` |
| ― 음주 | 원자 `bac`(기준은 규칙 `OverLimit`), 약물은 평가 `drugImpaired` |
| ― 승객 추락 | 원자 `victimRole` + 평가 `fallDutyViolated` |
| ― 어린이 보호구역 | 원자 `inSchoolZone`, `victimAge` + 평가 `childDutyViolated` |
| ― 앞지르기·건널목·보도·화물 | 평가 `overtakingViolated`, `cutInViolated`, `railroadViolated`, `sidewalkViolated`, `cargoViolated` |
| `injuryOnly` | 원자 `charge`(공소사실의 죄: 치상/치사/재물손괴) |
| `fled` | 평가 `fled`(도주). 측정불응은 원자 `refusedBreathTest`, `bloodTestAgreed`, 측정방해는 평가 `testObstructed` |
| `insured` | 원자 `policies`(종류·적힌 한도) + 평가 `art4Policy`(이 운전자에 관하여 제4조 제2항의 보험인지. 운전자의 배상책임이 보험 대상인지 포함), 평가 `payDutyGone`(무효·해지·면책으로 지급의무 없음) |
| `seriousInjury` | 평가 `seriousInjury`(제4조 제1항 단서 제2호) |
| `consent` | 원자 `waivers`(누가, 언제) + 평가 `explicit`(명시한 의사), `authorized`(대리권 수여). 성년후견인·부모의 대리는 규칙에서 제외 |
| (입력 없음) 운전자·차의 교통 | 원자 `accusedDrove`, `whileDriving` + 평가 `closelyRelated` |

## 가져오지 않은 옛 보정

- "보험 가입이 적혀 있지 않으면 가입으로 본다", "처벌불원이 쟁점인데 보험이 적혀 있지 않으면 미가입으로 본다"(`calibrated`): 근거 없음. 적혀 있지 않으면 전제가 없다.
- "적혀 있지 않은 요건은 다툼 없는 것으로 본다"(`given`, `givenNot`): 가져오지 않았다.
- 중상해 배제 시점을 헌재 2009. 2. 26. 2005헌마764 결정일로 당긴 것: 헌재 결정은 데이터에도 이 영역 판결문 법리에도 없다. 법률 문언(제9941호, 2010. 1. 25.)만 썼다.
- 사고일이 없으면 선고일을 쓰던 것.

## 주석 작성자가 알아야 할 약속 (검토 필요)

1. 형사재판이므로 값 필드는 "법원이 인정한(증명된) 사실"이다. "…한 사실이 없다는 점이 밝혀졌다"는 `= false`로 옮길 수 있다.
   "인정할 증거가 없다"를 `= false`로 옮겨도 되는지는 정하지 않았다. 이 시범에서는 쓰지 않았다.
2. 공소사실 요지 문장: 공소가 어떤 죄로, 어떤 단서 사유를 들어, 어느 날의 사고에 대해 제기되었는지는 절차적 사실이다.
   `charge`, `raised`, `accidentDate`만 이 문장에서 옮길 수 있고, 그때 문장 분류는 `fact`로 한다(build.py가 `claim` 출처를 막는다).
   공소사실이 말하는 운전 경위·과실은 인정사실이 아니다. 2011도17117 시범에서 이렇게 했다. 이 약속을 받아들일지는 검토자가 정해야 한다.
3. `raised = none`은 판결문 전체에 단서 사유(각 호, 도주, 중상해 등)를 말하는 곳이 없을 때만 `src: "whole"`로 쓴다.
4. `Policy.limit`의 `none`은 "판결문에 적혀 있지 않음"이다.
5. `Barred w`를 쓸 수 있으면 약한 목표(`Consented w` 등)를 쓰지 않는다.

## 시범 3건

| 사건 | 결론 | 목표 | 판단 전제 |
|---|---|---|---|
| 2004도4693 | unlawful | `Barred w` (보험 가입 + 공소장이 든 신호위반 불해당) | `¬ signalViolated`, `art4Policy` |
| 2001도4283 | unlawful | `Consented w` (약한 목표) | `explicit`, `authorized` |
| 2011도17117 | lawful | `Excluded3 w` (적색 신호 진입 + 직접 원인) | `directCause .signal` |

2001도4283은 판결문에 피고인이 운전했다는 문장도 죄명도 없어 `Covered`를 끌어낼 수 없다. 처벌불원만 다룬 판결은 대부분 그럴 것이다.

## 조문으로 확인하지 못한 점

- legalize-kr 이력이 커밋 1개뿐이라 옛 조문 원문을 직접 보지 못했다. 호별 신설·변경 시점은 현행 통합본의 부칙(제3490호~제20634호)과
  `versions.md`를 대조해 확인했다. `data/statutes`에는 제3조·제4조의 sha256 목록만 있다.
- 제4548호(9·10호, 중기면허), 제4872호(2호 차선 요건 삭제, 4호 끼어들기), 제8718호(11호)에는 적용례가 없다. 사고일 기준으로 두었다.
- 제4조 제1항 단서 제2호(중상해, 제9941호)도 적용례가 없다. 사고일 기준으로 두었으므로 2010. 1. 25. 전 사고를 그 뒤에 기소한 사건에서는
  `GroundMet w .serious`가 거짓으로 증명될 수 있다. 그런 쟁점은 사람이 봐야 한다.
- 1982. 1. 1. 전 범행(제3490호 부칙 제2항)과 제4조의 최초 시행일(대통령령)은 규칙에 넣지 않았다.
- 2호 후단의 옛 조문(구 도로교통법 제47조의7, 제57조)이 고속도로등에만 적용되었는지는 현행 제57조·제62조와 2010도3436·2014도3235로만 확인했다.
- 적색 등화의 뜻(도로교통법 시행규칙 별표 2)은 데이터에 별표가 없어 2009도8222·2011도17117이 인용한 문언에 기댔다.
- 음주 기준(0.05% → 2019. 6. 25. 0.03%)은 `docs/dui44/versions.md`를 따랐다. 1989. 10. 20. 전의 다른 단위는 넣지 않았다.
- 어린이 13세 미만은 현행 도로교통법 제2조 문언으로만 확인했다. 형사소송법 제232조도 현행 문언만 봤다.
- 긴급자동차 특례(2017도12194), 보험 가입 증명서면(제4조 제3항, 84도2194), 공소장변경(2007도828)은 어휘에 없다.
- 2001도2939(적색으로 바뀐 뒤의 보행자)는 사안 판단이다. `pedLight = .red`이면 보호 대상이 아니라고 일반화한 것이 넓을 수 있다.

## 검토자가 고친 것 (규칙 검토)

- `Policy.driverCovered : Option Bool`(그 운전자의 배상책임이 보험 대상인지)을 지웠다. 약관 해석에 따른 법적 판단(2004도2551)이므로
  값 필드에 둘 수 없다. 평가 술어 `art4Policy`에 담았다. 법원이 "이 운전자의 배상책임을 대상으로 하지 않는다"고 판단한 쟁점은
  `¬ w.art4Policy p`를 판단 전제로 받아 `¬ Insured w`를 증명한다. `insured_intro`의 인자도 하나 줄었다.
- `payDutyGone : Bool`을 평가 술어(`Prop`)로 옮기고 `evaluative`에 넣었다. 무효·해지·면책으로 지급의무가 없어졌는지는 법적 판단이다.
- `ped_light` 법리의 출처에 2009도8222(보행등이 적색이면 횡단보도로서의 성격을 잃는다)를 더했다. 2001도2939만으로는 사안 판단에 가깝다.
- `[법리]` 출처 판결은 모두 판결문에서 확인했다(21개 법리, 출처 31건). 지운 법리는 없다.
  90도2420·88도2010은 "직접 원인"이라는 말 대신 "침범한 행위로 인하여"라고 적는다.
- 약속 2(공소사실 요지 문장에서 `charge`·`raised`·`accidentDate`만 옮기고 그 문장을 `fact`로 분류)는 받아들였다.
  근거는 지침의 "처분 내용 자체는 사실, 처분의 전제가 된 평가는 사실이 아니다"와 같은 구분이다. 공소가 어떤 죄로, 어떤 단서 사유를 들어,
  어느 날의 사고에 대해 제기되었는지는 법원이 적은 절차적 사실이다. 공소사실이 말하는 운전 경위·과실·신호 상태 등은 옮기지 않는다.
  `accidentDate`는 법원이 그 사고의 발생 자체를 인정했고 일시를 달리 인정하지 않았을 때만 옮긴다. 사람이 다시 봐야 하는 약속이다.
- `accidentDate`·`bac`·`speed` 등 `Option` 값 필드의 `= none`은 인정사실로 적을 수 없다(`src: "whole"`은 `lawBefore`·`raised`만 된다).
  그래서 사고일이 판결문에 없으면 `Since …`도 `¬ Since …`도 증명되지 않는다(`lawBefore = some n`으로 개정 전임이 드러난 경우는 예외).
- 약한 목표 `AnyClauseAct w`는 `signalViolated`·`railroadViolated`·`drugImpaired`처럼 평가 술어 하나가 곧 그 호의 행위인 호에서는
  판단 전제 하나를 되풀이하는 증명이 된다. 그런 쟁점에는 쓰지 말고 미증명으로 둔다(원자 사실이 함께 쓰이는 호에만 쓴다).

## 1호 전단: 신호의 지시 대상 (`signalForPath`)

`ranRed`만으로 1호 전단이 서던 것을 `ranRed ∧ signalForPath`로 고쳤다. 95도1928은 교차로에서 떨어진 횡단보도 위의
차량신호기가 교차로 통과 차량에도 지시를 표시하는지를 다투었고, 고치기 전 증명은 `⟨.signal, Or.inr hf.f5⟩` 한 줄로
그 다툼을 거치지 않았다. 신호기가 누구의 통행을 지시하는지는 법적 평가라 `Prop` 판단 전제로 받는다.
`ranRed`를 쓰는 성립 증명은 95도1928(s17 판단)과 2011도17117(s11 '피고인 진행방향의 차량 신호등') 둘이다.
`ranRed = false`로 단서 불해당을 보이는 증명은 `¬ signalViolated`와 함께 쓰므로 그대로 선다.
