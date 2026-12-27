Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346491;
	b=5DzIZIATwwmuwjgmtAiym3IK6KKfx6OS1kjXQqxQU5j7IRHA4/mLJ8FKSQFj/QbwPuRi
	 UORXh7N6tAX+xCbsCoFgfDF4TKC+B5AqPXqhTGuwwHM5y+CxYWd579XQhyAy9hP1PracU
	 4vsUCaLE2KZHJwJ1GaBEit1nqXpxuVxQnL22PrkQTdh9zmoSFnOhM8I0ySwalhGQyxhXq
	 erRa28Bpd1N8dtV0e3IIliAjKS/891Z2VX8Vc++QDuUArRnDRdsy/ThdyEFuvdtedXp8T
	 lBsdxG4Vz4hR2OQhQvy+j0RimusD1M3EEnSsOmCaEk9Y8P4OZN9g0Dd1PWv89WVDg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GBapc1PgX3SBCXsgPGY8BsyaSCKzJpHFOncFXl+mohw=;
	b=Ret0ffYtXl/u88ikM5v7UISKjqIYUQAPeW16b+jaZBHB46PVDnZ6puEosd7db9VSTIkO
	 EGBzW86nMR77i/QpJw+KFtB8XZ6rLv+sp+WlmC3u934nHz8i3xIn9TAU3qLd4D887OyoT
	 pnwK7K9mpRGtP+qUiKy+m3MGG/+sPEVhz6K8e6QsmIQO8NoCap+zoWVHqIIePMUfSoYxk
	 3O/nkge3O9JVELGdIXeggT3qbrhnjTddeH0EFaGfouIAw5GDzHFCjmtwyCpRrFGeA9fT0
	 m7ZEQ829sHHorjjyP7SV6iXlFDcaYFCCyd/5KvLwpqoZK+1HL2ct1CK3b9OYeknxDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exV7Y1EP;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD737606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 04:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD737606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exV7Y1EP
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so6629243eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 20:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346489; x=1798951289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GBapc1PgX3SBCXsgPGY8BsyaSCKzJpHFOncFXl+mohw=;
        b=exV7Y1EPophennkmdV99JbUOMlfjf8nX8C+GIwEXsbgMkCK9nxWLo1tXq3MPy44/nj
         i8m9C7eyXfgN5oFX0OduggX3ZpkvUACtPHvV0kbgJm8KvjS7f/xLA3zqdGLfBeO8/6rn
         RqQY0ajCjMLFoiT3JpiuH87L765TrEj59nIW+XkAgwCEbv/uadZeJHnpmZn0AcVcUiwv
         sSfvshgmjX0xEH368COIzqp/0k4Y221TjfPDuqrgvhK6LdyCiMEKrV5hZtRHrv7ev1z7
         U9L1wQmIJlPUiT6yxek14l6PG/3WoazP2KBEvysGsoGo2MGe4EDSjgWWXksKflIsvMHj
         oZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346489; x=1798951289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBapc1PgX3SBCXsgPGY8BsyaSCKzJpHFOncFXl+mohw=;
        b=UgZziKviGoyPQ2+lqACWPwcaKcokkgujZHVkztODv7E7hMu+HSGPqYf4O9wMeyZUD/
         zhLTDJJzBe8wdJhnMQwKjc1gXw/Hyoio0xMYi1eLDjPX3s1QknoFg3vHlzWDrxNApXrr
         QcJm2D5LPHO57f5GVK70K4E9PVNEoNE1wczg3sPO4a4geAyg6V4FwuznlJlDuvqlNay8
         vojSRK3AdJFjccJuU/RslHJcrp2jY/yjGyPfPl8n2orc4gKGcpd0qVUq8CzT6CPoSQG3
         mgXMt+qXgGpPGsacrwTQdPhiDgmjsQu28UQ9TcXS8y/f+2mpG0zmQ1I8Q9eZJOgqEe/i
         jvCg==
X-Forwarded-Encrypted: i=1; AL+hErHDNPD7OU18Ar5m9Ip7MRFXgHMvGv7xMrQ8wOFzSnqajzPndc7Ta7naRaK3pvuw9BuG9qQQc32e1cuQW14VaTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxGgX0mvZgCJGkMao7oqaxDxBEZOKR3CdopTxEOj6a6BJvYkwE
	032cdap3U7NV21cuf8G57bD8ZctggaDAqp30RT+8QJe2lsqE65WPsSsf
X-Gm-Gg: AZFdTZcyDM7w6jGRO0t3RAut75YXw/pLx8O6MLTKMJF3G2TzCuODLzhZqFZUpKHVCXx
	MUqRv1IbZCCVKXr2aJL5plTkN4Ibq30aU/nQMv12c2KGMg9c46eVsu9nW7SyEcylEWOGs7z1nHI
	2sEqr/zN47+p3NY/ZUVRDGpY3HDBTsUv4YGyT3iXWp/oit7vMZXCTbhgQQl81+Tz/nLPB2kkIMS
	CDJRB4hCl+TSYAUbaMWeIlInXTxuk86SSRWkzk6emQu3zuhslq0d//bJ3zsRGfetvc1xf7XLJWk
	YXE3DElBHP/ExwXEdCOrpnIIISxn2SNkS6omVdxAUtOXDLFXJTLSzgg7r8uTN6Za5k2v1kZnJaP
	bEMQJ6HM5zJ0JfmEIT1jFIY58mwlZ6EZLDSTGbGlugc3b0bvacbuRVvteRSGzh7zvTGNNk4I1b6
	DPjCJ18gCxZ0VkmvYPBlDFTF0oA0yR/SISTx1JBCM7aHGJX/dEnAOYmL7TsjFnRmDknxvG2t6dp
	kz1RQ9PUj02YWfOEd50kTtq/7hTawVYwCBFf4iMhjTK5fbp+02qhRfb3SQsMJvJOwY6jEti2lxC
	tZUu6HT59mOv6m6oMQOkYenfL3laehfO24AIP1nVBwQzAjPVHR3xy0e7wkEEQZZZneybSzKRHjp
	RToEevNMCPOAM7NQxodCh
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr24311922eec.8.1798346488780;
        Sat, 26 Dec 2026 20:41:28 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:63a0:78::c:3b1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm23078384eec.9.2026.12.26.20.41.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 20:41:28 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: xuanqiang.luo@linux.dev,
	victor@mojatatu.com,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v3 0/2] net/sched: cbs: update all instances on link changes
Date: Sun, 27 Dec 2026 12:41:14 +0800
Message-ID: <cover.1798346362.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

cbs_dev_notifier() currently refreshes only the first CBS instance it
finds on a notified device, leaving older instances with a stale cached
port_rate after NETDEV_UP or NETDEV_CHANGE.

I found the original issue by manual source inspection of sch_cbs.c, then
reproduced it with two software CBS qdiscs below a prio root on a TAP
device. After changing the advertised link speed, the older instance
kept shaping with the old cached port_rate until the same CBS parameters
were reapplied.

Patch 1 updates every matching instance under RTNL and queries the link
speed once. It uses the CBS qdisc's own device, so a child replaced by
noop_qdisc does not cause the instance to be skipped.

Patch 2 adds an automatically runnable kselftest for NETDEV_UP and
NETDEV_CHANGE, with an unrelated-device control. It also checks the
refreshed rates against the 50 Mbit/s idleslope and distinguishes missing
prerequisites from runtime failures.

Changes in v3:
- Match qdisc_dev(q->watchdog.qdisc), as suggested by Victor after
  reviewing Sashiko's report about the noop_qdisc fallback in cbs_graft().
- Carry Xuanqiang's Reviewed-by for patch 1.
- Move cbs_notifier into TEST_GEN_PROGS and add it to .gitignore.
- Remove the always-true unrelated parameter.
- Require both refreshed rates to be within 20% of 50 Mbit/s, in
  addition to the notified/refreshed comparison.
- Report runtime errors and timeouts as FAIL. Check qdisc support with
  rtnetlink so only missing prerequisites are SKIP; return KSFT_SKIP
  when the whole test is skipped.
- Run the final test on both the unpatched and patched net kernel.
- Include discovery and validation details in patch 1 itself.
- Start a new thread and include previous-version links below.

Changes in v2:
- Drop cbs_list_lock; init, destroy and notifier traversal hold RTNL.
- Keep cbs_set_port_rate() and add cbs_get_port_rate() for the notifier.
- Use a 12-character Fixes hash and remove the redundant debug-print cast.
- Add the CBS notifier selftest as patch 2.

Previous versions:
v2: https://lore.kernel.org/netdev/cover.1798096720.git.zhiqizhangg@gmail.com/
v1: https://lore.kernel.org/netdev/20261223044948.5912-1-zhiqizhangg@gmail.com/

Testing on arm64 QEMU, using the same final selftest binary:
- Official net base c7e9456f54e0ca943a63b627386add955565b9fb: both
  notifier subtests fail. The older CBS instance measures 8.672 Mbit/s
  after UP and 8.592 Mbit/s after CHANGE; identical tc change restores
  both instances to about 50 Mbit/s.
- Base plus patch 1: both subtests pass. UP measures 50.053/49.993 Mbit/s
  and CHANGE 50.182/49.673 Mbit/s. The unrelated-device controls remain
  near 5 Mbit/s before and after both events.
- Swallowing the requested speed change, forcing a command failure,
  and forcing a TAP receive timeout each produce FAIL and exit 1.
- Missing TUN or blacklisting CBS registration produces SKIP and exit 4.
- The regular selftests Makefile builds the binary and emit_tests lists
  net:cbs_notifier. A separate -Wall -Wextra -Werror static build passes.
- W=1 arm64 kernel Image build succeeds with the same 518 pre-existing
  warnings as the baseline. The CBS object builds without warnings with
  the saved arm64 allmodconfig and W=1.
- Complete incremental arm64 allmodconfig and allyesconfig targets also
  pass with W=1 and KCFLAGS=-Wno-error, using the saved build caches.
  The changed CBS object passes strict W=1 in both configurations; the
  new incremental logs have no warnings. The diagnostic flag works around
  pre-existing baseline warnings treated as errors. These are not clean
  full-kernel strict builds.

Additional noop-child validation in arm64 QEMU:
- Use standard failslab, filtered to cbs_graft(), to fail one allocation
  while deleting the older CBS instance's explicit FIFO child. Confirm
  the resulting noop child through RTM_GETQDISC with TCA_KIND=noop.
- Keep the child as noop during the link notification, then restore only
  the FIFO child without changing CBS parameters. With v3, both cases
  pass: the older instance measures 49.885 Mbit/s after UP and 50.025
  Mbit/s after CHANGE.
- Reverting only device matching to q->qdisc makes both cases fail at
  8.688 and 8.658 Mbit/s. Both kernels pass the unchanged selftest without
  injected failures. This uses a separate validation-only test extension.

Hardware offload was not tested: the available Linux environment exposes
only virtio_net, which has no ndo_setup_tc support for CBS.

---

OpenAI Codex assisted with the implementation, selftest, build/runtime
validation, and patch emails. For this revision it was asked to address
the review comments on the v2 series. The original bug was found through
manual source inspection; the noop child case was raised by Sashiko and
confirmed by Victor.

Zhiqi Zhang (2):
  net/sched: cbs: update all instances on link changes
  selftests: net: add CBS link change notifier test

 net/sched/sch_cbs.c                        |  44 +-
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/cbs_notifier.c | 518 +++++++++++++++++++++
 tools/testing/selftests/net/config         |   1 +
 5 files changed, 547 insertions(+), 19 deletions(-)
 create mode 100644 tools/testing/selftests/net/cbs_notifier.c


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.54.0 (Apple Git-157)

