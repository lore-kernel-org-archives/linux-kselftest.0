Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410923;
	b=K2V2fpaw9J6lTyUOI9sAV6coYxvIn8OfIfYYGzHXx+bFEaIbDsSNBgdIttbA2Fl1Nao3
	 VgQ8WRYhpyBbDGq1ft3ZeE3BZHRRw8Qs2hrqlkE6VB8k46EVnEPy5z/060PgbQbPCPxuY
	 3DA2UTM46mjKJreUH91VWkZuGvgiE08ghPmXndt1WhEZC4Wjp4OVT2iN/8ZU5lU6/fbir
	 cEAiZXJEbh5bxilJvlrBn5XwXOaJIxWpPyLDi7VbFt4/MjvYGIpybvHpRbynie3u1bPgA
	 J91XsafNP/jpzhF9bVN7H0KadatsLRvO7RN5+1QaFT/aNRhvsGGpeJDv7QJSbshilUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
	b=NqdBBr+EX7U5mtSNEPDLnzG60MtA+li2BHgeKUa14bxViH5A2OcC5shXUf8m1V2bsXHo
	 To//26XiPvnKg4aGww+v732T6bj/C8LD5vISSOVHkcxdMVa5MXdWOezEiNqMZznICz1IR
	 6CtcLZk7ZbkcTj4yk+4LDfORAhen3jOGZfW7DJmk9xNrL1NexGRFavnR8nDDDJe/+OG97
	 VGWibpAuWtWAn5jAVvEOcq5nepI14GXBcXc82BMT76KGohBraUCn0XtSs2A65SxY4gq9r
	 npt0zY+JPGLmdosKFAFB7Ec3HelOETK9cJWaftryc9mMai6nl0jQxGaf6yLuUL0kjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A80606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 19:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOM70mtS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so2560320eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 11:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410922; x=1797015722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=UOM70mtSvs8NMdO48mcNnbOdKJ8x46uWib/Yy2+qjT6Vay0fwHALQBgKsqkTvuTjWA
         JSV1zb1Si2mVgDKccuJW4YMYZBC2JFPQs7XsyIQWmOKkUx8SkTzwokrVw1CAiOxFiclA
         1e+z5RKFFHC8V3i5NqauQXrndPHCLLFhDigTwH2weYbiRTwKiA70XX4ndvTlJRRq8tfp
         4K+ea66P8hNc8boPhCQYBMFKfdfKcHmcgjLi0Ym4O2myoxwZH/CoECIMlzSG/WQuKp5u
         GsmUVJUiU7UGKYW3iGFaOM8cTHNYx//jVB4QFI1bsE50pEED86TQMm6B8428qs+R+elr
         IL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410922; x=1797015722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhjFhFm0wW3YjpZbenbUJC9RmZ1qbwZuxCgEk/PyaOg=;
        b=I1Tl0jnRm77EyrZXs8qd1/uZCTohZV6PzBoUr9CACY4fB0OJVI8xzXI9u3KeHyRy8D
         7MuULAsYty3U5hUeyzo2pqQKTNPTnP4Qlwai3jHb3BWGvg2RJ6OSO4j43+a2KQIoWU7/
         4vIWkZFVghlvLKn1mT+hyv5pxmFB+/wT4BCqCyR1TLALGkylwGnq2TlqoL0NnbLFq5Em
         1JZ4nEyDhLPTsq8nQjcD6j0h6aIiVzkVbFMVdlKqDomt/1Ois9uRW7QMeSfQHHUgZGSp
         +9hOVsHIzN00p+mZu8JFspkeHY+hxyMrGxfzPPP0OWgegLoipvrPXKOkiPhwA9x8yybX
         4fsQ==
X-Forwarded-Encrypted: i=1; AL+hErFejN3mOy3rcM74NcFtfsj8oJkBIHwMPE59XTpCJ05IdCxBhr2fnqtfAXcWthfDpGg6djrFCXIseqr5Lpns85U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnGkY31Czfz0I7UbxwiVlp2INPCaY/NMfSUOTGnIBcEjjve1VY
	0fDBds5bmJxscY6v6k36bOYRT3c4pNsNXgjr5oZL+FeAgBawl5bDesQN
X-Gm-Gg: AZFdTZfg+dnzY8hRdIz3OyFRmNR66AU3/9h8KuGjHrB1E5d8g+wnd8uSJaWPAmijw1t
	+TZMjUGxVlOIdiuqHG0uO8Utmd0oapsx/D9xIGSpDGtATlxXFj7W/4RSQ7VHhw408+vdXBgYdjI
	tTw+OfXqWWPMJzVRo/qYZOL+8XAieCwW/B7BYRrefhMINetz6pmr4cMmd1KRCrty7RmV0MaZ26x
	oV4z7XVLWi9cyHs4P2Bf4aEDCFE5u2gr7zke9m5evgaC/d5aHHKQV6Hiedqv4CHlMQ8pwenkchQ
	UcXB6K0U2jn1noM91+Fnf2+yKH6fSS+T3+hZsaFtTUFUvWvrYx2RVc0RPX6safJXXmJN5TvyDG+
	nmaElzIdqOzZMpjLctWJVOFMQJD0HXU1xLVFcBzsQXeJI4xAe9zE+g/BxCL4kv4KlbUQjMudxff
	YBDpitzIwHNDnwFQUaBXFOKNkQniq5PUE+jDmYyvY7iDRxLcxxqvMN5x2wGLE5zWbKJomlih79T
	/dy53xhgr7DE60CPlI9+52wxSCARYpvmQnSD4wMo8QAo/y+wZqsmgvmUJKrXAq+ixW0ZEIPnJ1j
	P+nbFz+aKsfHkHuIIQLZMmZ5wKWALzMHX/LcmZfW8sNUmloWVxxEb2HSJHfZJNT0lWEfJ4rl8EX
	MpIrKOWt6O5uyvwaRk3DQ2aVzd6Xk0MquKGlCxUX3mcYyfApJKg==
X-Received: by 2002:a05:7301:d594:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-38755b4776fmr1968896eec.39.1796410921779;
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:01 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 0/4] net/sched: sch_fq_pie: add per-flow class statistics
Date: Sat,  5 Dec 2026 00:31:39 +0530
Message-Id: <20261204190143.633361-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE runs an independent PIE controller per flow but exposes no
per-flow statistics. This series wires up fq_pie_class_ops to expose
per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
'tc -s class show', following a similar pattern as FQ-CoDel.

This patch series is accompanied by a companion iproute2 patch series that
will be posted on net-next as well.

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats

---
Changelog:

v11:
- Addressed Sashiko review comments:
  - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
  - Updated tc-pie-xstats doc strings in tc.yaml
  - Updated the commit messages in patches 1/4 and 4/4

v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
- Update Documentation/netlink/specs/tc.yaml for fq_pie

v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
- Add a blank line between structs in commit 1/3.

v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
- No code changes since v7.
- Reword commit message to reflect usage of div_u64().

v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
- No code changes since v6.
- Rebased over the latest net-next tree and re-submitted patch.

v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
- Address Sashiko review comments:
  - Revert the fq_pie flows range to [1..65536]. 
  - Also drop the accompanying selftest 83be change.
  - Compute the per-flow delay with div_u64() on the full 64-bit
    nanosecond value.
  - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
  - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
  - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
    packet ever reached fq_pie, and the missing -W left the run waiting
    out ping's default timeout.

v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
 - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
   only being exported; filter attach to fq_pie is now disabled).
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
   struct member.
 - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
   TC minor.
 - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
   matchCount 1 on per-flow stats output.
 - Updated selftest 83be for the new flows limit.
 - Dropped the tools/include UAPI mirror changes from patch 3/3.

v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
- Fixed unaligned commit message; moved typo fixes to another patch.

v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
- No changes since v2.
- Resent after the previous submission was deferred due to the
  net-next tree closing during review.
- Updated corresponding iproute2 patch in response to review comments;
  kernel patches unchanged.

v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue for tc_fq_pie_xstats.

v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (4):
  net/sched: sch_fq_pie: add per-flow statistics via class ops
  selftests: tc-testing: add fq_pie per-flow class stats test
  net/sched: pie: correct tc_pie_xstats field documentation
  Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

 Documentation/netlink/specs/tc.yaml           | 32 +++++++
 include/uapi/linux/pkt_sched.h                | 21 ++++-
 net/sched/sch_fq_pie.c                        | 88 ++++++++++++++++++-
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 ++++++
 4 files changed, 165 insertions(+), 3 deletions(-)

-- 
2.34.1

