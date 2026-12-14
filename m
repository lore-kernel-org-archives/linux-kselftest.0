Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263965;
	b=PWSZRG8BIb5c7nEodDuA+kBn4QQnQnbri1e9CPmPmS2Cih151J9d4VtqK6W7fJkh3pVA
	 uidmpPIc71o8dgr7Aa1+pVMTMF+Kxml36zxQXpXEIcEVktwqw89Ax2aFXARtSbvRXUpGy
	 tDGbVLQQIK9VQJPYsbSzqnN7qJqsnWzdOIRCPUqa1K31GvkA0MX3dWVtmtUhCf2lvd4hl
	 EqwVGwiuAP5NXjFbPnFIxyT0nn+Q0WApW48F5kA0eYavnVRZQsK6hNkOEJhWNrvVSkJ81
	 BjNHm5RFZwJ7LEEuOrN/FWgYNIGj4mOflsm8p2XzkLE3HlHz5IRM5dZKL9h+5FuRUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
	b=oWDxJBNq0dA+ysYdoN2SKv57BIaS+HhSm5m8w/VMAABtxbZyzKIX8ynw3kGXOLHMU7gg
	 q1McbrdbPW55TBaJ3zH5qfi76CMFCGE+nao5PyjCxL36ivBnDnGbfxjLJjM3X5Uy52rqN
	 QazxQrOFE7nSPvM/dOHSbPWcqtn05Z01zb2TIdLxWKxtzUFfQw+DBwbs/jPpqACujDXOf
	 8k35mgf1Dwa0sc5FUIV6kEF/1Nu5eGf4vEfNvQil6uP25wokJSaE5zlBWfzikcj+pn0KG
	 Vw1afSFyhoWxL70J2K1YCMksVBXGeXN7GHUdvwBVqLmRGWO60+MYJUB9paMtuz62XEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Los2mnD1;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEC9606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Los2mnD1
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso6296127c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 07:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263964; x=1797868764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
        b=Los2mnD1ux4gtbIglzUmLx8pBcox2U99gKv4/SsdLtUDDmEe+3XGJBogjnsZiVeXEK
         t2kz+o7qjQDWVRaQfDyCPHTpginqTga8MJaphw4I/BlBFdII3v0u3pzqFhTHQsSq0WbK
         zWPP/LDYnEHoBbcFkraJTHiwy87DCdiXri8pM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263964; x=1797868764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
        b=rw+lFsOqhpL56E7+loKnZjKiM4Mbjs6HvA0iUO1LLaEJyRUI1ZBMexD0jL5uOCgHkV
         /v82SqknBPHTzjJ2YKhkyY5QiQZ28oi2HJ5Pc6Tlmo37RzmUKFI7d9MEIJZgG7rIDpNJ
         Ox6xBGobyl5ot8wBwoLy1lppcOgvWQRF9DNCUyPOQonz1GahGeNzp/P1bIwxI7w6mQoo
         bE+B68g5U/vAqeGP068JUr88vZsnQI/F0qkJvAgHUZsj2UFhWmvnsCyDS1KUPkP1rWoL
         mm0ifH/0+NOXrnYsBIQCh89zHIR+CwPvScn5PGJd4lheExnwLz93YoS05yazoPZU5mW+
         yJCw==
X-Forwarded-Encrypted: i=1; AL+hErE3FxySp1B92m/+STIcUcYnzR8VmqGyjGppzvwuechuNwy84SMf+HQrLhhqO3GE7dbHoV9vmgw9NaU5RNMqHPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bvk5EruTZmIzWDTOTV0fKrEnTChIdWaFP6gZ3FSguNHkjOWOT
	hWpl7apk8ijICJjktOb6T9Z4k6GyzYl6IttDCuK3Rr1JJmbBCd5Iq0MgTTJzniIYQg==
X-Gm-Gg: AZFdTZcFhgQLSFjJ3aRdDZd9poHgljT+s0U4jNOVsT+P4j0V6abq2UzlV5a3sf+cjYL
	e+dqqOSJvpYLGRytaqE9oZxOMgCy3XizP5dJyLsyRWhi2a1XG3RxOqfJu2LAqkik/3v2CgpLAHG
	pCqvIGV3RZxv4NJ1T/3YgOU+3k5CjLFY9Oh3shbkWl3hTk9AlnKRYZKKtKC5HUrSF1pUdBoczrY
	b8IAAi0IbZqcJ9CC6/coAyl8W7LnLdjDTo4jBsVK9sowZt8Bu7rxWx/e5BHohw2vC0HlMHmTpcB
	hW5OPHzxb+JyLpsiZM/9QOUGEbjChPjHABbCxCh2Punqrr78yAhRj+iFZeL3THGevYjvHLiy0gh
	H8aLN32u3pOiiobyVSr5Rsg1mqsomk96FJULbA08bi36Pi6zTaArtpAMaDzZHKTGsQHP759VpW7
	KMBduJFuDf778ZI6alAjR6O4ePbEoYmEVLaFy9ygaWSddDYmrroxt6FOrRLTLjZwP5SyYCkukwH
	AcPKHWE+5qjC3yk1QZnpdBQ5TM45svqy0//p5SN3OKIVb1at7Lwk2XlVPkodjB7x8NEVOU6UtfG
	tSOCMuDs5NL0bw7w7VSpJSA6sUJgWYR6jTqaiGaAHPcDLSaktRgeQv/E
X-Received: by 2002:a05:7022:b1c1:20b0:1b5:3616:5961 with SMTP id a92af1059eb24-1b621ab33dcmr5327035c88.4.1797263963410;
        Mon, 14 Dec 2026 07:59:23 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:22 -0800 (PST)
From: Victor Nogueira <victor@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	sashiko-bot <sashiko-bot@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 0/6] net/sched: bound the deficit-refill dequeue loops
Date: Mon, 14 Dec 2026 12:59:11 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

DRR, sfq, fq, fq_codel and fq_pie refill the head entity one quantum at a
time until it can send. With a size table that inflates packets to 1 MiB
and a quantum of 256, a single dequeue over N entities can loop N * 4096
times under the qdisc lock. This series skips the rounds in which nothing
can send, so a stalled round costs O(N).

Measured on a 2-vCPU VM at 8192 backlogged entities, the longest single
dequeue and the total time in the dequeue function go from:

    fq        11.2 ms -> 45 us      165 ms -> 4.0 ms
    fq_codel  72.7 ms -> 84 us       75 ms -> 2.9 ms
    fq_pie    74.2 ms -> 49 us       77 ms -> 3.0 ms
    sfq       70.7 ms -> 56 us       76 ms -> 5.3 ms
    drr        538 ms -> 0.75 ms    541 ms -> 3.9 ms

The shape follows the fq proposal Eric Dumazet made on the v3 posting.

As long as no entity can be served, a round gives one quantum to every
entity and leaves the list order unchanged. The rounds still owed can
therefore be computed from the current head at any time and added to all
of them in one pass.

An empty flow gets the credit it would have had when detached and is
detached on its normal visit. A dequeue-local refill counter bounds the
scans: scan after a few refills, then allow the next only after as many
refills as entities the last scan looked at.

This is a net-next series. The one-quantum refill is each qdisc's original
design, and the observed effect is a long BH-disabled stall, not a crash,
a use-after-free or an OOM, so there is no regression to anchor and no
stable backport.

1/6 fq, 2/6 fq_codel, 3/6 fq_pie, 4/6 drr and 5/6 sfq, one patch per
qdisc. 6/6 adds the DRR tests for the refill result, the service order
and the inflated-packet arithmetic.

v3 -> v4:
- one patch per qdisc.
- the round tracking (first/scanned) is gone: the rounds are derived from
  the current head, so the throttle, drop and detach paths are untouched.
- empty flows are credited as if detached and left in the list for their
  normal visit; for fq_codel this also keeps the CoDel reset done by
  codel_dequeue() where it was.
- the scans are bounded by a dequeue-local refill counter.
- drr aborts a scan on a NULL child peek, as its dequeue loop already
  handles that case.
- ETS is left alone; it has at most 16 bands, so it was never that slow.
  Its test goes with it.

v1 -> v2:
- fq, fq_codel and fq_pie moved to their own patch (2/3).
- empty flows are credited and removed as the old loop would.
- tests reworded, ETS case added.
v2 -> v3:
- drr: a class quantum change takes the tree lock, so the round count and
  the refill use one snapshot.
- the skip is repeated after a bulk refill, so a child that exposes a
  longer head or changes state leaves the fast path after one more pass
  instead of falling back to the one-quantum loop for the rest of the
  dequeue.

cake_dequeue() has the same one-quantum refill, but its dithered quantum
makes the right fix a different one; it is not part of this series.

v3: https://lore.kernel.org/netdev/QDISC-TIAE.v3.r0.20261109173518@mojatatu.com/
v2: https://lore.kernel.org/netdev/QDISC-TIAE.v2.r0.20261015163454@mojatatu.com/
v1: https://lore.kernel.org/netdev/QDISC-TIAE.v1.20261008110502@mojatatu.com/

Victor Nogueira (6):
  net/sched: fq: skip empty rounds in the deficit refill loop
  net/sched: fq_codel: skip empty rounds in the deficit refill loop
  net/sched: fq_pie: skip empty rounds in the deficit refill loop
  net/sched: drr: skip empty rounds in the deficit refill loop
  net/sched: sfq: skip empty rounds in the deficit refill loop
  selftests: tc-testing: pin the DRR deficit refill semantics

 net/sched/sch_drr.c                           |  69 ++++++++++-
 net/sched/sch_fq.c                            |  82 ++++++++++++++
 net/sched/sch_fq_codel.c                      |  81 ++++++++++++-
 net/sched/sch_fq_pie.c                        |  78 +++++++++++++
 net/sched/sch_sfq.c                           |  68 ++++++++++-
 .../tc-testing/tc-tests/qdiscs/drr.json       | 109 ++++++++++++++++++
 6 files changed, 484 insertions(+), 3 deletions(-)

base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.43.0

