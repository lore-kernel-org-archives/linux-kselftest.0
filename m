Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857725;
	b=K6SlTtgzW0s7rONoVaHn5lHWs902Zr30ImELM7BjCVNbkEDTQKVyCNoLTg0DaHDU4Fbj
	 1HINo7uZrk82xjol2bIdb/ns9JILffulSWEpzlycT4iZyZmUnFHKIhmBA7vKJP6dHXhBJ
	 K4kbBZq2OBKHSB3b0Q7GlV7YE36fZubAlWI1FtgLaoJ7NYn/92/T0ERnLDHMnxcrzEVd4
	 FIAXj+q9/N8HedpjIhOebEsfVwvLx32+ujG0L5c+VVahNUfNN83yuG1eR3tsNglRqqIVP
	 OT6xEqxTTWFJ6naQf0Ec+R+T9EojaCeNZyl7TQew/gyWn7u57oekCTLLHT4nPMmdO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
	b=Cj12ehKq7prw3nIfatiQqSTZJ5dht+aCSdvGys66LAEhqf3K8F173M2b4i/W0diBcrWf
	 RkNLqN6YvQUNISmOiVux7utYwBve/EhnDhvfLGU9c0AnlNrBFpWlwdqY7Z7BlOUYdAJXJ
	 bZnfBEhl8BElcUcGnM+XqMYCYumkCHaIm8zbcGft/p6rpZpodX9aIzQsmW2u2u+p94utm
	 Fe2gZ37P8Nqjr9mgf+42LuB07O8uoxoAv5HVS9UogCR+9XY/PhtL7mPupWKrTepf6d1ua
	 aRpLObs1Zn6XYPv2vb+IRLgdmoEdfSXndxyF3dEsfM25O8Q3N9F2YKwJ+PVJ4AB7/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=aOFBXi3f;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F366606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 12:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F366606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=aOFBXi3f
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf160dso3216159c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 04:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857723; x=1798462523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
        b=aOFBXi3fnF5DyybyknY5tKWV2M0JjPIZsoAYliVBqd+UuBlVZPAQyeTIqjMBGHyj62
         yMkOno5E9ykQYXDQYsV+3RticNjTWGAS3uJGDVxQVjjaE8vI8S2fjVGErqqe0whNhJGY
         h+m+M2YDdrF3+ZHWoctz86ZDWKh5/Q5YDLib8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857723; x=1798462523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
        b=z5JlRn3vhJ5ZIWk29KXv2AluY5cuCsVF4os3eDsxxLKIzqMYjWKp4CXmO+XrTAenUs
         MuYDu8qABgaxR8HMZMRyduH3nriK9BdTygfcZQGy9GUupFnh1BCPxwpiB4W5dfaZQ5PO
         RYz/66+sxTqKnJYqY8U9mn8qZ52ijIttQl3txHz6RZ7TEeT8xtn5aAolBWnEZoASblzI
         u6u0n1A9i8fT/iaIHbvhDKEn8u5lqS/803S2EORDf4C38MolhNC9vkdorbpIvpkAInLP
         x4PvLDgXra+UXgZJ47f0Ba3gLdlUByj8UowJZwgdq/9XEWWKEAYE3Iv5bNQ7eH8wQHN5
         Q4jQ==
X-Forwarded-Encrypted: i=1; AL+hErECaZExM4N55jLzzkXYVxtkhYd8CR3OStv9CxYMAgG9IygOxgzmOu+CweFMi/K8OXrBN+ClOD9FEy4fgZv4cAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD52P7x5h6y8gjuyKbkAPcteT1BLLlsaN9iPtDW91WoDrgEOgN
	i/s1Sgfp0WA+ew53/HYI+Y6wEMsKcR7qUcjCklkyqYfzLUWE5Lm6Tv2KwZwa7I8fjg==
X-Gm-Gg: AZFdTZcgi7RfjLvem5eqKsIVIWKQKJ3I5rUSFmUvaNlCvD5mtjja+kXcKJfvHp5ieDy
	Ue0H721kAh+Pk21sj+TRSbrOzw2F5Piyc5jvz+F9sEXnamLH6ltm53eWjjZU9hIxELQyC5qkyT8
	Dw71dCg+FFAxmBVU/nh5V4jR6/tkS7/fHWdT2Bc2/9sPLpcZ21p7jp93V3wgw6wt/JCNXE2f1zZ
	ELR4QGO9TodB/VSi/kxZ8q5QAA58Ms7l65HCYUvpQR0hKYqXOSVTKaM8ih3YgslwM5zmD1o/5hf
	+tJfXw4kGNPy3qj7diasvH9N3OdwaVg7pdxTCvZurObEIdwSJzmyr1WWZmO3ywaD/lLqqr+QmJN
	fj9XNd5/IvlXln6npB83x9qCMDh5n6AUEdDYh0hc2uPXMANEt6YIpu5YCiebYlTQ/Hkz5ekRgHR
	/w5sYjmNbfE2wBK4CZa9i4G4fR3MZEtHyXa98dryIYqVS7SqJTpg0DU2W4UwfIZvrYCKWC3hiJa
	5fMApwQUWC9Wd49TT5X5ou9vOJSWn6jJvKgiZ7NRskefCkNIkbeyWKpJZmUdMddU2Y9ZLyjVQ4L
	xguZnVJ5OW2CGoBNlVhQIgdO3RgQ4Xw9L9b4um8cIp/+vUoBdm4sC/kU
X-Received: by 2002:a05:701a:cbe2:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1c151249667mr7025906c88.26.1797857723272;
        Mon, 21 Dec 2026 04:55:23 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:22 -0800 (PST)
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
Subject: [PATCH net-next v5 0/6] net/sched: bound the deficit-refill dequeue loops
Date: Mon, 21 Dec 2026 09:55:10 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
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

The shape follows the fq proposal Eric Dumazet made on the v3 posting. As
long as no entity can be served, a round gives one quantum to every entity
and leaves the list order unchanged. The rounds still owed can therefore
be computed from the current head at any time and added to all of them in
one pass.

An empty flow gets the credit it would have had when detached and is
detached on its normal visit. A dequeue-local visit counter bounds the
scans: scan on the 8th visit to an uncredited entity, then allow the next
only after as many visits as entities the last scan looked at, and stop
scanning once a one-quantum refill in the same call has made a non-empty flow
of the same band servable; the suppression is set only when the refilled
flow stays on the scanned band's old_flows and is cleared if it leaves the
list unserved.

The bulk pass skips the gaps between credit levels, not the levels
themselves. fq_pie, drr and sfq serve the first eligible entity, so a
dequeue call is O(N); in fq a throttled flow and in fq_codel an AQM-dropped
flow can still cost one pass per level. A per-call cap for those two is
left for a follow-up.

This is a net-next series. The one-quantum refill is each qdisc's original
design, and the observed effect is a long BH-disabled stall, not a crash,
a use-after-free or an OOM, so there is no regression to anchor and no
stable backport.

1/6 fq, 2/6 fq_codel, 3/6 fq_pie, 4/6 drr and 5/6 sfq, one patch per
qdisc. 6/6 adds the DRR tests for the refill result, the service order,
the per-class quantum rounds and the inflated-packet arithmetic.

v4 -> v5:
- suppress the skip-rounds scan for the rest of the call once a one-quantum
  refill leaves a non-empty flow of the same band servable (only when the
  flow stays on the scanned band's old_flows; cleared when it leaves the list
  unserved); count visits only on the old list and reword the 8th-visit
  threshold.
- after a successful bulk refill, drr and sfq no longer rescan in the same
  call.
- return before the second pass when the credit add is one quantum.
- state each site's actual bound instead of claiming all dequeue work is
  bounded; no Fixes: tag (net-next hardening).
- drr: the commit says drr_change_class() now takes the tree lock.
- tests: wait for the first packet instead of a fixed sleep, assert
  backlog/qlen and per-class deficits, use quantum 300 for 6b1d, and add
  d8e1 for two classes with different quanta.
- review: Sashiko gemini
  (https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com)
  and nipa
  (https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com)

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

v4: https://lore.kernel.org/netdev/QDISC-TIAE.v4.r0.20261214094809@mojatatu.com/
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

 net/sched/sch_drr.c                           |  84 +++++++++++-
 net/sched/sch_fq.c                            |  94 +++++++++++++-
 net/sched/sch_fq_codel.c                      |  96 +++++++++++++-
 net/sched/sch_fq_pie.c                        |  86 ++++++++++++
 net/sched/sch_sfq.c                           |  77 ++++++++++-
 .../tc-testing/tc-tests/qdiscs/drr.json       | 122 ++++++++++++++++++
 6 files changed, 552 insertions(+), 7 deletions(-)

base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
-- 
2.43.0

