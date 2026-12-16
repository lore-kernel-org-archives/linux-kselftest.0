Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427988;
	b=FdEcACUh73xok78PY/HReuAMYCtdF7DMAJD3zuzj7lufOZTjPjPgqEIbB07uvJvFW1pH
	 m8lpW6Q6XHql9yLYAkqVcxrDbKGgh9ptajDaFhyQDdUTETkyHCHwkeVweUm++PkrVfKoY
	 MFzFn7Tcw+Pa/oBLxwDxj8zMMQHDsF2r4fJr09DPVSRysutW0ee7wmhd/6YK53xONZGfw
	 8lbYkVBluivSScOtMTSJComyl0qe5cNbdnLMeZrG/2/RGYIFNRKT1M4kZj7YKMvw6SW7i
	 J7FHI9a3ioXFIzjCqgpb+SNO216sEgJMZXcE8gX0iIACvD6obcrCEpnky06vHYo6rkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
	b=T/g6iF4gN3Ocse+XVOCukUyb5M1oGdhONjWmrPsZ/JJxdTO+Ne/u/BMK6hylK/cjAV7a
	 HK8RvnZFy1lp6n1JYLq2KLpu+TYJHccSB3cOcFha3tGJK84zVfjxQuzIg1cjeD6CVIA8i
	 NtC9bKoBUxDLW89CL4d6nIjE73995NxrpPTM5bfunRmzFYGDpTOQBg7UcgZMF7V7X0cZW
	 MXHd1wNuyi+6cN9TP/u9CW84jDKhdwcIjE56y8NIuH5AlBmivzJYJOwSkUl6gKPmLXD5c
	 faA8v0WMYi+1nPRTFhjPQ1xFADGrAzwf7AZs/R4xj7ZcCA1iWATxpDgalNCiJZIqr/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Ag2+CHbr;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBCA606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBCA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Ag2+CHbr
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94a7abed56aso192102285a.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427987; x=1798032787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
        b=Ag2+CHbr7uI9rZzTBXBe4wRZgSOxGZszXyR8654bvOTrEA7c3d+hxR/b5BgzRPhz7l
         5znRjekTAIE5fefjmwS4DEnJzjKFyN1Sv/Zh6a+/rNf30ggoHZEwZ2GaXq00oyUcZKR2
         SdeNNQFPMhM4Hd67ZiZiTEPdHb//m0WCUvEA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427987; x=1798032787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7pEBa1wpWmYZNnaGHG+ykGQhIJ86q2qa51D6Ivz8yA=;
        b=i3Y6D8CKcF3tPDtZsWdwuGPQNiES5KxyBz7LgVU8JsJ67jk3goJ+LFHls9hmfku1vA
         Q6P2hXRxDjda7T1tfs6hkGCumurfeeGgI63K7ninNaDbW1pta27gTYUjO7Xts6L2Nf7p
         SJ5uLpB2cjWuRy3gEGIWJB1smXY4wKmg4W4CGFMq78tCE+AOUZAQTa2pWmHJOUdDT3+S
         BHZNdQbTHbEMmBD2N0vu3kN39rkzm7VoH453i1/esAYIrJrg9QPbmZD40HjLVyN30tmx
         ZNO4FnUP5LiIlul8bX86Kli5op3Xb6ak0igbo81Wl3n8eEgDrTr2BawmzTZyT1N5KIWj
         gUPA==
X-Forwarded-Encrypted: i=1; AL+hErFU1orhzV9TLjBVYWEtoMoQY94aqA/erTyLFHC4sAA1UZghbIGQBDnQURUY4Som1DF6rhzTjqQEJWEfcZUkTVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt25n5LWuHakfy6dDw+KWvBhfqOahvUPywSZ3B2x0sEaz43hJh
	RlFXRylFAqulXFa5aTD/gL04caKuyVDjAREDcgKnoH4aQIJrb1MPcs56dOkgjI0LTw==
X-Gm-Gg: AZFdTZczXOiE9xn1iOo3LRv1sb0+WQ7pN5sautfY8g90o7dQcm9QImwn7tgZuIaYjTf
	vhCzv7sgYYC/WOe/yBuVeDgW/I7rwaap6IFGslAbGta6FKqqOOzktfhWuirAFiowojNVzgjVkj/
	Vu79AaTPaUBDgkMjBTqrI+cBFcoePX4rkkk9Apu5ktVTOOoJjA+0sc1fQPACGv5/Z0glIvfy1xl
	A7xTgLRnc8IdaSdn4lx3uUSZzun7VViqWs3ra4XhGzPd/yjnGl0eggR5Xx5+53Tobd+hBd51nTH
	OAzD6Y/bEZjud60HveUyom42qThPFWRnXrkHfSjPfLtQ3sAN5b1k+Ls18bQ3vzaDnaQQq0O4lbG
	qxsMwoVNF6I/L4cl78Vrq9TNOH4C7rDxFYwV1UDMh3gIIDm0424f85b2yPDRoMi2Ndh85NroCjV
	gzjwO3pyEtIVq6cjOjzuxsRXDQfBiNRGNwlAQQCCphtnSIKci6zRzY9lhH3wK6VckNaZBGYRibE
	KjunTAIm3DHtKhldnfWDK2b1/0quzrnBSB84pLYVQ3IIyHLjBn0cICq3AewmbvxohV9OuIQwFsC
	NcH+EUcKxtpPLLwWVuEZTt5DqD1sL9x9Prq4mSDSZqVHq1u+/U0PtqNsX8PKexXsJjP9z20NDwD
	mqj8uiVITssy5yeuvHV57hAG0moEU+hhaTyrEOIafw3eKfd2qd2p05Mb8JilibVZW2rPDiIK1WZ
	XM1T1ttYYXEBTzl7f2BlIP
X-Received: by 2002:a05:620a:8d08:b0:94e:38d0:ead7 with SMTP id af79cd13be357-94e38d0ebf4mr71589685a.5.1797427986660;
        Wed, 16 Dec 2026 05:33:06 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:06 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com,
	ycheng@google.com,
	ncardwell@google.com,
	mohitbhasi1998@gmail.com,
	tahiliani@nitk.edu.in,
	lesliemonis@gmail.com,
	vsaicharan1998@gmail.com,
	sdp.sachin@gmail.com,
	gautamramk@gmail.com,
	david.ward@ll.mit.edu,
	vinicius.gomes@intel.com,
	vladimir.oltean@nxp.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 0/8] net/sched: do not commit a change that fails
Date: Wed, 16 Dec 2026 08:31:48 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

A control-plane request that returns an error must not change live state.
Each patch closes one verified instance of that rule. They are posted
together so they can be read against the same invariant, not because they
share a file.

 1/8 net/sched: validate the size table before a qdisc change
 2/8 net/sched: unbind class filters only after a successful delete
 3/8 net/sched: cls_fw: publish the head only after the filter is added
 4/8 net/sched: sch_fq: validate a change before committing it
 5/8 net/sched: sch_fq_pie: validate a change before committing it
 6/8 net/sched: sch_gred: validate a change before committing it
 7/8 net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
 8/8 selftests: tc-testing: cover failed changes that must not commit

Every patch carries a reproducer that fails on the unpatched tree and
passes with the patch applied. The fq, fq-pie, htb and fw change paths
also have tc-testing cases (8/8) that fail on the unpatched kernel and
pass with the fixes. The gred and size-table requests, and the taprio frame-pre-emption
half, need a raw netlink message: iproute2 rejects the gred vq count, a
malformed size table cannot be built from tc, and older iproute2 does not
expose the fp attribute; the taprio max-sdu half is covered by the 85b3
case. Their witnesses are the series' reproducers.

One instance is known and not closed here: a change that carries both a
size table and options still reports success when the estimator update
fails after the change was committed. It is tracked separately. The
full-offload taprio ordering this series originally listed as open is
closed in 7/8: the user-input checks now precede the offload, so a
rejected change can no longer leave the device and the qdisc disagreeing.

These are pre-existing error paths that never preserved state, so the
series targets net-next: the behaviour has been wrong since the code was
first added, and a backport would change control-plane semantics on stable
kernels without a reported live failure.

Reported by shaos <shawnq1@163.com> with reproducers, which were verified
in our test environment.

v1 -> v2, folding the Sashiko reviews of the v1 posting
(gemini https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com,
nipa https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com):
7/8 validates the start-time checks before the offload and
commits the per-TC values after them, closing the full-offload split v1
introduced; 6/8 stores the limit inside the table definition's locked
region; 8/8 strengthens the fq matchPattern, renames the fq_pie case to
the immutable-flow-count branch it exercises and adds the 85b3 taprio
max-sdu case; 2/8 also reports a completed delete as success when the
notification send fails; 3/8's declaration block is ordered longest-first;
subject tags are normalised across the series. 1/8, 4/8, 5/8 are carried
unchanged (`git patch-id` identical).

v2 -> v3, folding the Sashiko reviews of the v2 posting
(gemini https://sashiko.dev/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com,
nipa https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com):
2/8 drops the redundant deleted out-parameter (a completed delete is a zero
return) and the commit message now describes the best-effort notification;
4/8 names the rejected attribute in the two new extack messages; 8/8's 85b3
waits for the taprio admin schedule to be promoted before dumping and its
commit message states the netdevsim/CONFIG requirement.

Patches 1/8, 3/8, 5/8, 6/8 and 7/8 did NOT change since v2: same diff and
same commit log (`git patch-id` identical); only the subject version tag and
the Message-Id/threading headers were re-baked for the v3 posting.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                                 |  26 ++--
 net/sched/sch_api.c                                |  24 ++--
 net/sched/sch_fq.c                                 | 140 +++++++++++----------
 net/sched/sch_fq_pie.c                             |  18 +--
 net/sched/sch_gred.c                               |  17 +--
 net/sched/sch_taprio.c                             |  93 ++++++++------
 .../selftests/tc-testing/tc-tests/filters/fw.json  |  23 ++++
 .../selftests/tc-testing/tc-tests/qdiscs/fq.json   |  15 +++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |  15 +++
 .../selftests/tc-testing/tc-tests/qdiscs/htb.json  |  18 +++
 .../tc-testing/tc-tests/qdiscs/taprio.json         |  24 ++++
 11 files changed, 270 insertions(+), 143 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
